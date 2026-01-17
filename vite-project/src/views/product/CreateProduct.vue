<!--&lt;!&ndash;<template>&ndash;&gt;-->
<!--&lt;!&ndash;  <div class="create_product bgimage">&ndash;&gt;-->
<!--&lt;!&ndash;    <h1 class="create-product-title">发布二手商品</h1>&ndash;&gt;-->
<!--&lt;!&ndash;    <el-form ref="formRef" :model="formData" label-width="120px" class="product-form">&ndash;&gt;-->
<!--&lt;!&ndash;      <el-form-item label="商品名称" prop="title">&ndash;&gt;-->
<!--&lt;!&ndash;        <el-input &ndash;&gt;-->
<!--&lt;!&ndash;          v-model="title" &ndash;&gt;-->
<!--&lt;!&ndash;          placeholder="请输入商品名称（如：iPhone 13 Pro）"&ndash;&gt;-->
<!--&lt;!&ndash;          style="width: 400px;"&ndash;&gt;-->
<!--&lt;!&ndash;          maxlength="50"&ndash;&gt;-->
<!--&lt;!&ndash;          show-word-limit&ndash;&gt;-->
<!--&lt;!&ndash;        ></el-input>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->

<!--&lt;!&ndash;      <el-form-item label="出售价格" prop="price">&ndash;&gt;-->
<!--&lt;!&ndash;        <el-input-number&ndash;&gt;-->
<!--&lt;!&ndash;          v-model="price"&ndash;&gt;-->
<!--&lt;!&ndash;          :min="0"&ndash;&gt;-->
<!--&lt;!&ndash;          :max="999999"&ndash;&gt;-->
<!--&lt;!&ndash;          :precision="2"&ndash;&gt;-->
<!--&lt;!&ndash;          :step="10"&ndash;&gt;-->
<!--&lt;!&ndash;          placeholder="请输入出售价格"&ndash;&gt;-->
<!--&lt;!&ndash;          style="width: 400px;"&ndash;&gt;-->
<!--&lt;!&ndash;        />&ndash;&gt;-->
<!--&lt;!&ndash;        <span style="margin-left: 10px; color: #909399;">元</span>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->

<!--&lt;!&ndash;      <el-form-item label="新旧程度" prop="rate">&ndash;&gt;-->
<!--&lt;!&ndash;        <el-rate&ndash;&gt;-->
<!--&lt;!&ndash;          v-model="rate"&ndash;&gt;-->
<!--&lt;!&ndash;          :max="5"&ndash;&gt;-->
<!--&lt;!&ndash;          show-text&ndash;&gt;-->
<!--&lt;!&ndash;          :texts="['几乎全坏', '有明显瑕疵', '使用痕迹明显', '轻微使用痕迹', '几乎全新']"&ndash;&gt;-->
<!--&lt;!&ndash;          :colors="['#F56C6C', '#E6A23C', '#409EFF', '#67C23A', '#67C23A']"&ndash;&gt;-->
<!--&lt;!&ndash;        />&ndash;&gt;-->
<!--&lt;!&ndash;        <div style="margin-top: 8px; font-size: 12px; color: #909399;">&ndash;&gt;-->
<!--&lt;!&ndash;          <p>⭐ 1星：几乎全坏 - 功能严重受损</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>⭐⭐ 2星：有明显瑕疵 - 外观或功能有明显问题</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>⭐⭐⭐ 3星：使用痕迹明显 - 正常使用但有磨损</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>⭐⭐⭐⭐ 4星：轻微使用痕迹 - 保养良好</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>⭐⭐⭐⭐⭐ 5星：几乎全新 - 极少使用或未拆封</p>&ndash;&gt;-->
<!--&lt;!&ndash;        </div>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->

<!--&lt;!&ndash;      <el-form-item label="商品简介" prop="description">&ndash;&gt;-->
<!--&lt;!&ndash;        <el-input&ndash;&gt;-->
<!--&lt;!&ndash;          v-model="description"&ndash;&gt;-->
<!--&lt;!&ndash;          type="textarea"&ndash;&gt;-->
<!--&lt;!&ndash;          :rows="3"&ndash;&gt;-->
<!--&lt;!&ndash;          placeholder="简要描述商品特点、购买时间、使用情况等（50字以内）"&ndash;&gt;-->
<!--&lt;!&ndash;          style="width: 400px;"&ndash;&gt;-->
<!--&lt;!&ndash;          maxlength="50"&ndash;&gt;-->
<!--&lt;!&ndash;          show-word-limit&ndash;&gt;-->
<!--&lt;!&ndash;        ></el-input>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->

<!--&lt;!&ndash;      <el-form-item label="详细说明" prop="detail">&ndash;&gt;-->
<!--&lt;!&ndash;        <el-input&ndash;&gt;-->
<!--&lt;!&ndash;          v-model="detail"&ndash;&gt;-->
<!--&lt;!&ndash;          type="textarea"&ndash;&gt;-->
<!--&lt;!&ndash;          :rows="5"&ndash;&gt;-->
<!--&lt;!&ndash;          placeholder="详细描述商品状况、配件情况、交易方式等（200字以内）"&ndash;&gt;-->
<!--&lt;!&ndash;          style="width: 400px;"&ndash;&gt;-->
<!--&lt;!&ndash;          maxlength="200"&ndash;&gt;-->
<!--&lt;!&ndash;          show-word-limit&ndash;&gt;-->
<!--&lt;!&ndash;        ></el-input>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->

<!--&lt;!&ndash;      &lt;!&ndash; 分类功能已禁用&ndash;&gt;-->
<!--&lt;!&ndash;      <el-form-item label="商品分类" prop="columnIds">&ndash;&gt;-->
<!--&lt;!&ndash;        <el-select&ndash;&gt;-->
<!--&lt;!&ndash;          v-model="selectedColumnIds"&ndash;&gt;-->
<!--&lt;!&ndash;          multiple&ndash;&gt;-->
<!--&lt;!&ndash;          placeholder="请选择商品分类（可多选）"&ndash;&gt;-->
<!--&lt;!&ndash;          style="width: 400px;"&ndash;&gt;-->
<!--&lt;!&ndash;          collapse-tags&ndash;&gt;-->
<!--&lt;!&ndash;          collapse-tags-tooltip&ndash;&gt;-->
<!--&lt;!&ndash;          :disabled="allColumns.length === 0"&ndash;&gt;-->
<!--&lt;!&ndash;        >&ndash;&gt;-->
<!--&lt;!&ndash;          <el-option&ndash;&gt;-->
<!--&lt;!&ndash;            v-for="column in allColumns"&ndash;&gt;-->
<!--&lt;!&ndash;            :key="column.id"&ndash;&gt;-->
<!--&lt;!&ndash;            :label="column.theme"&ndash;&gt;-->
<!--&lt;!&ndash;            :value="column.id"&ndash;&gt;-->
<!--&lt;!&ndash;          />&ndash;&gt;-->
<!--&lt;!&ndash;        </el-select>&ndash;&gt;-->
<!--&lt;!&ndash;        <div style="margin-top: 8px; font-size: 12px; color: #909399;">&ndash;&gt;-->
<!--&lt;!&ndash;          <span v-if="allColumns.length === 0" style="color: #F56C6C;">&ndash;&gt;-->
<!--&lt;!&ndash;            ⚠️ 分类功能暂不可用，可以先不选择分类&ndash;&gt;-->
<!--&lt;!&ndash;          </span>&ndash;&gt;-->
<!--&lt;!&ndash;          <span v-else>&ndash;&gt;-->
<!--&lt;!&ndash;            建议选择1-3个最相关的分类，方便买家找到&ndash;&gt;-->
<!--&lt;!&ndash;          </span>&ndash;&gt;-->
<!--&lt;!&ndash;        </div>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->
<!--&lt;!&ndash;      &ndash;&gt;&ndash;&gt;-->

<!--&lt;!&ndash;      <el-form-item label="商品信息">&ndash;&gt;-->
<!--&lt;!&ndash;        <div class="specifications-container">&ndash;&gt;-->
<!--&lt;!&ndash;          <div v-for="(spec, index) in specifications" :key="index" class="specification-item">&ndash;&gt;-->
<!--&lt;!&ndash;            <el-input&ndash;&gt;-->
<!--&lt;!&ndash;              v-model="spec.item"&ndash;&gt;-->
<!--&lt;!&ndash;              placeholder="信息名称（如：品牌、型号）"&ndash;&gt;-->
<!--&lt;!&ndash;              style="width: 180px; margin-right: 10px;"&ndash;&gt;-->
<!--&lt;!&ndash;            ></el-input>&ndash;&gt;-->
<!--&lt;!&ndash;            <el-input&ndash;&gt;-->
<!--&lt;!&ndash;              v-model="spec.value"&ndash;&gt;-->
<!--&lt;!&ndash;              placeholder="信息内容（如：Apple、256GB）"&ndash;&gt;-->
<!--&lt;!&ndash;              style="width: 180px; margin-right: 10px;"&ndash;&gt;-->
<!--&lt;!&ndash;            ></el-input>&ndash;&gt;-->
<!--&lt;!&ndash;            <el-button type="danger" size="small" @click="removeSpecification(index)">删除</el-button>&ndash;&gt;-->
<!--&lt;!&ndash;          </div>&ndash;&gt;-->
<!--&lt;!&ndash;          <el-button type="primary" size="small" @click="addSpecification" style="margin-top: 10px;">&ndash;&gt;-->
<!--&lt;!&ndash;            <el-icon><Plus /></el-icon>&ndash;&gt;-->
<!--&lt;!&ndash;            添加商品信息&ndash;&gt;-->
<!--&lt;!&ndash;          </el-button>&ndash;&gt;-->
<!--&lt;!&ndash;        </div>&ndash;&gt;-->
<!--&lt;!&ndash;        <div style="margin-top: 8px; font-size: 12px; color: #909399;">&ndash;&gt;-->
<!--&lt;!&ndash;          建议添加：品牌、型号、购买时间、保修情况、配件清单等&ndash;&gt;-->
<!--&lt;!&ndash;        </div>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->

