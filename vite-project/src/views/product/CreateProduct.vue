<template>
  <div class="create_product bgimage">
    <h1 class="create-product-title">发布二手商品</h1>
    <el-form ref="formRef" :model="formData" label-width="120px" class="product-form">
      <el-form-item label="商品名称" prop="title">
        <el-input 
          v-model="title" 
          placeholder="请输入商品名称（如：iPhone 13 Pro）"
          style="width: 400px;"
          maxlength="50"
          show-word-limit
        ></el-input>
      </el-form-item>

      <el-form-item label="出售价格" prop="price">
        <el-input-number
          v-model="price"
          :min="0"
          :max="999999"
          :precision="2"
          :step="10"
          placeholder="请输入出售价格"
          style="width: 400px;"
        />
        <span style="margin-left: 10px; color: #909399;">元</span>
      </el-form-item>

      <el-form-item label="新旧程度" prop="rate">
        <el-rate
          v-model="rate"
          :max="5"
          show-text
          :texts="['几乎全坏', '有明显瑕疵', '使用痕迹明显', '轻微使用痕迹', '几乎全新']"
          :colors="['#F56C6C', '#E6A23C', '#409EFF', '#67C23A', '#67C23A']"
        />
        <div style="margin-top: 8px; font-size: 12px; color: #909399;">
          <p>⭐ 1星：几乎全坏 - 功能严重受损</p>
          <p>⭐⭐ 2星：有明显瑕疵 - 外观或功能有明显问题</p>
          <p>⭐⭐⭐ 3星：使用痕迹明显 - 正常使用但有磨损</p>
          <p>⭐⭐⭐⭐ 4星：轻微使用痕迹 - 保养良好</p>
          <p>⭐⭐⭐⭐⭐ 5星：几乎全新 - 极少使用或未拆封</p>
        </div>
      </el-form-item>

      <el-form-item label="商品简介" prop="description">
        <el-input
          v-model="description"
          type="textarea"
          :rows="3"
          placeholder="简要描述商品特点、购买时间、使用情况等（50字以内）"
          style="width: 400px;"
          maxlength="50"
          show-word-limit
        ></el-input>
      </el-form-item>

      <el-form-item label="详细说明" prop="detail">
        <el-input
          v-model="detail"
          type="textarea"
          :rows="5"
          placeholder="详细描述商品状况、配件情况、交易方式等（200字以内）"
          style="width: 400px;"
          maxlength="200"
          show-word-limit
        ></el-input>
      </el-form-item>

      <!-- 分类功能已禁用
      <el-form-item label="商品分类" prop="columnIds">
        <el-select
          v-model="selectedColumnIds"
          multiple
          placeholder="请选择商品分类（可多选）"
          style="width: 400px;"
          collapse-tags
          collapse-tags-tooltip
          :disabled="allColumns.length === 0"
        >
          <el-option
            v-for="column in allColumns"
            :key="column.id"
            :label="column.theme"
            :value="column.id"
          />
        </el-select>
        <div style="margin-top: 8px; font-size: 12px; color: #909399;">
          <span v-if="allColumns.length === 0" style="color: #F56C6C;">
            ⚠️ 分类功能暂不可用，可以先不选择分类
          </span>
          <span v-else>
            建议选择1-3个最相关的分类，方便买家找到
          </span>
        </div>
      </el-form-item>
      -->

      <el-form-item label="商品信息">
        <div class="specifications-container">
          <div v-for="(spec, index) in specifications" :key="index" class="specification-item">
            <el-input
              v-model="spec.item"
              placeholder="信息名称（如：品牌、型号）"
              style="width: 180px; margin-right: 10px;"
            ></el-input>
            <el-input
              v-model="spec.value"
              placeholder="信息内容（如：Apple、256GB）"
              style="width: 180px; margin-right: 10px;"
            ></el-input>
            <el-button type="danger" size="small" @click="removeSpecification(index)">删除</el-button>
          </div>
          <el-button type="primary" size="small" @click="addSpecification" style="margin-top: 10px;">
            <el-icon><Plus /></el-icon>
            添加商品信息
          </el-button>
        </div>
        <div style="margin-top: 8px; font-size: 12px; color: #909399;">
          建议添加：品牌、型号、购买时间、保修情况、配件清单等
        </div>
      </el-form-item>

      <el-form-item label="商品图片" prop="cover">
        <el-upload
          action="#"
          list-type="picture-card"
          :auto-upload="false"
          :http-request="customUpload"
          :file-list="fileList"
          :on-change="handleChange"
          :on-remove="handleRemove"
          :on-preview="handlePictureCardPreview"
          :limit="6"
          multiple
        >
          <el-icon><Plus /></el-icon>
        </el-upload>
        <div style="margin-top: 8px; font-size: 12px; color: #909399;">
          <p>📸 建议上传3-6张图片，展示商品各个角度</p>
          <p>✅ 第一张图片将作为封面显示</p>
          <p>⚠️ 请确保图片清晰，真实反映商品状况</p>
          <p>📏 单张图片不超过1MB</p>
        </div>
        <el-dialog v-model="dialogVisible" width="60%">
          <img class="dialog-image" :src="dialogImageUrl" alt="预览图片" />
        </el-dialog>
      </el-form-item>

      <el-form-item>
        <el-button 
          @click.prevent="handleCreateProduct" 
          :disabled="createDisabled" 
          type="primary" 
          size="large"
          style="width: 200px;"
        >
          <el-icon><Upload /></el-icon>
          发布商品
        </el-button>
        <el-button 
          @click="resetForm" 
          size="large"
          style="width: 120px; margin-left: 20px;"
        >
          重置
        </el-button>
      </el-form-item>

      <el-alert
        title="温馨提示"
        type="info"
        :closable="false"
        style="margin-top: 20px; width: 400px;"
      >
        <template #default>
          <p>• 请如实描述商品状况，上传真实图片</p>
          <p>• 价格合理，有助于快速成交</p>
          <p>• 发布后可在个人中心管理商品</p>
          <p>• 禁止发布违禁品、假冒伪劣商品</p>
        </template>
      </el-alert>
    </el-form>
  </div>
