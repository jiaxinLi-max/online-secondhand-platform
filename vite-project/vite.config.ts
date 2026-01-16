import {defineConfig} from 'vite'
import vue from '@vitejs/plugin-vue'

// Element UI 自动导入支持
import AutoImport from 'unplugin-auto-import/vite'
import Components from 'unplugin-vue-components/vite'
import {ElementPlusResolver} from 'unplugin-vue-components/resolvers'

// https://vitejs.dev/config/
export default defineConfig({
    plugins: [
        vue(),
        AutoImport({
            resolvers: [ElementPlusResolver()],
        }),
        Components({
            resolvers: [ElementPlusResolver()],
        })],
    server: {
        port: 3000,   //设定前端运行的端口
        open: true,
        host: '0.0.0.0',  // 允许外部访问
        proxy: {
            '/api': {
                target: 'http://localhost:8080',  // 后端服务器地址
                changeOrigin: true,               // 允许跨域
                secure: false,                    // 如果是 https 接口，需要配置这个参数
                // rewrite: (path) => path.replace(/^\/api/, '') // 如果后端没有 /api 前缀，取消注释这行
            }
        }
    },
    base: './'
})
