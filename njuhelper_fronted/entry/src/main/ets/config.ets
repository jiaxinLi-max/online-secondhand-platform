// src/config.ts.ets

// 1. 定义基础 IP
<<<<<<< HEAD
export const SERVER_IP = "http://192.168.68.69:8080";
=======
export const SERVER_IP = "http://localhost:8080";
>>>>>>> d625ccf757d519ffb6ca5a06e9ef75a7cc39a383

// 2. 直接导出拼接后的变量，不要包在 API_CONFIG 里
export const BASE_URL = `${SERVER_IP}/api`;
export const UPLOAD_URL = `${SERVER_IP}/api/images`;