</template>

<script lang="ts" setup>
import { ref, computed, onMounted, reactive } from 'vue';
import { ElMessage } from 'element-plus';
import type { UploadFile } from 'element-plus';
import { createProduct } from "../../api/product";
// import { getAllColumns } from "../../api/columns"; // 已禁用分类功能
import { Plus, Upload } from '@element-plus/icons-vue';
import { getImage } from '../../api/tools';
import { Specification } from "../../api/specification.ts";
import { useRouter } from 'vue-router';

const router = useRouter();

// 商品基本信息
const title = ref('');
const description = ref('');
const detail = ref('');
const price = ref<number>(0);
const rate = ref<number>(5); // 默认5星（几乎全新）
const specifications = ref<Specification[]>([
  { item: '品牌', value: '' },
  { item: '购买时间', value: '' },
  { item: '保修情况', value: '' }
]);
const MAX_SIZE = 1024 * 1024; // 1MB

// 封面数组
const cover = ref<string[]>([]);

// 表单数据对象（用于 el-form 的 :model 绑定）
const formData = reactive({
  title,
  description,
  detail,
  price,
  rate,
  cover
});

// 栏目相关 - 已禁用
// const allColumns = ref<{id: number, theme: string}[]>([]);
// const selectedColumnIds = ref<number[]>([]);

// el-upload 相关
const fileList = ref<UploadFile[]>([]);
const dialogImageUrl = ref('');
const dialogVisible = ref(false);

// 计算属性 - 检查必填项
const createDisabled = computed(() => {
  return !title.value || 
         !description.value || 
         price.value === null || 
         price.value <= 0 ||
         rate.value === 0 ||
         cover.value.length === 0;
         // 移除了 selectedColumnIds 的必填检查
});

// 添加和删除规格
function addSpecification() {
  specifications.value.push({ item: '', value: '' });
}

function removeSpecification(index: number) {
  specifications.value.splice(index, 1);
}

// 自定义上传函数 - 阻止默认上传行为
function customUpload(options: any) {
  console.log('🚫 customUpload 被调用（已阻止默认上传）:', options);
  // 不做任何事情，完全阻止默认上传
  return Promise.resolve();
}

// 图片上传处理
async function handleChange(file: UploadFile, newFileList: UploadFile[]) {
  console.log('📸 handleChange 触发');
  console.log('  - 文件名:', file.name);
  console.log('  - 文件大小:', file.size, 'bytes');
  console.log('  - 当前文件列表长度:', newFileList.length);
  console.log('  - 已上传图片数量:', cover.value.length);
  
  const rawFile = file.raw;
  if (!rawFile) {
    console.warn('⚠️ rawFile 为空，跳过处理');
    return;
  }
  
  if (rawFile.size > MAX_SIZE) {
    console.error('❌ 图片过大:', rawFile.size, '> MAX_SIZE:', MAX_SIZE);
    ElMessage.error('图片大小不能超过1MB');
    newFileList.pop();
    fileList.value = newFileList;
    return;
  }

  // 检查图片数量限制
  if (cover.value.length >= 6) {
    console.warn('⚠️ 已达到图片数量上限 (6张)');
    ElMessage.warning('最多只能上传6张图片');
    newFileList.pop();
    fileList.value = newFileList;
    return;
  }

  console.log('🚀 开始调用 getImage API...');
  try {
    const res = await getImage(rawFile);
    console.log('✅ getImage API 响应:', res);
    
    if (res && res.code === '200') {
      console.log("✅ 上传成功，图片URL:", res.data);
      cover.value.push(res.data);
      file.url = res.data;
      fileList.value = newFileList;
      console.log('📦 更新后的 cover 数组:', cover.value);
      ElMessage.success('图片上传成功');
    } else {
      console.error('❌ 上传失败，响应码:', res?.code);
      newFileList.pop();
      fileList.value = newFileList;
      ElMessage.error('图片上传失败');
    }
  } catch (error) {
    console.error('💥 图片上传异常:', error);
    newFileList.pop();
    fileList.value = newFileList;
    ElMessage.error('图片上传异常');
  }
}

