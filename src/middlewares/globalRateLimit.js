const { env } = require("../config/env");
const { verifyToken, verifyRefreshToken } = require("../utils/token");
const { extractBearerToken } = require("./auth");
const { createRateLimit, getClientIp } = require("./rateLimiter");

// Đếm theo user trong JWT ĐÃ XÁC MINH chữ ký, không đếm theo chuỗi token:
//  - refresh / đăng nhập lại ra token mới vẫn chung một bộ đếm
//  - token giả hoặc hết hạn không tạo được bộ đếm, chỉ chịu giới hạn theo IP
// Kèm tokenVersion để token đã bị thu hồi không tiêu hết lượt của phiên đang dùng.
function userKey(token, verify) {
  if (!token || typeof token !== "string") return null;
  try {
    const payload = verify(token);
    const userId = payload.sub || payload.id || payload.userId;
    return userId ? `user:${userId}:${payload.tokenVersion ?? ""}` : null;
  } catch {
    return null; // requireAuth sẽ trả 401 nếu route cần đăng nhập
  }
}

// Chỉ ghi log lần chặn đầu tiên trong mỗi khung thời gian, tránh bị spam làm ngập log
function logBlocked(type) {
  return (req, key) => {
    console.warn(`[rate-limit] Chặn theo ${type}: ${key} (${req.method} ${req.path})`);
  };
}

// Tạo mới theo từng app để mỗi app có bộ đếm riêng
function createGlobalRateLimits() {
  return [
    createRateLimit({
      windowMs: env.rateLimit.windowMs,
      max: env.rateLimit.ipMax,
      message: "Mạng của bạn gửi quá nhiều yêu cầu. Vui lòng thử lại sau ít phút.",
      onBlocked: logBlocked("IP"),
      key: getClientIp,
    }),
    createRateLimit({
      windowMs: env.rateLimit.windowMs,
      max: env.rateLimit.userMax,
      message: "Tài khoản của bạn gửi quá nhiều yêu cầu. Vui lòng thử lại sau ít phút.",
      onBlocked: logBlocked("user"),
      key: (req) => userKey(extractBearerToken(req), verifyToken),
    }),
  ];
}

// /auth/refresh không dùng access token nên cần đếm riêng theo user trong refresh token.
// Thứ tự cookie -> body phải giống auth.controller.refresh.
const refreshRateLimit = createRateLimit({
  windowMs: 15 * 60 * 1000,
  max: 60,
  message: "Bạn làm mới phiên đăng nhập quá nhiều lần. Vui lòng thử lại sau.",
  onBlocked: logBlocked("user (refresh)"),
  key: (req) => userKey(req.cookies?.refreshToken || req.body?.refreshToken, verifyRefreshToken),
});

module.exports = { createGlobalRateLimits, refreshRateLimit };
