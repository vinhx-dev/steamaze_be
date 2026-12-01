const path = require("path");
require("dotenv").config({ path: path.resolve(__dirname, "../../.env") });

function toInt(value, fallback) {
  const parsed = parseInt(value, 10);
  return Number.isNaN(parsed) ? fallback : parsed;
}

// Số nguyên dương; giá trị sai (0, âm, chữ) thì dùng mặc định để không vô tình chặn cả site
function toPositiveInt(value, fallback) {
  const parsed = toInt(value, fallback);
  return parsed > 0 ? parsed : fallback;
}

const env = {
  nodeEnv: process.env.NODE_ENV || "development",
  isProduction: process.env.NODE_ENV === "production",
  port: toInt(process.env.PORT, 8080),
  // Mặc định chỉ nghe máy local. Trong Docker đặt HOST=0.0.0.0 để container khác gọi được.
  host: process.env.HOST || "127.0.0.1",
  // Số lớp proxy đứng trước backend có ghi thêm X-Forwarded-For (nginx = 1, CDN + nginx = 2).
  // Đặt cao hơn thực tế thì client giả được IP; thấp hơn thì nhiều người bị gộp chung một IP.
  trustProxyHops: toPositiveInt(process.env.TRUST_PROXY_HOPS, 1),
  // Giới hạn chung cho toàn bộ API. Mức IP cao hơn vì cả lớp học có thể dùng chung một IP.
  rateLimit: {
    windowMs: toPositiveInt(process.env.RATE_LIMIT_WINDOW_SECONDS, 60) * 1000,
    ipMax: toPositiveInt(process.env.RATE_LIMIT_IP_MAX, 2500),
    userMax: toPositiveInt(process.env.RATE_LIMIT_USER_MAX, 200),
  },
  databaseUrl: process.env.DATABASE_URL,
  jwtSecret: process.env.JWT_SECRET,
  jwtExpiresIn: "3h",
  jwtRefreshSecret: process.env.JWT_REFRESH_SECRET,
  jwtRefreshExpiresIn: "7d",
  bcryptSaltRounds: 10,
  labSecret: process.env.LAB_SECRET,
  labTokenExpiresIn: "2h",
  // Domain được phép gọi API chéo (CORS). Để trống = chỉ cho gọi cùng domain.
  corsOrigins: (process.env.CORS_ORIGINS || "")
    .split(",")
    .map((origin) => origin.trim().replace(/\/+$/, ""))
    .filter(Boolean),
  // catalog.json nằm ở public của frontend (chung repo)
  // Trong Docker trỏ LAB_CATALOG_PATH tới volume dùng chung với frontend.
  labCatalogPath: process.env.LAB_CATALOG_PATH
    ? path.resolve(process.env.LAB_CATALOG_PATH)
    : path.resolve(__dirname, "../../../frontend/public/items/catalog.json"),
  // Google OAuth Client ID (tùy chọn: nếu thiếu thì chỉ vô hiệu hóa route /auth/google)
  googleClientId: process.env.GOOGLE_CLIENT_ID,
  // Facebook App ID & App Secret (tùy chọn: nếu thiếu thì chỉ vô hiệu hóa route /auth/facebook)
  facebookAppId: process.env.FACEBOOK_APP_ID,
  facebookAppSecret: process.env.FACEBOOK_APP_SECRET,
};

// Dừng server ngay nếu thiếu biến môi trường bắt buộc
function validateEnv() {
  const required = [
    { key: "DATABASE_URL", value: env.databaseUrl },
    { key: "JWT_SECRET", value: env.jwtSecret },
    { key: "JWT_REFRESH_SECRET", value: env.jwtRefreshSecret },
    { key: "LAB_SECRET", value: env.labSecret },
  ];

  const missing = required
    .filter(function checkItem(item) {
      return !item.value;
    })
    .map(function toKey(item) {
      return item.key;
    });

  if (missing.length > 0) {
    throw new Error(
      "Thiếu biến môi trường: " + missing.join(", ") + ". Hãy cấu hình đầy đủ trong file .env"
    );
  }

  // Khi chạy production: bắt buộc secret tối thiểu 32 ký tự và không được trùng nhau
  if (env.isProduction) {
    if (env.jwtSecret.length < 32) {
      throw new Error("JWT_SECRET phải dài tối thiểu 32 ký tự khi chạy production");
    }
    if (env.jwtRefreshSecret.length < 32) {
      throw new Error("JWT_REFRESH_SECRET phải dài tối thiểu 32 ký tự khi chạy production");
    }
    if (env.labSecret.length < 32) {
      throw new Error("LAB_SECRET phải dài tối thiểu 32 ký tự khi chạy production");
    }
    if (env.jwtRefreshSecret === env.jwtSecret) {
      throw new Error("JWT_REFRESH_SECRET không được trùng với JWT_SECRET khi chạy production");
    }
    if (env.labSecret === env.jwtSecret) {
      throw new Error("LAB_SECRET không được trùng với JWT_SECRET khi chạy production");
    }
  }
}

module.exports = { env, validateEnv };