// 删除图片
const handleRemove = (file: UploadFile) => {
  console.log('🗑️ 删除图片');
  console.log('  - 文件名:', file.name);
  console.log('  - 文件URL:', file.url);
  console.log('  - 删除前 cover 数组:', cover.value);
  
  const urlToRemove = file.url;
  fileList.value = fileList.value.filter(item => item.uid !== file.uid);
  if (urlToRemove) {
    cover.value = cover.value.filter(url => url !== urlToRemove);
  }
  
  console.log('  - 删除后 cover 数组:', cover.value);
  console.log('  - 删除后文件列表长度:', fileList.value.length);
};

// 预览图片
const handlePictureCardPreview = (file: UploadFile) => {
  console.log('👁️ 预览图片:', file.url);
  dialogImageUrl.value = file.url || '';
  dialogVisible.value = true;
};

// 创建商品
async function handleCreateProduct() {
  console.log('🚀 ========== 开始发布商品 ==========');
  
  // 表单验证检查
  console.log('📋 表单验证状态:');
  console.log('  - 标题是否填写:', !!title.value, '值:', title.value);
  console.log('  - 简介是否填写:', !!description.value, '值:', description.value);
  console.log('  - 价格是否有效:', price.value > 0, '值:', price.value);
  console.log('  - 成色评分:', rate.value);
  console.log('  - 图片数量:', cover.value.length);
  console.log('  - 按钮是否禁用:', createDisabled.value);
  
  if (createDisabled.value) {
    console.error('❌ 表单验证未通过，无法提交');
    ElMessage.warning('请填写完整信息后再发布');
    return;
  }
  
  const token = sessionStorage.getItem('token');
  console.log('🔑 Token 检查:', token ? '✅ 存在' : '❌ 不存在');
  
  if (!token) {
    console.error('❌ 未登录，跳转到登录页');
    ElMessage.error('请先登录!');
    router.push('/login');
    return;
  }

  console.log('📝 表单数据:');
  console.log('  - 标题:', title.value);
  console.log('  - 价格:', price.value);
  console.log('  - 成色评分:', rate.value);
  console.log('  - 简介:', description.value);
  console.log('  - 详细说明:', detail.value);
  console.log('  - 图片数量:', cover.value.length);
  console.log('  - 图片URLs:', cover.value);
  console.log('  - 规格信息:', specifications.value);

  // 过滤掉空的规格信息
  const validSpecifications = specifications.value.filter(
    spec => spec.item.trim() !== '' && spec.value.trim() !== ''
  );
  console.log('✅ 有效规格数量:', validSpecifications.length);
  console.log('📋 有效规格:', validSpecifications);

  // 检查必填项
  if (cover.value.length === 0) {
    console.error('❌ 缺少商品图片');
    ElMessage.error('请至少上传一张商品图片');
    return;
  }

  const payload = {
    title: title.value,
    price: price.value,
    rate: rate.value,
    description: description.value,
    cover: cover.value,
    detail: detail.value || description.value, // 如果没填详细说明，用简介代替
    specifications: validSpecifications.length > 0 ? validSpecifications : [], // 如果没有有效规格，传空数组
    columnIds: [], // 分类功能已禁用，传空数组
  };

  console.log('📦 发送到后端的完整 payload:', JSON.stringify(payload, null, 2));

  try {
    console.log('🌐 调用 createProduct API...');
    const res = await createProduct(payload);
    console.log('📨 API 响应:', res);
    
    if (res.data.code === '200') {
      console.log('✅ 商品发布成功！');
      ElMessage.success('商品发布成功！');
      // 跳转到商品列表页
      console.log('⏱️ 1.5秒后跳转到商品列表页...');
      setTimeout(() => {
        router.push('/home/all-products');
      }, 1500);
    } else {
      console.error('❌ 发布失败，错误信息:', res.data?.message || res.data);
      ElMessage.error(res.data?.message || '发布失败，请重试');
    }
  } catch (error: any) {
    console.error("💥 发布商品异常:", error);
    
    // 安全地访问 error 属性
    if (error) {
      console.error("  - 错误类型:", error?.name || 'Unknown');
      console.error("  - 错误信息:", error?.message || 'No message');
      console.error("  - 响应状态:", error?.response?.status);
      console.error("  - 响应数据:", error?.response?.data);
    }
    
    // 根据不同的错误类型显示不同的提示
    if (error?.response) {
      // 服务器返回了错误响应
      const status = error.response.status;
      const errorMsg = error.response.data?.message || error.response.data?.error || '服务器错误';
      
      if (status === 500) {
        ElMessage.error(`服务器内部错误：${errorMsg}`);
      } else if (status === 400) {
        ElMessage.error(`请求参数错误：${errorMsg}`);
      } else if (status === 401) {
        ElMessage.error('未授权，请重新登录');
        router.push('/login');
      } else {
        ElMessage.error(`发布失败（${status}）：${errorMsg}`);
      }
    } else if (error?.request) {
      // 请求已发送但没有收到响应
      ElMessage.error('网络错误，请检查网络连接');
    } else {
      // 其他错误
      ElMessage.error(`发布失败：${error?.message || '未知错误'}`);
    }
  }
  
  console.log('========== 发布商品流程结束 ==========');
}

