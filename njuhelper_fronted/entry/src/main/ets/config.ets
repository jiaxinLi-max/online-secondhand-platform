// src/config.ts.ets

// 1. 定义基础 IP
export const SERVER_IP = "http://192.168.201.1:8080";

// 2. 直接导出拼接后的变量，不要包在 API_CONFIG 里
export const BASE_URL = `${SERVER_IP}/api`;
export const UPLOAD_URL = `${SERVER_IP}/api/images`;