<!--&lt;!&ndash;      <el-form-item label="商品图片" prop="cover">&ndash;&gt;-->
<!--&lt;!&ndash;        <el-upload&ndash;&gt;-->
<!--&lt;!&ndash;          action="#"&ndash;&gt;-->
<!--&lt;!&ndash;          list-type="picture-card"&ndash;&gt;-->
<!--&lt;!&ndash;          :auto-upload="false"&ndash;&gt;-->
<!--&lt;!&ndash;          :http-request="customUpload"&ndash;&gt;-->
<!--&lt;!&ndash;          :file-list="fileList"&ndash;&gt;-->
<!--&lt;!&ndash;          :on-change="handleChange"&ndash;&gt;-->
<!--&lt;!&ndash;          :on-remove="handleRemove"&ndash;&gt;-->
<!--&lt;!&ndash;          :on-preview="handlePictureCardPreview"&ndash;&gt;-->
<!--&lt;!&ndash;          :limit="6"&ndash;&gt;-->
<!--&lt;!&ndash;          multiple&ndash;&gt;-->
<!--&lt;!&ndash;        >&ndash;&gt;-->
<!--&lt;!&ndash;          <el-icon><Plus /></el-icon>&ndash;&gt;-->
<!--&lt;!&ndash;        </el-upload>&ndash;&gt;-->
<!--&lt;!&ndash;        <div style="margin-top: 8px; font-size: 12px; color: #909399;">&ndash;&gt;-->
<!--&lt;!&ndash;          <p>📸 建议上传3-6张图片，展示商品各个角度</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>✅ 第一张图片将作为封面显示</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>⚠️ 请确保图片清晰，真实反映商品状况</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>📏 单张图片不超过1MB</p>&ndash;&gt;-->
<!--&lt;!&ndash;        </div>&ndash;&gt;-->
<!--&lt;!&ndash;        <el-dialog v-model="dialogVisible" width="60%">&ndash;&gt;-->
<!--&lt;!&ndash;          <img class="dialog-image" :src="dialogImageUrl" alt="预览图片" />&ndash;&gt;-->
<!--&lt;!&ndash;        </el-dialog>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->

<!--&lt;!&ndash;      <el-form-item>&ndash;&gt;-->
<!--&lt;!&ndash;        <el-button &ndash;&gt;-->
<!--&lt;!&ndash;          @click.prevent="handleCreateProduct" &ndash;&gt;-->
<!--&lt;!&ndash;          :disabled="createDisabled" &ndash;&gt;-->
<!--&lt;!&ndash;          type="primary" &ndash;&gt;-->
<!--&lt;!&ndash;          size="large"&ndash;&gt;-->
<!--&lt;!&ndash;          style="width: 200px;"&ndash;&gt;-->
<!--&lt;!&ndash;        >&ndash;&gt;-->
<!--&lt;!&ndash;          <el-icon><Upload /></el-icon>&ndash;&gt;-->
<!--&lt;!&ndash;          发布商品&ndash;&gt;-->
<!--&lt;!&ndash;        </el-button>&ndash;&gt;-->
<!--&lt;!&ndash;        <el-button &ndash;&gt;-->
<!--&lt;!&ndash;          @click="resetForm" &ndash;&gt;-->
<!--&lt;!&ndash;          size="large"&ndash;&gt;-->
<!--&lt;!&ndash;          style="width: 120px; margin-left: 20px;"&ndash;&gt;-->
<!--&lt;!&ndash;        >&ndash;&gt;-->
<!--&lt;!&ndash;          重置&ndash;&gt;-->
<!--&lt;!&ndash;        </el-button>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-form-item>&ndash;&gt;-->

<!--&lt;!&ndash;      <el-alert&ndash;&gt;-->
<!--&lt;!&ndash;        title="温馨提示"&ndash;&gt;-->
<!--&lt;!&ndash;        type="info"&ndash;&gt;-->
<!--&lt;!&ndash;        :closable="false"&ndash;&gt;-->
<!--&lt;!&ndash;        style="margin-top: 20px; width: 400px;"&ndash;&gt;-->
<!--&lt;!&ndash;      >&ndash;&gt;-->
<!--&lt;!&ndash;        <template #default>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>• 请如实描述商品状况，上传真实图片</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>• 价格合理，有助于快速成交</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>• 发布后可在个人中心管理商品</p>&ndash;&gt;-->
<!--&lt;!&ndash;          <p>• 禁止发布违禁品、假冒伪劣商品</p>&ndash;&gt;-->
<!--&lt;!&ndash;        </template>&ndash;&gt;-->
<!--&lt;!&ndash;      </el-alert>&ndash;&gt;-->
<!--&lt;!&ndash;    </el-form>&ndash;&gt;-->
<!--&lt;!&ndash;  </div>&ndash;&gt;-->
<!--&lt;!&ndash;</template>&ndash;&gt;-->

<!--&lt;!&ndash;<script lang="ts" setup>&ndash;&gt;-->
<!--&lt;!&ndash;import { ref, computed, onMounted, reactive } from 'vue';&ndash;&gt;-->
<!--&lt;!&ndash;import { ElMessage } from 'element-plus';&ndash;&gt;-->
<!--&lt;!&ndash;import type { UploadFile } from 'element-plus';&ndash;&gt;-->
<!--&lt;!&ndash;import { createProduct } from "../../api/product";&ndash;&gt;-->
<!--&lt;!&ndash;// import { getAllColumns } from "../../api/columns"; // 已禁用分类功能&ndash;&gt;-->
<!--&lt;!&ndash;import { Plus, Upload } from '@element-plus/icons-vue';&ndash;&gt;-->
<!--&lt;!&ndash;import { getImage } from '../../api/tools';&ndash;&gt;-->
<!--&lt;!&ndash;import { Specification } from "../../api/specification.ts";&ndash;&gt;-->
<!--&lt;!&ndash;import { useRouter } from 'vue-router';&ndash;&gt;-->

<!--&lt;!&ndash;const router = useRouter();&ndash;&gt;-->

<!--&lt;!&ndash;// 商品基本信息&ndash;&gt;-->
<!--&lt;!&ndash;const title = ref('');&ndash;&gt;-->
<!--&lt;!&ndash;const description = ref('');&ndash;&gt;-->
<!--&lt;!&ndash;const detail = ref('');&ndash;&gt;-->
<!--&lt;!&ndash;const price = ref<number>(0);&ndash;&gt;-->
<!--&lt;!&ndash;const rate = ref<number>(5); // 默认5星（几乎全新）&ndash;&gt;-->
<!--&lt;!&ndash;const specifications = ref<Specification[]>([&ndash;&gt;-->
<!--&lt;!&ndash;  { item: '品牌', value: '' },&ndash;&gt;-->
<!--&lt;!&ndash;  { item: '购买时间', value: '' },&ndash;&gt;-->
<!--&lt;!&ndash;  { item: '保修情况', value: '' }&ndash;&gt;-->
<!--&lt;!&ndash;]);&ndash;&gt;-->
<!--&lt;!&ndash;const MAX_SIZE = 1024 * 1024; // 1MB&ndash;&gt;-->

<!--&lt;!&ndash;// 封面数组&ndash;&gt;-->
<!--&lt;!&ndash;const cover = ref<string[]>([]);&ndash;&gt;-->

<!--&lt;!&ndash;// 表单数据对象（用于 el-form 的 :model 绑定）&ndash;&gt;-->
<!--&lt;!&ndash;const formData = reactive({&ndash;&gt;-->
<!--&lt;!&ndash;  title,&ndash;&gt;-->
<!--&lt;!&ndash;  description,&ndash;&gt;-->
<!--&lt;!&ndash;  detail,&ndash;&gt;-->
<!--&lt;!&ndash;  price,&ndash;&gt;-->
<!--&lt;!&ndash;  rate,&ndash;&gt;-->
<!--&lt;!&ndash;  cover&ndash;&gt;-->
<!--&lt;!&ndash;});&ndash;&gt;-->

<!--&lt;!&ndash;// 栏目相关 - 已禁用&ndash;&gt;-->
<!--&lt;!&ndash;// const allColumns = ref<{id: number, theme: string}[]>([]);&ndash;&gt;-->
<!--&lt;!&ndash;// const selectedColumnIds = ref<number[]>([]);&ndash;&gt;-->

<!--&lt;!&ndash;// el-upload 相关&ndash;&gt;-->
<!--&lt;!&ndash;const fileList = ref<UploadFile[]>([]);&ndash;&gt;-->
<!--&lt;!&ndash;const dialogImageUrl = ref('');&ndash;&gt;-->
<!--&lt;!&ndash;const dialogVisible = ref(false);&ndash;&gt;-->