// 重置表单
function resetForm() {
  console.log('🔄 重置表单');
  title.value = '';
  description.value = '';
  detail.value = '';
  price.value = 0;
  rate.value = 5;
  cover.value = [];
  fileList.value = [];
  specifications.value = [
    { item: '品牌', value: '' },
    { item: '购买时间', value: '' },
    { item: '保修情况', value: '' }
  ];
  console.log('✅ 表单已重置');
  // selectedColumnIds.value = []; // 分类功能已禁用
  ElMessage.info('表单已重置');
}

// 组件挂载时获取所有栏目 - 已禁用分类功能
onMounted(async () => {
  console.log('🎬 ========== CreateProduct 页面加载 ==========');
  console.log('📍 当前路由:', router.currentRoute.value.path);
  console.log('👤 用户名:', sessionStorage.getItem('username'));
  console.log('🔑 Token:', sessionStorage.getItem('token') ? '✅ 存在' : '❌ 不存在');
  console.log('📦 分类功能状态: 已禁用');
  console.log('========================================');
  
  /* 原分类获取代码
  try {
    const res = await getAllColumns();
    if (res.data.code === '200') {
      allColumns.value = res.data.data;
      console.log('成功获取分类列表:', allColumns.value.length, '个');
    } else {
      console.warn("获取分类列表失败，但不影响发布商品");
      ElMessage.warning("分类功能暂不可用，可以先不选择分类");
    }
  } catch (error) {
    console.warn("获取分类失败:", error);
  }
  */
});
</script>

<style scoped>
.create_product {
  background: #f0f2f5; /* 改成和 AllProduct 一样的灰白色背景 */
  min-height: 100vh;
  padding: 90px 20px 60px;
  margin-top: -80px;
  padding-top: 90px;
  box-sizing: border-box;
}

.bgimage {
  /* 保留这个类以防其他地方引用 */
}

.create-product-title {
  text-align: center;
  margin-top: 0;
  margin-bottom: 30px;
  color: #333; /* 改成深色文字 */
  font-size: 32px;
  font-weight: bold;
  text-shadow: none; /* 移除阴影 */
}

.product-form {
  max-width: 700px;
  margin: auto;
  background: #fff; /* 纯白色背景 */
  padding: 40px;
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0,0,0,0.05); /* 更柔和的阴影 */
  border: 1px solid #fff;
}

.dialog-image {
  max-width: 100%;
  height: auto;
  display: block;
  margin: 0 auto;
}

.specifications-container {
  width: 100%;
}

.specification-item {
  display: flex;
  align-items: center;
  margin-bottom: 12px;
  gap: 10px;
}

:deep(.el-form-item__label) {
  color: #333;
  font-weight: 600;
}

:deep(.el-rate__text) {
  color: #606266;
  font-size: 14px;
}

:deep(.el-upload--picture-card) {
  width: 120px;
  height: 120px;
  line-height: 120px;
}

:deep(.el-upload-list--picture-card .el-upload-list__item) {
  width: 120px;
  height: 120px;
}

:deep(.el-alert__content) {
  padding: 0;
}

:deep(.el-alert__content p) {
  margin: 5px 0;
  font-size: 13px;
}
</style>