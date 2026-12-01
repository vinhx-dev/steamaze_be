const net = require("net");
const { AppError } = require("../utils/AppError");

/**
 * Tạo middleware giới hạn số lượt gọi API theo IP (Rate Limit)
 * @param {object} options
 * @param {number} options.windowMs - Khung thời gian tính bằng ms (mặc định 15 phút)
 * @param {number} options.max - Số lần gọi tối đa trong khung thời gian
 * @param {string} options.message - Thông báo lỗi khi vượt quá giới hạn
 * @param {(req, key: string) => void} [options.onBlocked] - Gọi một lần khi khoá bắt đầu bị chặn
 * @param {(req) => string | null} [options.key] - Tự chọn khoá đếm, trả null thì bỏ qua
 */

// IP thật của người dùng. KHÔNG đọc thẳng header X-Forwarded-For vì người dùng tự ghi được
// (đổi header mỗi lần là vượt giới hạn). req.ip đã được Express tính đúng nhờ
// app.set("trust proxy", 1): chỉ tin giá trị do proxy gần nhất (nginx / Next) thêm vào.
function getClientIp(req) {
  const ip = req.ip || req.socket?.remoteAddress || "unknown_ip";
  return normalizeIp(ip);
}

// IPv6: một người thường được cấp cả dải /64 (đổi địa chỉ thoải mái), nên gom theo /64.
// IPv4 dạng ::ffff:1.2.3.4 đưa về 1.2.3.4.
function normalizeIp(ip) {
  const address = ip.split("%")[0];
  if (!net.isIPv6(address)) return ip;

  // URL chuẩn hoá mọi cách viết IPv6 về dạng hex rút gọn
  const canonical = new URL(`http://[${address}]`).hostname.slice(1, -1);
  const [head, tail] = canonical.split("::");
  const left = head ? head.split(":") : [];
  const right = tail ? tail.split(":") : [];
  const groups = [...left, ...Array(8 - left.length - right.length).fill("0"), ...right];

  if (groups.slice(0, 5).every((group) => group === "0") && groups[5] === "ffff") {
    return groups
      .slice(6)
      .flatMap((group) => [parseInt(group, 16) >> 8, parseInt(group, 16) & 255])
      .join(".");
  }
  return `${groups.slice(0, 4).join(":")}::/64`;
}

function createRateLimit({
  windowMs = 15 * 60 * 1000,
  max = 10,
  message = "Bạn đã gửi quá nhiều yêu cầu. Vui lòng thử lại sau 15 phút.",
  key = getClientIp,
  onBlocked,
} = {}) {
  const store = new Map();

  // Dọn dẹp các IP đã hết hạn định kỳ mỗi 5 phút để chống rò rỉ RAM
  const cleanupInterval = setInterval(() => {
    const now = Date.now();
    for (const [ip, record] of store.entries()) {
      if (record.resetTime <= now) {
        store.delete(ip);
      }
    }
  }, 5 * 60 * 1000);

  if (typeof cleanupInterval.unref === "function") {
    cleanupInterval.unref();
  }

  return function rateLimitMiddleware(req, res, next) {
    const ip = key(req);
    if (!ip) {
      return next();
    }

    const now = Date.now();
    const record = store.get(ip);

    if (!record || record.resetTime <= now) {
      store.set(ip, {
        count: 1,
        resetTime: now + windowMs,
      });
      return next();
    }

    if (record.count >= max) {
      if (!record.blocked) {
        record.blocked = true;
        onBlocked?.(req, ip);
      }
      const retryAfterSec = Math.ceil((record.resetTime - now) / 1000);
      res.setHeader("Retry-After", retryAfterSec);
      throw AppError.tooManyRequests(message, {
        retryAfter: retryAfterSec,
      });
    }

    record.count += 1;
    return next();
  };
}

module.exports = { createRateLimit, getClientIp };