<!--&lt;!&ndash;// 计算属性 - 检查必填项&ndash;&gt;-->
<!--&lt;!&ndash;const createDisabled = computed(() => {&ndash;&gt;-->
<!--&lt;!&ndash;  return !title.value || &ndash;&gt;-->
<!--&lt;!&ndash;         !description.value || &ndash;&gt;-->
<!--&lt;!&ndash;         price.value === null || &ndash;&gt;-->
<!--&lt;!&ndash;         price.value <= 0 ||&ndash;&gt;-->
<!--&lt;!&ndash;         rate.value === 0 ||&ndash;&gt;-->
<!--&lt;!&ndash;         cover.value.length === 0;&ndash;&gt;-->
<!--&lt;!&ndash;         // 移除了 selectedColumnIds 的必填检查&ndash;&gt;-->
<!--&lt;!&ndash;});&ndash;&gt;-->

<!--&lt;!&ndash;// 添加和删除规格&ndash;&gt;-->
<!--&lt;!&ndash;function addSpecification() {&ndash;&gt;-->
<!--&lt;!&ndash;  specifications.value.push({ item: '', value: '' });&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;function removeSpecification(index: number) {&ndash;&gt;-->
<!--&lt;!&ndash;  specifications.value.splice(index, 1);&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;// 自定义上传函数 - 阻止默认上传行为&ndash;&gt;-->
<!--&lt;!&ndash;function customUpload(options: any) {&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('🚫 customUpload 被调用（已阻止默认上传）:', options);&ndash;&gt;-->
<!--&lt;!&ndash;  // 不做任何事情，完全阻止默认上传&ndash;&gt;-->
<!--&lt;!&ndash;  return Promise.resolve();&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;// 图片上传处理&ndash;&gt;-->
<!--&lt;!&ndash;async function handleChange(file: UploadFile, newFileList: UploadFile[]) {&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('📸 handleChange 触发');&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 文件名:', file.name);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 文件大小:', file.size, 'bytes');&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 当前文件列表长度:', newFileList.length);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 已上传图片数量:', cover.value.length);&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  const rawFile = file.raw;&ndash;&gt;-->
<!--&lt;!&ndash;  if (!rawFile) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.warn('⚠️ rawFile 为空，跳过处理');&ndash;&gt;-->
<!--&lt;!&ndash;    return;&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  if (rawFile.size > MAX_SIZE) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.error('❌ 图片过大:', rawFile.size, '> MAX_SIZE:', MAX_SIZE);&ndash;&gt;-->
<!--&lt;!&ndash;    ElMessage.error('图片大小不能超过1MB');&ndash;&gt;-->
<!--&lt;!&ndash;    newFileList.pop();&ndash;&gt;-->
<!--&lt;!&ndash;    fileList.value = newFileList;&ndash;&gt;-->
<!--&lt;!&ndash;    return;&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->

<!--&lt;!&ndash;  // 检查图片数量限制&ndash;&gt;-->
<!--&lt;!&ndash;  if (cover.value.length >= 6) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.warn('⚠️ 已达到图片数量上限 (6张)');&ndash;&gt;-->
<!--&lt;!&ndash;    ElMessage.warning('最多只能上传6张图片');&ndash;&gt;-->
<!--&lt;!&ndash;    newFileList.pop();&ndash;&gt;-->
<!--&lt;!&ndash;    fileList.value = newFileList;&ndash;&gt;-->
<!--&lt;!&ndash;    return;&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->

<!--&lt;!&ndash;  console.log('🚀 开始调用 getImage API...');&ndash;&gt;-->
<!--&lt;!&ndash;  try {&ndash;&gt;-->
<!--&lt;!&ndash;    const res = await getImage(rawFile);&ndash;&gt;-->
<!--&lt;!&ndash;    console.log('✅ getImage API 响应:', res);&ndash;&gt;-->
<!--&lt;!&ndash;    &ndash;&gt;-->
<!--&lt;!&ndash;    if (res && res.code === '200') {&ndash;&gt;-->
<!--&lt;!&ndash;      console.log("✅ 上传成功，图片URL:", res.data);&ndash;&gt;-->
<!--&lt;!&ndash;      cover.value.push(res.data);&ndash;&gt;-->
<!--&lt;!&ndash;      file.url = res.data;&ndash;&gt;-->
<!--&lt;!&ndash;      fileList.value = newFileList;&ndash;&gt;-->
<!--&lt;!&ndash;      console.log('📦 更新后的 cover 数组:', cover.value);&ndash;&gt;-->
<!--&lt;!&ndash;      ElMessage.success('图片上传成功');&ndash;&gt;-->
<!--&lt;!&ndash;    } else {&ndash;&gt;-->
<!--&lt;!&ndash;      console.error('❌ 上传失败，响应码:', res?.code);&ndash;&gt;-->
<!--&lt;!&ndash;      newFileList.pop();&ndash;&gt;-->
<!--&lt;!&ndash;      fileList.value = newFileList;&ndash;&gt;-->
<!--&lt;!&ndash;      ElMessage.error('图片上传失败');&ndash;&gt;-->
<!--&lt;!&ndash;    }&ndash;&gt;-->
<!--&lt;!&ndash;  } catch (error) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.error('💥 图片上传异常:', error);&ndash;&gt;-->
<!--&lt;!&ndash;    newFileList.pop();&ndash;&gt;-->
<!--&lt;!&ndash;    fileList.value = newFileList;&ndash;&gt;-->
<!--&lt;!&ndash;    ElMessage.error('图片上传异常');&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;// 删除图片&ndash;&gt;-->
<!--&lt;!&ndash;const handleRemove = (file: UploadFile) => {&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('🗑️ 删除图片');&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 文件名:', file.name);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 文件URL:', file.url);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 删除前 cover 数组:', cover.value);&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  const urlToRemove = file.url;&ndash;&gt;-->
<!--&lt;!&ndash;  fileList.value = fileList.value.filter(item => item.uid !== file.uid);&ndash;&gt;-->
<!--&lt;!&ndash;  if (urlToRemove) {&ndash;&gt;-->
<!--&lt;!&ndash;    cover.value = cover.value.filter(url => url !== urlToRemove);&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 删除后 cover 数组:', cover.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 删除后文件列表长度:', fileList.value.length);&ndash;&gt;-->
<!--&lt;!&ndash;};&ndash;&gt;-->

<!--&lt;!&ndash;// 预览图片&ndash;&gt;-->
<!--&lt;!&ndash;const handlePictureCardPreview = (file: UploadFile) => {&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('👁️ 预览图片:', file.url);&ndash;&gt;-->
<!--&lt;!&ndash;  dialogImageUrl.value = file.url || '';&ndash;&gt;-->
<!--&lt;!&ndash;  dialogVisible.value = true;&ndash;&gt;-->
<!--&lt;!&ndash;};&ndash;&gt;-->

<!--&lt;!&ndash;// 创建商品&ndash;&gt;-->
<!--&lt;!&ndash;async function handleCreateProduct() {&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('🚀 ========== 开始发布商品 ==========');&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  // 表单验证检查&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('📋 表单验证状态:');&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 标题是否填写:', !!title.value, '值:', title.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 简介是否填写:', !!description.value, '值:', description.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 价格是否有效:', price.value > 0, '值:', price.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 成色评分:', rate.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 图片数量:', cover.value.length);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 按钮是否禁用:', createDisabled.value);&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  if (createDisabled.value) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.error('❌ 表单验证未通过，无法提交');&ndash;&gt;-->
<!--&lt;!&ndash;    ElMessage.warning('请填写完整信息后再发布');&ndash;&gt;-->
<!--&lt;!&ndash;    return;&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  const token = sessionStorage.getItem('token');&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('🔑 Token 检查:', token ? '✅ 存在' : '❌ 不存在');&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  if (!token) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.error('❌ 未登录，跳转到登录页');&ndash;&gt;-->
<!--&lt;!&ndash;    ElMessage.error('请先登录!');&ndash;&gt;-->
<!--&lt;!&ndash;    router.push('/login');&ndash;&gt;-->
<!--&lt;!&ndash;    return;&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->

<!--&lt;!&ndash;  console.log('📝 表单数据:');&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 标题:', title.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 价格:', price.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 成色评分:', rate.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 简介:', description.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 详细说明:', detail.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 图片数量:', cover.value.length);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 图片URLs:', cover.value);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('  - 规格信息:', specifications.value);&ndash;&gt;-->

<!--&lt;!&ndash;  // 过滤掉空的规格信息&ndash;&gt;-->
<!--&lt;!&ndash;  const validSpecifications = specifications.value.filter(&ndash;&gt;-->
<!--&lt;!&ndash;    spec => spec.item.trim() !== '' && spec.value.trim() !== ''&ndash;&gt;-->
<!--&lt;!&ndash;  );&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('✅ 有效规格数量:', validSpecifications.length);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('📋 有效规格:', validSpecifications);&ndash;&gt;-->

<!--&lt;!&ndash;  // 检查必填项&ndash;&gt;-->
<!--&lt;!&ndash;  if (cover.value.length === 0) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.error('❌ 缺少商品图片');&ndash;&gt;-->
<!--&lt;!&ndash;    ElMessage.error('请至少上传一张商品图片');&ndash;&gt;-->
<!--&lt;!&ndash;    return;&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->

<!--&lt;!&ndash;  const payload = {&ndash;&gt;-->
<!--&lt;!&ndash;    title: title.value,&ndash;&gt;-->
<!--&lt;!&ndash;    price: price.value,&ndash;&gt;-->
<!--&lt;!&ndash;    rate: rate.value,&ndash;&gt;-->
<!--&lt;!&ndash;    description: description.value,&ndash;&gt;-->
<!--&lt;!&ndash;    cover: cover.value,&ndash;&gt;-->
<!--&lt;!&ndash;    detail: detail.value || description.value, // 如果没填详细说明，用简介代替&ndash;&gt;-->
<!--&lt;!&ndash;    specifications: validSpecifications.length > 0 ? validSpecifications : [], // 如果没有有效规格，传空数组&ndash;&gt;-->
<!--&lt;!&ndash;    columnIds: [], // 分类功能已禁用，传空数组&ndash;&gt;-->
<!--&lt;!&ndash;  };&ndash;&gt;-->

<!--&lt;!&ndash;  console.log('📦 发送到后端的完整 payload:', JSON.stringify(payload, null, 2));&ndash;&gt;-->

<!--&lt;!&ndash;  try {&ndash;&gt;-->
<!--&lt;!&ndash;    console.log('🌐 调用 createProduct API...');&ndash;&gt;-->
<!--&lt;!&ndash;    const res = await createProduct(payload);&ndash;&gt;-->
<!--&lt;!&ndash;    console.log('📨 API 响应:', res);&ndash;&gt;-->
<!--&lt;!&ndash;    &ndash;&gt;-->
<!--&lt;!&ndash;    if (res.data.code === '200') {&ndash;&gt;-->
<!--&lt;!&ndash;      console.log('✅ 商品发布成功！');&ndash;&gt;-->
<!--&lt;!&ndash;      ElMessage.success('商品发布成功！');&ndash;&gt;-->
<!--&lt;!&ndash;      // 跳转到商品列表页&ndash;&gt;-->
<!--&lt;!&ndash;      console.log('⏱️ 1.5秒后跳转到商品列表页...');&ndash;&gt;-->
<!--&lt;!&ndash;      setTimeout(() => {&ndash;&gt;-->
<!--&lt;!&ndash;        router.push('/home/all-products');&ndash;&gt;-->
<!--&lt;!&ndash;      }, 1500);&ndash;&gt;-->
<!--&lt;!&ndash;    } else {&ndash;&gt;-->
<!--&lt;!&ndash;      console.error('❌ 发布失败，错误信息:', res.data?.message || res.data);&ndash;&gt;-->
<!--&lt;!&ndash;      ElMessage.error(res.data?.message || '发布失败，请重试');&ndash;&gt;-->
<!--&lt;!&ndash;    }&ndash;&gt;-->
<!--&lt;!&ndash;  } catch (error: any) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.error("💥 发布商品异常:", error);&ndash;&gt;-->
<!--&lt;!&ndash;    &ndash;&gt;-->
<!--&lt;!&ndash;    // 安全地访问 error 属性&ndash;&gt;-->
<!--&lt;!&ndash;    if (error) {&ndash;&gt;-->
<!--&lt;!&ndash;      console.error("  - 错误类型:", error?.name || 'Unknown');&ndash;&gt;-->
<!--&lt;!&ndash;      console.error("  - 错误信息:", error?.message || 'No message');&ndash;&gt;-->
<!--&lt;!&ndash;      console.error("  - 响应状态:", error?.response?.status);&ndash;&gt;-->
<!--&lt;!&ndash;      console.error("  - 响应数据:", error?.response?.data);&ndash;&gt;-->
<!--&lt;!&ndash;    }&ndash;&gt;-->
<!--&lt;!&ndash;    &ndash;&gt;-->
<!--&lt;!&ndash;    // 根据不同的错误类型显示不同的提示&ndash;&gt;-->
<!--&lt;!&ndash;    if (error?.response) {&ndash;&gt;-->
<!--&lt;!&ndash;      // 服务器返回了错误响应&ndash;&gt;-->
<!--&lt;!&ndash;      const status = error.response.status;&ndash;&gt;-->
<!--&lt;!&ndash;      const errorMsg = error.response.data?.message || error.response.data?.error || '服务器错误';&ndash;&gt;-->
<!--&lt;!&ndash;      &ndash;&gt;-->
<!--&lt;!&ndash;      if (status === 500) {&ndash;&gt;-->
<!--&lt;!&ndash;        ElMessage.error(`服务器内部错误：${errorMsg}`);&ndash;&gt;-->
<!--&lt;!&ndash;      } else if (status === 400) {&ndash;&gt;-->
<!--&lt;!&ndash;        ElMessage.error(`请求参数错误：${errorMsg}`);&ndash;&gt;-->
<!--&lt;!&ndash;      } else if (status === 401) {&ndash;&gt;-->
<!--&lt;!&ndash;        ElMessage.error('未授权，请重新登录');&ndash;&gt;-->
<!--&lt;!&ndash;        router.push('/login');&ndash;&gt;-->
<!--&lt;!&ndash;      } else {&ndash;&gt;-->
<!--&lt;!&ndash;        ElMessage.error(`发布失败（${status}）：${errorMsg}`);&ndash;&gt;-->
<!--&lt;!&ndash;      }&ndash;&gt;-->
<!--&lt;!&ndash;    } else if (error?.request) {&ndash;&gt;-->
<!--&lt;!&ndash;      // 请求已发送但没有收到响应&ndash;&gt;-->
<!--&lt;!&ndash;      ElMessage.error('网络错误，请检查网络连接');&ndash;&gt;-->
<!--&lt;!&ndash;    } else {&ndash;&gt;-->
<!--&lt;!&ndash;      // 其他错误&ndash;&gt;-->
<!--&lt;!&ndash;      ElMessage.error(`发布失败：${error?.message || '未知错误'}`);&ndash;&gt;-->
<!--&lt;!&ndash;    }&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  console.log('========== 发布商品流程结束 ==========');&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;// 重置表单&ndash;&gt;-->
<!--&lt;!&ndash;function resetForm() {&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('🔄 重置表单');&ndash;&gt;-->
<!--&lt;!&ndash;  title.value = '';&ndash;&gt;-->
<!--&lt;!&ndash;  description.value = '';&ndash;&gt;-->
<!--&lt;!&ndash;  detail.value = '';&ndash;&gt;-->
<!--&lt;!&ndash;  price.value = 0;&ndash;&gt;-->
<!--&lt;!&ndash;  rate.value = 5;&ndash;&gt;-->
<!--&lt;!&ndash;  cover.value = [];&ndash;&gt;-->
<!--&lt;!&ndash;  fileList.value = [];&ndash;&gt;-->
<!--&lt;!&ndash;  specifications.value = [&ndash;&gt;-->
<!--&lt;!&ndash;    { item: '品牌', value: '' },&ndash;&gt;-->
<!--&lt;!&ndash;    { item: '购买时间', value: '' },&ndash;&gt;-->
<!--&lt;!&ndash;    { item: '保修情况', value: '' }&ndash;&gt;-->
<!--&lt;!&ndash;  ];&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('✅ 表单已重置');&ndash;&gt;-->
<!--&lt;!&ndash;  // selectedColumnIds.value = []; // 分类功能已禁用&ndash;&gt;-->
<!--&lt;!&ndash;  ElMessage.info('表单已重置');&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;// 组件挂载时获取所有栏目 - 已禁用分类功能&ndash;&gt;-->
<!--&lt;!&ndash;onMounted(async () => {&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('🎬 ========== CreateProduct 页面加载 ==========');&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('📍 当前路由:', router.currentRoute.value.path);&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('👤 用户名:', sessionStorage.getItem('username'));&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('🔑 Token:', sessionStorage.getItem('token') ? '✅ 存在' : '❌ 不存在');&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('📦 分类功能状态: 已禁用');&ndash;&gt;-->
<!--&lt;!&ndash;  console.log('========================================');&ndash;&gt;-->
<!--&lt;!&ndash;  &ndash;&gt;-->
<!--&lt;!&ndash;  /* 原分类获取代码&ndash;&gt;-->
<!--&lt;!&ndash;  try {&ndash;&gt;-->
<!--&lt;!&ndash;    const res = await getAllColumns();&ndash;&gt;-->
<!--&lt;!&ndash;    if (res.data.code === '200') {&ndash;&gt;-->
<!--&lt;!&ndash;      allColumns.value = res.data.data;&ndash;&gt;-->
<!--&lt;!&ndash;      console.log('成功获取分类列表:', allColumns.value.length, '个');&ndash;&gt;-->
<!--&lt;!&ndash;    } else {&ndash;&gt;-->
<!--&lt;!&ndash;      console.warn("获取分类列表失败，但不影响发布商品");&ndash;&gt;-->
<!--&lt;!&ndash;      ElMessage.warning("分类功能暂不可用，可以先不选择分类");&ndash;&gt;-->
<!--&lt;!&ndash;    }&ndash;&gt;-->
<!--&lt;!&ndash;  } catch (error) {&ndash;&gt;-->
<!--&lt;!&ndash;    console.warn("获取分类失败:", error);&ndash;&gt;-->
<!--&lt;!&ndash;  }&ndash;&gt;-->
<!--&lt;!&ndash;  */&ndash;&gt;-->
<!--&lt;!&ndash;});&ndash;&gt;-->
<!--&lt;!&ndash;</script>&ndash;&gt;-->

<!--&lt;!&ndash;<style scoped>&ndash;&gt;-->
<!--&lt;!&ndash;.create_product {&ndash;&gt;-->
<!--&lt;!&ndash;  background: #f0f2f5; /* 改成和 AllProduct 一样的灰白色背景 */&ndash;&gt;-->
<!--&lt;!&ndash;  min-height: 100vh;&ndash;&gt;-->
<!--&lt;!&ndash;  padding: 90px 20px 60px;&ndash;&gt;-->
<!--&lt;!&ndash;  margin-top: -80px;&ndash;&gt;-->
<!--&lt;!&ndash;  padding-top: 90px;&ndash;&gt;-->
<!--&lt;!&ndash;  box-sizing: border-box;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;.bgimage {&ndash;&gt;-->
<!--&lt;!&ndash;  /* 保留这个类以防其他地方引用 */&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;.create-product-title {&ndash;&gt;-->
<!--&lt;!&ndash;  text-align: center;&ndash;&gt;-->
<!--&lt;!&ndash;  margin-top: 0;&ndash;&gt;-->
<!--&lt;!&ndash;  margin-bottom: 30px;&ndash;&gt;-->
<!--&lt;!&ndash;  color: #333; /* 改成深色文字 */&ndash;&gt;-->
<!--&lt;!&ndash;  font-size: 32px;&ndash;&gt;-->
<!--&lt;!&ndash;  font-weight: bold;&ndash;&gt;-->
<!--&lt;!&ndash;  text-shadow: none; /* 移除阴影 */&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;.product-form {&ndash;&gt;-->
<!--&lt;!&ndash;  max-width: 700px;&ndash;&gt;-->
<!--&lt;!&ndash;  margin: auto;&ndash;&gt;-->
<!--&lt;!&ndash;  background: #fff; /* 纯白色背景 */&ndash;&gt;-->
<!--&lt;!&ndash;  padding: 40px;&ndash;&gt;-->
<!--&lt;!&ndash;  border-radius: 12px;&ndash;&gt;-->
<!--&lt;!&ndash;  box-shadow: 0 4px 20px rgba(0,0,0,0.05); /* 更柔和的阴影 */&ndash;&gt;-->
<!--&lt;!&ndash;  border: 1px solid #fff;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;.dialog-image {&ndash;&gt;-->
<!--&lt;!&ndash;  max-width: 100%;&ndash;&gt;-->
<!--&lt;!&ndash;  height: auto;&ndash;&gt;-->
<!--&lt;!&ndash;  display: block;&ndash;&gt;-->
<!--&lt;!&ndash;  margin: 0 auto;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;.specifications-container {&ndash;&gt;-->
<!--&lt;!&ndash;  width: 100%;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;.specification-item {&ndash;&gt;-->
<!--&lt;!&ndash;  display: flex;&ndash;&gt;-->
<!--&lt;!&ndash;  align-items: center;&ndash;&gt;-->
<!--&lt;!&ndash;  margin-bottom: 12px;&ndash;&gt;-->
<!--&lt;!&ndash;  gap: 10px;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;:deep(.el-form-item__label) {&ndash;&gt;-->
<!--&lt;!&ndash;  color: #333;&ndash;&gt;-->
<!--&lt;!&ndash;  font-weight: 600;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;:deep(.el-rate__text) {&ndash;&gt;-->
<!--&lt;!&ndash;  color: #606266;&ndash;&gt;-->
<!--&lt;!&ndash;  font-size: 14px;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;:deep(.el-upload&#45;&#45;picture-card) {&ndash;&gt;-->
<!--&lt;!&ndash;  width: 120px;&ndash;&gt;-->
<!--&lt;!&ndash;  height: 120px;&ndash;&gt;-->
<!--&lt;!&ndash;  line-height: 120px;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;:deep(.el-upload-list&#45;&#45;picture-card .el-upload-list__item) {&ndash;&gt;-->
<!--&lt;!&ndash;  width: 120px;&ndash;&gt;-->
<!--&lt;!&ndash;  height: 120px;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;:deep(.el-alert__content) {&ndash;&gt;-->
<!--&lt;!&ndash;  padding: 0;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->

<!--&lt;!&ndash;:deep(.el-alert__content p) {&ndash;&gt;-->
<!--&lt;!&ndash;  margin: 5px 0;&ndash;&gt;-->
<!--&lt;!&ndash;  font-size: 13px;&ndash;&gt;-->
<!--&lt;!&ndash;}&ndash;&gt;-->
<!--&lt;!&ndash;</style>&ndash;&gt;-->
<!--<template>-->
<!--  <div class="create_product bgimage">-->
<!--    <h1 class="create-product-title">发布二手商品</h1>-->
<!--    <el-form ref="formRef" :model="formData" label-width="120px" class="product-form">-->

<!--      &lt;!&ndash; 1. 商品名称 (title) &ndash;&gt;-->
<!--      <el-form-item label="商品名称" prop="title">-->
<!--        <el-input-->
<!--            v-model="title"-->
<!--            placeholder="请输入商品名称（如：iPhone 13 Pro）"-->
<!--            style="width: 400px;"-->
<!--            maxlength="50"-->
<!--            show-word-limit-->
<!--        ></el-input>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 2. 出售价格 (price) &ndash;&gt;-->
<!--      <el-form-item label="出售价格" prop="price">-->
<!--        <el-input-number-->
<!--            v-model="price"-->
<!--            :min="0"-->
<!--            :max="999999"-->
<!--            :precision="2"-->
<!--            :step="10"-->
<!--            placeholder="请输入出售价格"-->
<!--            style="width: 400px;"-->
<!--        />-->
<!--        <span style="margin-left: 10px; color: white;">元</span>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 3. 联系方式 (contact) &ndash;&gt;-->
<!--      <el-form-item label="联系方式" prop="contact">-->
<!--        <el-input-->
<!--            v-model="contact"-->
<!--            placeholder="请输入您的联系方式（电话或微信）"-->
<!--            style="width: 400px;"-->
<!--        ></el-input>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 4. 商品简介 (description) &ndash;&gt;-->
<!--      <el-form-item label="商品简介" prop="description">-->
<!--        <el-input-->
<!--            v-model="description"-->
<!--            type="textarea"-->
<!--            :rows="3"-->
<!--            placeholder="简要描述商品特点"-->
<!--            style="width: 400px;"-->
<!--            maxlength="50"-->
<!--            show-word-limit-->
<!--        ></el-input>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 5. 详细说明 (detail) &ndash;&gt;-->
<!--      <el-form-item label="详细说明" prop="detail">-->
<!--        <el-input-->
<!--            v-model="detail"-->
<!--            type="textarea"-->
<!--            :rows="5"-->
<!--            placeholder="详细描述商品状况、交易方式等"-->
<!--            style="width: 400px;"-->
<!--            maxlength="500"-->
<!--            show-word-limit-->
<!--        ></el-input>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 6. 商品封面 (cover) &ndash;&gt;-->
<!--      <el-form-item label="商品封面" prop="cover">-->
<!--        <el-upload-->
<!--            action="#"-->
<!--            list-type="picture-card"-->
<!--            :auto-upload="false"-->
<!--            :http-request="customUpload"-->
<!--            :file-list="fileList"-->
<!--            :on-change="handleChange"-->
<!--            :on-remove="handleRemove"-->
<!--            :on-preview="handlePictureCardPreview"-->
<!--            :limit="1"-->
<!--            :on-exceed="handleExceed"-->
<!--        >-->
<!--          <el-icon><Plus /></el-icon>-->
<!--        </el-upload>-->
<!--        <div style="margin-top: 8px; font-size: 12px; color: #ddd;">-->
<!--          仅支持上传一张封面图片-->
<!--        </div>-->
<!--      </el-form-item>-->

<!--      <el-form-item>-->
<!--        <el-button-->
<!--            @click.prevent="handleCreateProduct"-->
<!--            :disabled="createDisabled"-->
<!--            type="primary"-->
<!--            plain-->
<!--            size="large"-->
<!--            style="width: 200px;"-->
<!--        >-->
<!--          发布商品-->
<!--        </el-button>-->
<!--        <el-button @click="resetForm" size="large" style="margin-left: 20px;">重置</el-button>-->
<!--      </el-form-item>-->
<!--    </el-form>-->

<!--    &lt;!&ndash; 图片预览 &ndash;&gt;-->
<!--    <el-dialog v-model="dialogVisible" width="60%">-->
<!--      <img class="dialog-image" :src="dialogImageUrl" alt="预览图片" />-->
<!--    </el-dialog>-->
<!--  </div>-->
<!--</template>-->

<!--<script lang="ts" setup>-->
<!--import { ref, computed, onMounted, reactive } from 'vue';-->
<!--import { ElMessage, genFileId } from 'element-plus';-->
<!--import type { UploadFile, UploadInstance, UploadProps, UploadRawFile } from 'element-plus';-->
<!--import { createProduct } from "../../api/product";-->
<!--import { Plus } from '@element-plus/icons-vue';-->
<!--import { getImage } from '../../api/tools';-->
<!--import { useRouter } from 'vue-router';-->

<!--const router = useRouter();-->

<!--// 状态变量 - 严格对应文档字段-->
<!--const title = ref('');-->
<!--const price = ref<number>(0);-->
<!--const description = ref('');-->
<!--const detail = ref('');-->
<!--const contact = ref('');-->
<!--const cover = ref<string>(''); // String 类型，单张图片URL-->

<!--const MAX_SIZE = 1024 * 1024; // 1MB-->

<!--// el-upload 相关-->
<!--const uploadRef = ref<UploadInstance>();-->
<!--const fileList = ref<UploadFile[]>([]);-->
<!--const dialogImageUrl = ref('');-->
<!--const dialogVisible = ref(false);-->

<!--// 表单数据绑定-->
<!--const formData = reactive({-->
<!--  title,-->
<!--  price,-->
<!--  description,-->
<!--  detail,-->
<!--  contact,-->
<!--  cover-->
<!--});-->

<!--// 计算属性：检查必填项 (文档中标注"是"的项)-->
<!--// 注意：文档中 description, cover, detail, contact 标记为"否"，但为了体验通常要求封面-->
<!--const createDisabled = computed(() => {-->
<!--  return !title.value ||-->
<!--      price.value === null ||-->
<!--      price.value < 0 ||-->
<!--      !cover.value; // 虽然文档说非必填，但建议前端校验要有图-->
<!--});-->

<!--// 阻止默认上传-->
<!--function customUpload(options: any) {-->
<!--  return Promise.resolve();-->
<!--}-->

<!--// 超出限制时替换上一张-->
<!--const handleExceed: UploadProps['onExceed'] = (files) => {-->
<!--  uploadRef.value!.clearFiles();-->
<!--  const file = files[0] as UploadRawFile;-->
<!--  file.uid = genFileId();-->
<!--  uploadRef.value!.handleStart(file);-->
<!--};-->

<!--// 图片上传：成功后赋值给字符串 cover-->
<!--async function handleChange(file: UploadFile, newFileList: UploadFile[]) {-->
<!--  const rawFile = file.raw;-->
<!--  if (!rawFile) return;-->

<!--  if (rawFile.size > MAX_SIZE) {-->
<!--    ElMessage.error('图片大小不能超过1MB');-->
<!--    newFileList.pop();-->
<!--    fileList.value = newFileList;-->
<!--    return;-->
<!--  }-->

<!--  try {-->
<!--    const res = await getImage(rawFile);-->
<!--    if (res && res.code === '200') {-->
<!--      console.log("上传成功:", res.data);-->
<!--      cover.value = res.data; // 赋值给 String-->
<!--      file.url = res.data;-->
<!--      fileList.value = [file];-->
<!--      ElMessage.success('封面上传成功');-->
<!--    } else {-->
<!--      fileList.value = [];-->
<!--      cover.value = '';-->
<!--      ElMessage.error('上传失败');-->
<!--    }-->
<!--  } catch (error) {-->
<!--    fileList.value = [];-->
<!--    cover.value = '';-->
<!--    ElMessage.error('上传异常');-->
<!--  }-->
<!--}-->

<!--// 删除图片-->
<!--const handleRemove = (file: UploadFile) => {-->
<!--  cover.value = '';-->
<!--  fileList.value = [];-->
<!--};-->

<!--// 预览图片-->
<!--const handlePictureCardPreview = (file: UploadFile) => {-->
<!--  dialogImageUrl.value = file.url || '';-->
<!--  dialogVisible.value = true;-->
<!--};-->

<!--// 提交发布-->
<!--async function handleCreateProduct() {-->
<!--  console.log('🚀 开始发布商品...');-->

<!--  // 1. 获取 userId (文档要求必填)-->
<!--  let userId = sessionStorage.getItem('userId');-->
<!--  if (!userId) {-->
<!--    const userStr = sessionStorage.getItem('user');-->
<!--    if (userStr) {-->
<!--      try {-->
<!--        const user = JSON.parse(userStr);-->
<!--        userId = user.id;-->
<!--      } catch (e) {}-->
<!--    }-->
<!--  }-->

<!--  if (!userId) {-->
<!--    if (sessionStorage.getItem('token')) {-->
<!--      console.warn('⚠️ 未找到 userId');-->
<!--      ElMessage.error('用户信息失效，请重新登录');-->
<!--      router.push('/login');-->
<!--      return;-->
<!--    } else {-->
<!--      ElMessage.error('请先登录!');-->
<!--      router.push('/login');-->
<!--      return;-->
<!--    }-->
<!--  }-->

<!--  // 2. 构造 Payload (严格对应文档，不包含 rate, specifications)-->
<!--  const payload = {-->
<!--    userId: parseInt(userId),-->
<!--    title: title.value,-->
<!--    price: price.value,-->
<!--    description: description.value || '',-->
<!--    cover: cover.value, // String 类型-->
<!--    detail: detail.value || '',-->
<!--    contact: contact.value || ''-->
<!--  };-->

<!--  console.log('📦 提交 Payload:', JSON.stringify(payload, null, 2));-->

<!--  try {-->
<!--    const res = await createProduct(payload);-->

<!--    if (res.data.code === '200') {-->
<!--      ElMessage.success('商品发布成功！');-->
<!--      setTimeout(() => {-->
<!--        router.push('/home/all-products');-->
<!--      }, 1500);-->
<!--    } else {-->
<!--      ElMessage.error(res.data.msg || '发布失败');-->
<!--    }-->
<!--  } catch (error: any) {-->
<!--    console.error("💥 发布异常:", error);-->
<!--    ElMessage.error('发布失败，请检查网络或重试');-->
<!--  }-->
<!--}-->

<!--// 重置表单-->
<!--function resetForm() {-->
<!--  title.value = '';-->
<!--  price.value = 0;-->
<!--  contact.value = '';-->
<!--  description.value = '';-->
<!--  detail.value = '';-->
<!--  cover.value = '';-->
<!--  fileList.value = [];-->
<!--  ElMessage.info('表单已重置');-->
<!--}-->

<!--onMounted(() => {-->
<!--  if (!sessionStorage.getItem('token')) {-->
<!--    ElMessage.warning('请先登录');-->
<!--    router.push('/login');-->
<!--  }-->
<!--});-->
<!--</script>-->

<!--<style scoped>-->
<!--.bgimage {-->
<!--  background: #2b3a42; /* 深色背景 */-->
<!--  background-size: cover;-->
<!--  min-height: 100vh;-->
<!--  padding: 90px 20px 60px;-->
<!--  box-sizing: border-box;-->
<!--}-->

<!--.create-product-title {-->
<!--  text-align: center;-->
<!--  margin-bottom: 30px;-->
<!--  color: white;-->
<!--  font-size: 32px;-->
<!--  font-weight: bold;-->
<!--}-->

<!--.product-form {-->
<!--  max-width: 700px;-->
<!--  margin: auto;-->
<!--  background: rgba(255, 255, 255, 0.1);-->
<!--  backdrop-filter: blur(10px);-->
<!--  padding: 40px;-->
<!--  border-radius: 12px;-->
<!--  box-shadow: 0 4px 20px rgba(0,0,0,0.2);-->
<!--}-->

<!--.dialog-image {-->
<!--  max-width: 100%;-->
<!--}-->

<!--:deep(.el-form-item__label) {-->
<!--  color: white !important;-->
<!--  font-weight: 600;-->
<!--}-->

<!--:deep(.el-input__wrapper),-->
<!--:deep(.el-textarea__inner) {-->
<!--  background-color: rgba(255, 255, 255, 0.9);-->
<!--}-->

<!--:deep(.el-upload&#45;&#45;picture-card) {-->
<!--  background-color: rgba(255, 255, 255, 0.2);-->
<!--  border: 1px dashed rgba(255, 255, 255, 0.5);-->
<!--  color: white;-->
<!--}-->

<!--:deep(.el-upload&#45;&#45;picture-card:hover) {-->
<!--  border-color: #409EFF;-->
<!--  color: #409EFF;-->
<!--}-->
<!--</style>-->
<!--<template>-->
<!--  <div class="create_product bgimage">-->
<!--    <h1 class="create-product-title">发布二手商品</h1>-->
<!--    <el-form ref="formRef" :model="formData" label-width="120px" class="product-form">-->

<!--      &lt;!&ndash; 1. 商品名称 (title) &ndash;&gt;-->
<!--      <el-form-item label="商品名称" prop="title">-->
<!--        <el-input-->
<!--            v-model="title"-->
<!--            placeholder="请输入商品名称（如：iPhone 13 Pro）"-->
<!--            style="width: 400px;"-->
<!--            maxlength="50"-->
<!--            show-word-limit-->
<!--        ></el-input>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 2. 出售价格 (price) &ndash;&gt;-->
<!--      <el-form-item label="出售价格" prop="price">-->
<!--        <el-input-number-->
<!--            v-model="price"-->
<!--            :min="0"-->
<!--            :max="999999"-->
<!--            :precision="2"-->
<!--            :step="10"-->
<!--            placeholder="请输入出售价格"-->
<!--            style="width: 400px;"-->
<!--        />-->
<!--        <span style="margin-left: 10px; color: white;">元</span>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 3. 联系方式 (contact) &ndash;&gt;-->
<!--      <el-form-item label="联系方式" prop="contact">-->
<!--        <el-input-->
<!--            v-model="contact"-->
<!--            placeholder="请输入您的联系方式（电话或微信）"-->
<!--            style="width: 400px;"-->
<!--        ></el-input>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 4. 商品简介 (description) &ndash;&gt;-->
<!--      <el-form-item label="商品简介" prop="description">-->
<!--        <el-input-->
<!--            v-model="description"-->
<!--            type="textarea"-->
<!--            :rows="3"-->
<!--            placeholder="简要描述商品特点"-->
<!--            style="width: 400px;"-->
<!--            maxlength="50"-->
<!--            show-word-limit-->
<!--        ></el-input>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 5. 详细说明 (detail) &ndash;&gt;-->
<!--      <el-form-item label="详细说明" prop="detail">-->
<!--        <el-input-->
<!--            v-model="detail"-->
<!--            type="textarea"-->
<!--            :rows="5"-->
<!--            placeholder="详细描述商品状况、交易方式等"-->
<!--            style="width: 400px;"-->
<!--            maxlength="500"-->
<!--            show-word-limit-->
<!--        ></el-input>-->
<!--      </el-form-item>-->

<!--      &lt;!&ndash; 6. 商品封面 (cover) &ndash;&gt;-->
<!--      <el-form-item label="商品封面" prop="cover">-->
<!--        <el-upload-->
<!--            action="#"-->
<!--            list-type="picture-card"-->
<!--            :auto-upload="false"-->
<!--            :http-request="customUpload"-->
<!--            :file-list="fileList"-->
<!--            :on-change="handleChange"-->
<!--            :on-remove="handleRemove"-->
<!--            :on-preview="handlePictureCardPreview"-->
<!--            :limit="1"-->
<!--            :on-exceed="handleExceed"-->
<!--        >-->
<!--          <el-icon><Plus /></el-icon>-->
<!--        </el-upload>-->
<!--        <div style="margin-top: 8px; font-size: 12px; color: #ddd;">-->
<!--          仅支持上传一张封面图片-->
<!--        </div>-->
<!--      </el-form-item>-->

<!--      <el-form-item>-->
<!--        <el-button-->
<!--            @click.prevent="handleCreateProduct"-->
<!--            :disabled="createDisabled"-->
<!--            type="primary"-->
<!--            plain-->
<!--            size="large"-->
<!--            style="width: 200px;"-->
<!--        >-->
<!--          发布商品-->
<!--        </el-button>-->
<!--        <el-button @click="resetForm" size="large" style="margin-left: 20px;">重置</el-button>-->
<!--      </el-form-item>-->
<!--    </el-form>-->

<!--    &lt;!&ndash; 图片预览 &ndash;&gt;-->
<!--    <el-dialog v-model="dialogVisible" width="60%">-->
<!--      <img class="dialog-image" :src="dialogImageUrl" alt="预览图片" />-->
<!--    </el-dialog>-->
<!--  </div>-->
<!--</template>-->

<!--<script lang="ts" setup>-->
<!--import { ref, computed, onMounted, reactive } from 'vue';-->
<!--import { ElMessage, genFileId } from 'element-plus';-->
<!--import type { UploadFile, UploadInstance, UploadProps, UploadRawFile } from 'element-plus';-->
<!--import { createProduct } from "../../api/product";-->
<!--import { Plus } from '@element-plus/icons-vue';-->
<!--import { getImage } from '../../api/tools';-->
<!--import { useRouter } from 'vue-router';-->

<!--const router = useRouter();-->

<!--// 1. 状态变量 (已删除 rate 和 specifications)-->
<!--const title = ref('');-->
<!--const price = ref<number>(0);-->
<!--const description = ref('');-->
<!--const detail = ref('');-->
<!--const contact = ref('');-->
<!--const cover = ref<string>(''); // 前端逻辑维持单张图片字符串-->

<!--const MAX_SIZE = 1024 * 1024; // 1MB-->

<!--// el-upload 相关-->
<!--const uploadRef = ref<UploadInstance>();-->
<!--const fileList = ref<UploadFile[]>([]);-->
<!--const dialogImageUrl = ref('');-->
<!--const dialogVisible = ref(false);-->

<!--// 表单数据绑定-->
<!--const formData = reactive({-->
<!--  title,-->
<!--  price,-->
<!--  description,-->
<!--  detail,-->
<!--  contact,-->
<!--  cover-->
<!--});-->

<!--// 计算属性：检查必填项-->
<!--const createDisabled = computed(() => {-->
<!--  return !title.value ||-->
<!--      price.value === null ||-->
<!--      price.value < 0 ||-->
<!--      !cover.value; // 确保有封面-->
<!--});-->

<!--// 阻止默认上传-->
<!--function customUpload(options: any) {-->
<!--  return Promise.resolve();-->
<!--}-->

<!--// 超出限制时替换上一张 (保证只有一张图)-->
<!--const handleExceed: UploadProps['onExceed'] = (files) => {-->
<!--  uploadRef.value!.clearFiles();-->
<!--  const file = files[0] as UploadRawFile;-->
<!--  file.uid = genFileId();-->
<!--  uploadRef.value!.handleStart(file);-->
<!--};-->

<!--// 图片上传：成功后赋值给字符串 cover-->
<!--async function handleChange(file: UploadFile, newFileList: UploadFile[]) {-->
<!--  const rawFile = file.raw;-->
<!--  if (!rawFile) return;-->

<!--  if (rawFile.size > MAX_SIZE) {-->
<!--    ElMessage.error('图片大小不能超过1MB');-->
<!--    newFileList.pop();-->
<!--    fileList.value = newFileList;-->
<!--    return;-->
<!--  }-->

<!--  try {-->
<!--    const res = await getImage(rawFile);-->
<!--    if (res && res.code === '200') {-->
<!--      console.log("上传成功:", res.data);-->
<!--      cover.value = res.data; // 存储单张图片URL-->
<!--      file.url = res.data;-->
<!--      fileList.value = [file]; // 列表只保留一张-->
<!--      ElMessage.success('封面上传成功');-->
<!--    } else {-->
<!--      fileList.value = [];-->
<!--      cover.value = '';-->
<!--      ElMessage.error('上传失败');-->
<!--    }-->
<!--  } catch (error) {-->
<!--    fileList.value = [];-->
<!--    cover.value = '';-->
<!--    ElMessage.error('上传异常');-->
<!--  }-->
<!--}-->

<!--// 删除图片-->
<!--const handleRemove = (file: UploadFile) => {-->
<!--  cover.value = '';-->
<!--  fileList.value = [];-->
<!--};-->

<!--// 预览图片-->
<!--const handlePictureCardPreview = (file: UploadFile) => {-->
<!--  dialogImageUrl.value = file.url || '';-->
<!--  dialogVisible.value = true;-->
<!--};-->

<!--// 提交发布-->
<!--async function handleCreateProduct() {-->
<!--  console.log('🚀 开始发布商品...');-->

<!--  // 1. 获取 userId-->
<!--  let userId = sessionStorage.getItem('userId');-->
<!--  if (!userId) {-->
<!--    const userStr = sessionStorage.getItem('user');-->
<!--    if (userStr) {-->
<!--      try {-->
<!--        const user = JSON.parse(userStr);-->
<!--        userId = user.id;-->
<!--      } catch (e) {}-->
<!--    }-->
<!--  }-->

<!--  if (!userId) {-->
<!--    if (sessionStorage.getItem('token')) {-->
<!--      console.warn('⚠️ 未找到 userId');-->
<!--      ElMessage.error('用户信息失效，请重新登录');-->
<!--      router.push('/login');-->
<!--      return;-->
<!--    } else {-->
<!--      ElMessage.error('请先登录!');-->
<!--      router.push('/login');-->
<!--      return;-->
<!--    }-->
<!--  }-->

<!--  // 2. 构造 Payload (已清理掉文档没有的字段)-->
<!--  const payload = {-->
<!--    userId: parseInt(userId),-->
<!--    title: title.value,-->
<!--    price: price.value,-->
<!--    description: description.value || '',-->

<!--    // 【关键修改】后端报错 "Cannot construct ArrayList from String"，-->
<!--    // 证明后端虽然文档写 String，但代码里定义的是 List。-->
<!--    // 所以这里必须把单张图片 URL 包装成数组发送！-->
<!--    cover: [cover.value],-->

<!--    detail: detail.value || '',-->
<!--    contact: contact.value || ''-->
<!--  };-->

<!--  console.log('📦 提交 Payload:', JSON.stringify(payload, null, 2));-->

<!--  try {-->
<!--    const res = await createProduct(payload);-->

<!--    if (res.data.code === '200') {-->
<!--      ElMessage.success('商品发布成功！');-->
<!--      setTimeout(() => {-->
<!--        router.push('/home/all-products');-->
<!--      }, 1500);-->
<!--    } else {-->
<!--      ElMessage.error(res.data.msg || '发布失败');-->
<!--    }-->
<!--  } catch (error: any) {-->
<!--    console.error("💥 发布异常:", error);-->
<!--    ElMessage.error('发布失败，请检查网络或重试');-->
<!--  }-->
<!--}-->

<!--// 重置表单-->
<!--function resetForm() {-->
<!--  title.value = '';-->
<!--  price.value = 0;-->
<!--  contact.value = '';-->
<!--  description.value = '';-->
<!--  detail.value = '';-->
<!--  cover.value = '';-->
<!--  fileList.value = [];-->
<!--  ElMessage.info('表单已重置');-->
<!--}-->

<!--onMounted(() => {-->
<!--  if (!sessionStorage.getItem('token')) {-->
<!--    ElMessage.warning('请先登录');-->
<!--    router.push('/login');-->
<!--  }-->
<!--});-->
<!--</script>-->

<!--<style scoped>-->
<!--.bgimage {-->
<!--  background: #2b3a42; /* 深色背景 */-->
<!--  background-size: cover;-->
<!--  min-height: 100vh;-->
<!--  padding: 90px 20px 60px;-->
<!--  box-sizing: border-box;-->
<!--}-->

<!--.create-product-title {-->
<!--  text-align: center;-->
<!--  margin-bottom: 30px;-->
<!--  color: white;-->
<!--  font-size: 32px;-->
<!--  font-weight: bold;-->
<!--}-->

<!--.product-form {-->
<!--  max-width: 700px;-->
<!--  margin: auto;-->
<!--  background: rgba(255, 255, 255, 0.1);-->
<!--  backdrop-filter: blur(10px);-->
<!--  padding: 40px;-->
<!--  border-radius: 12px;-->
<!--  box-shadow: 0 4px 20px rgba(0,0,0,0.2);-->
<!--}-->

<!--.dialog-image {-->
<!--  max-width: 100%;-->
<!--}-->

<!--:deep(.el-form-item__label) {-->
<!--  color: white !important;-->
<!--  font-weight: 600;-->
<!--}-->

<!--:deep(.el-input__wrapper),-->
<!--:deep(.el-textarea__inner) {-->
<!--  background-color: rgba(255, 255, 255, 0.9);-->
<!--}-->

<!--:deep(.el-upload&#45;&#45;picture-card) {-->
<!--  background-color: rgba(255, 255, 255, 0.2);-->
<!--  border: 1px dashed rgba(255, 255, 255, 0.5);-->
<!--  color: white;-->
<!--}-->

<!--:deep(.el-upload&#45;&#45;picture-card:hover) {-->
<!--  border-color: #409EFF;-->
<!--  color: #409EFF;-->
<!--}-->
<!--</style>-->
<template>
  <div class="page-container">
    <div class="form-card">
      <div class="form-header">
        <h2 class="form-title">发布闲置</h2>
        <p class="form-subtitle">填写商品详情，让闲置好物流通起来</p>
      </div>

      <el-form ref="formRef" :model="formData" label-position="top" class="product-form" :rules="rules">

        <!-- 图片上传区 (置顶，因为图片最吸睛) -->
        <el-form-item label="商品图片" prop="cover" class="cover-item">
          <el-upload
              class="avatar-uploader"
              action="#"
              list-type="picture-card"
              :auto-upload="false"
              :show-file-list="false"
              :on-change="handleChange"
          >
            <img v-if="cover" :src="cover" class="avatar" />
            <div v-else class="upload-placeholder">
              <el-icon class="upload-icon"><Plus /></el-icon>
              <div class="upload-text">上传封面</div>
            </div>
          </el-upload>
          <div class="upload-tip">建议尺寸 800x800，支持 jpg/png，大小不超过 2MB</div>
        </el-form-item>

        <!-- 基础信息 -->
        <div class="form-section">
          <el-row :gutter="20">
            <el-col :span="16">
              <el-form-item label="商品名称" prop="title">
                <el-input
                    v-model="title"
                    placeholder="品牌型号，如：iPhone 13 Pro Max 256G"
                    maxlength="50"
                    show-word-limit
                    size="large"
                ></el-input>
              </el-form-item>
            </el-col>
            <el-col :span="8">
              <el-form-item label="出售价格" prop="price">
                <el-input-number
                    v-model="price"
                    :min="0"
                    :max="999999"
                    :precision="2"
                    :step="10"
                    placeholder="0.00"
                    style="width: 100%;"
                    size="large"
                    :controls="false"
                >
                  <template #prefix>￥</template>
                </el-input-number>
              </el-form-item>
            </el-col>
          </el-row>

          <el-form-item label="联系方式" prop="contact">
            <el-input
                v-model="contact"
                placeholder="手机号 / 微信号 / 站内信"
                size="large"
            >
              <template #prefix>
                <el-icon><Iphone /></el-icon>
              </template>
            </el-input>
          </el-form-item>
        </div>

        <el-divider border-style="dashed" />

        <!-- 详细描述 -->
        <div class="form-section">
          <el-form-item label="商品简介" prop="description">
            <el-input
                v-model="description"
                type="textarea"
                :rows="2"
                placeholder="一句话描述卖点，吸引眼球"
                maxlength="50"
                show-word-limit
            ></el-input>
          </el-form-item>

          <el-form-item label="详细说明" prop="detail">
            <el-input
                v-model="detail"
                type="textarea"
                :rows="6"
                placeholder="描述新旧程度、入手渠道、转手原因、交易方式等细节..."
                maxlength="500"
                show-word-limit
            ></el-input>
          </el-form-item>
        </div>

        <!-- 按钮区 -->
        <div class="form-footer">
          <el-button @click="resetForm" size="large">重置</el-button>
          <el-button
              type="primary"
              size="large"
              :loading="loading"
              @click.prevent="handleCreateProduct"
              style="width: 180px; font-weight: 600;"
          >
            立即发布
          </el-button>
        </div>

      </el-form>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, reactive, onMounted } from 'vue';
import { ElMessage } from 'element-plus';
import type { UploadFile } from 'element-plus';
import { createProduct } from "../../api/product";
import { Plus, Iphone } from '@element-plus/icons-vue';
import { getImage } from '../../api/tools';
import { useRouter } from 'vue-router';

const router = useRouter();
const loading = ref(false);

// 1. 状态变量
const title = ref('');
const price = ref<number | undefined>(undefined);
const description = ref('');
const detail = ref('');
const contact = ref('');
const cover = ref<string>('');

const MAX_SIZE = 2 * 1024 * 1024; // 2MB

// 表单数据绑定
const formData = reactive({
  title,
  price,
  description,
  detail,
  contact,
  cover
});

// 表单校验规则
const rules = {
  cover: [{ required: true, message: '请上传一张商品封面图', trigger: 'change' }],
  title: [{ required: true, message: '请输入商品名称', trigger: 'blur' }],
  price: [{ required: true, message: '请输入出售价格', trigger: 'blur' }],
  contact: [{ required: true, message: '请留下联系方式方便买家联系', trigger: 'blur' }],
  detail: [{ required: true, message: '请填写详细说明', trigger: 'blur' }]
};

// 图片上传处理
async function handleChange(file: UploadFile) {
  const rawFile = file.raw;
  if (!rawFile) return;

  // 格式校验
  if (rawFile.type !== 'image/jpeg' && rawFile.type !== 'image/png') {
    ElMessage.error('图片格式仅支持 JPG/PNG');
    return;
  }
  // 大小校验
  if (rawFile.size > MAX_SIZE) {
    ElMessage.error('图片大小不能超过 2MB');
    return;
  }

  try {
    const res = await getImage(rawFile);
    if (res && res.code === '200') {
      cover.value = res.data;
      ElMessage.success('封面上传成功');
    } else {
      ElMessage.error('图片上传失败，请重试');
    }
  } catch (error) {
    ElMessage.error('上传服务异常');
  }
}

// 提交发布
async function handleCreateProduct() {
  // 简单校验必填
  if(!cover.value) return ElMessage.warning('请上传商品封面');
  if(!title.value) return ElMessage.warning('请输入商品名称');
  if(!price.value) return ElMessage.warning('请输入价格');

  loading.value = true;
  console.log('🚀 开始发布商品...');

  let userId = sessionStorage.getItem('userId');
  if (!userId) {
    // 尝试从 user 对象获取
    const userStr = sessionStorage.getItem('user');
    if (userStr) userId = JSON.parse(userStr).id;
  }

  if (!userId) {
    loading.value = false;
    ElMessage.error('登录状态失效，请重新登录');
    router.push('/login');
    return;
  }

  const payload = {
    userId: parseInt(userId),
    title: title.value,
    price: price.value,
    description: description.value || '',
    cover: [cover.value], // 包装成数组
    detail: detail.value || '',
    contact: contact.value || ''
  };

  try {
    const res = await createProduct(payload);

    if (res.data.code === '200') {
      ElMessage.success('🎉 商品发布成功！');
      setTimeout(() => {
        router.push('/home/all-products');
      }, 1000);
    } else {
      ElMessage.error(res.data.msg || '发布失败');
    }
  } catch (error: any) {
    ElMessage.error('网络请求失败');
  } finally {
    loading.value = false;
  }
}

function resetForm() {
  title.value = '';
  price.value = undefined;
  contact.value = '';
  description.value = '';
  detail.value = '';
  cover.value = '';
}

onMounted(() => {
  if (!sessionStorage.getItem('token')) {
    router.push('/login');
  }
});
</script>

<style scoped>
/* 页面整体背景 - 浅灰 */
.page-container {
  background-color: #f5f7fa;
  min-height: 100vh;
  /* 因为外部 Header 是 fixed，所以这里不用加 padding-top，
     外部 layout 已经处理了，或者如果没有处理，这里可以加 padding-top: 80px; */
  padding: 40px 20px 60px;
  display: flex;
  justify-content: center;
}

/* 表单卡片 - 纯白，圆角，阴影 */
.form-card {
  background: #ffffff;
  width: 100%;
  max-width: 800px;
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
  padding: 40px 50px;
  height: fit-content;
}

/* 头部标题区 */
.form-header {
  text-align: center;
  margin-bottom: 40px;
}
.form-title {
  font-size: 28px;
  font-weight: 700;
  color: #303133;
  margin-bottom: 10px;
}
.form-subtitle {
  font-size: 14px;
  color: #909399;
}

/* 表单主体 */
.product-form {
  margin-top: 20px;
}

/* 图片上传美化 */
.cover-item :deep(.el-form-item__label) {
  font-weight: 600;
  font-size: 16px;
  margin-bottom: 12px;
}

.avatar-uploader :deep(.el-upload) {
  border: 2px dashed #dcdfe6;
  border-radius: 8px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  transition: border-color 0.3s;
  width: 160px;
  height: 160px;
  background-color: #fcfcfc;
}
.avatar-uploader :deep(.el-upload:hover) {
  border-color: #409EFF;
}

.upload-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  color: #8c939d;
}
.upload-icon {
  font-size: 32px;
  margin-bottom: 8px;
}
.upload-text {
  font-size: 14px;
}
.avatar {
  width: 100%;
  height: 100%;
  display: block;
  object-fit: cover;
}
.upload-tip {
  margin-top: 8px;
  font-size: 12px;
  color: #909399;
}

/* 标签文字加粗 */
:deep(.el-form-item__label) {
  color: #606266;
  font-weight: 500;
}

/* 分区 */
.form-section {
  margin-bottom: 10px;
}

/* 底部按钮 */
.form-footer {
  margin-top: 40px;
  display: flex;
  justify-content: center;
  gap: 20px;
}
</style>