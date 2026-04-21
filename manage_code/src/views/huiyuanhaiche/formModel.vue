<template>
	<div>
		<el-dialog v-model="formVisible" :title="formTitle" width="80%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" label-width="$template2.back.add.form.base.labelWidth" :rules="rules">
				<el-row>
					<el-col :span="12">
						<el-form-item label="车辆名称" prop="cheliangmingcheng">
							<el-input class="list_inp" v-model="form.cheliangmingcheng" placeholder="车辆名称"
								 type="text" 								:readonly="!isAdd||disabledForm.cheliangmingcheng?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="类型" prop="leixing">
							<el-input class="list_inp" v-model="form.leixing" placeholder="类型"
								 type="text" 								:readonly="!isAdd||disabledForm.leixing?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="规格" prop="guige">
							<el-input class="list_inp" v-model="form.guige" placeholder="规格"
								 type="text" 								:readonly="!isAdd||disabledForm.guige?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="价格" prop="jiage">
							<el-input class="list_inp" v-model.number="form.jiage" placeholder="价格"
								 type="number" 								:readonly="!isAdd||disabledForm.jiage?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="取车地点" prop="quchedidian">
							<el-input class="list_inp" v-model="form.quchedidian" placeholder="取车地点"
								 type="text" 								:readonly="!isAdd||disabledForm.quchedidian?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="租车开始时间" prop="zuchekaishishijian">
							<el-date-picker
								class="list_date"
								v-model="form.zuchekaishishijian"
								format="YYYY-MM-DD HH:mm:ss"
								value-format="YYYY-MM-DD HH:mm:ss"
								type="datetime"
								:disabled-date="zuchekaishishijianDisabledDate"
								:readonly="!isAdd||disabledForm.zuchekaishishijian?true:false"
								placeholder="请选择租车开始时间" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="租车结束时间" prop="zuchejieshushijian">
							<el-date-picker
								class="list_date"
								v-model="form.zuchejieshushijian"
								format="YYYY-MM-DD HH:mm:ss"
								value-format="YYYY-MM-DD HH:mm:ss"
								type="datetime"
								:disabled-date="zuchejieshushijianDisabledDate"
								:readonly="!isAdd||disabledForm.zuchejieshushijian?true:false"
								placeholder="请选择租车结束时间" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="租车时长" prop="zucheshizhang">
							<el-input class="list_inp" v-model="form.zucheshizhang" placeholder="租车时长"
								 type="text" 								:readonly="!isAdd||disabledForm.zucheshizhang?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="总价" prop="zongjia">
							<el-input class="list_inp" v-model.number="form.zongjia" placeholder="总价"
								 type="number" 								:readonly="!isAdd||disabledForm.zongjia?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="车辆图片" prop="cheliangtupian">
							<uploads
								:disabled="!isAdd||disabledForm.cheliangtupian?true:false"
								action="file/upload" 
								tip="请上传车辆图片" 
								:limit="3" 
								style="width: 100%;text-align: left;"
								:fileUrls="form.cheliangtupian?form.cheliangtupian:''" 
								@change="cheliangtupianUploadSuccess">
							</uploads>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="会员账号" prop="huiyuanzhanghao">
							<el-input class="list_inp" v-model="form.huiyuanzhanghao" placeholder="会员账号"
								 type="text" 								:readonly="!isAdd||disabledForm.huiyuanzhanghao?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="会员姓名" prop="huiyuanxingming">
							<el-input class="list_inp" v-model="form.huiyuanxingming" placeholder="会员姓名"
								 type="text" 								:readonly="!isAdd||disabledForm.huiyuanxingming?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="会员手机" prop="huiyuanshouji">
							<el-input class="list_inp" v-model="form.huiyuanshouji" placeholder="会员手机"
								 type="text" 								:readonly="!isAdd||disabledForm.huiyuanshouji?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="会员身份证" prop="huiyuanshenfenzheng">
							<el-input class="list_inp" v-model="form.huiyuanshenfenzheng" placeholder="会员身份证"
								 type="text" 								:readonly="!isAdd||disabledForm.huiyuanshenfenzheng?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="还车地点" prop="haichedidian">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.haichedidian?true:false"
								v-model="form.haichedidian" 
								placeholder="请选择还车地点"
								>
								<el-option v-for="(item,index) in haichedidianLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="异地还车地点" prop="yidihaichedidian">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.yidihaichedidian?true:false"
								v-model="form.yidihaichedidian" 
								placeholder="请选择异地还车地点"
								>
								<el-option v-for="(item,index) in yidihaichedidianLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
				</el-row>
			</el-form>
			<template #footer v-if="isAdd||type=='logistics'||type=='reply'">
				<span class="formModel_btn_box">
					<el-button class="formModel_cancel" @click="closeClick">取消</el-button>
					<el-button class="formModel_confirm" type="primary" @click="save"
						>
						提交
					</el-button>
				</span>
			</template>
		</el-dialog>
	</div>
</template>
<script setup>
	import {
		reactive,
		ref,
		getCurrentInstance,
		nextTick,
		computed,
		defineEmits
	} from 'vue'
	const context = getCurrentInstance()?.appContext.config.globalProperties;	
	const emit = defineEmits(['formModelChange'])
	//基础信息
	const tableName = 'huiyuanhaiche'
	const formName = '会员还车'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
		cheliangmingcheng : false,
		leixing : false,
		guige : false,
		jiage : false,
		quchedidian : false,
		zuchekaishishijian : false,
		zuchejieshushijian : false,
		zucheshizhang : false,
		zongjia : false,
		cheliangtupian : false,
		huiyuanzhanghao : false,
		huiyuanxingming : false,
		huiyuanshouji : false,
		huiyuanshenfenzheng : false,
		haichedidian : false,
		yidihaichedidian : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
	//表单验证
	//匹配整数
	const validateIntNumber = (rule, value, callback) => {
		if (!value) {
			callback();
		} else if (!context?.$toolUtil.isIntNumer(value)) {
			callback(new Error("请输入整数"));
		} else {
			callback();
		}
	}
	//匹配数字
	const validateNumber = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isNumber(value)) {
			callback(new Error("请输入数字"));
		} else {
			callback();
		}
	}
	//匹配手机号码
	const validateMobile = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isMobile(value)) {
			callback(new Error("请输入正确的手机号码"));
		} else {
			callback();
		}
	}
	//匹配电话号码
	const validatePhone = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isPhone(value)) {
			callback(new Error("请输入正确的电话号码"));
		} else {
			callback();
		}
	}
	//匹配邮箱
	const validateEmail = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isEmail(value)) {
			callback(new Error("请输入正确的邮箱地址"));
		} else {
			callback();
		}
	}
	//匹配身份证
	const validateIdCard = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.checkIdCard(value)) {
			callback(new Error("请输入正确的身份证号码"));
		} else {
			callback();
		}
	}
	//匹配网站地址
	const validateUrl = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isURL(value)) {
			callback(new Error("请输入正确的URL地址"));
		} else {
			callback();
		}
	}
	const rules = ref({
		cheliangmingcheng: [
		],
		leixing: [
		],
		guige: [
		],
		jiage: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		quchedidian: [
		],
		zuchekaishishijian: [
		],
		zuchejieshushijian: [
		],
		zucheshizhang: [
		],
		zongjia: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		cheliangtupian: [
		],
		huiyuanzhanghao: [
		],
		huiyuanxingming: [
		],
		huiyuanshouji: [
		],
		huiyuanshenfenzheng: [
		],
		haichedidian: [
		],
		yidihaichedidian: [
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	// 限制租车开始时间只能选择今天和以后的日期
	const zuchekaishishijianDisabledDate = (date) => {
		return date.getTime() < Date.now() - 8.64e7;
	}
	// 限制租车结束时间只能选择今天和以后的日期
	const zuchejieshushijianDisabledDate = (date) => {
		return date.getTime() < Date.now() - 8.64e7;
	}
	//车辆图片上传回调
	const cheliangtupianUploadSuccess=(e)=>{
		form.value.cheliangtupian = e
	}
	//还车地点列表
	const haichedidianLists = ref([])
	//异地还车地点列表
	const yidihaichedidianLists = ref([])
	//methods

	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			cheliangmingcheng: '',
			leixing: '',
			guige: '',
			jiage: '',
			quchedidian: '',
			zuchekaishishijian: '',
			zuchejieshushijian: '',
			zucheshizhang: '',
			zongjia: '',
			cheliangtupian: '',
			huiyuanzhanghao: '',
			huiyuanxingming: '',
			huiyuanshouji: '',
			huiyuanshenfenzheng: '',
			haichedidian: '',
			yidihaichedidian: '',
		}
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
			formVisible.value = true
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init=(formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null)=>{
		resetForm()
			form.value.zuchekaishishijian = context?.$toolUtil.getCurDateTime()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
			formTitle.value = '新增' + formName
			formVisible.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			formTitle.value = '查看' + formName
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			formTitle.value = '修改' + formName
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			formTitle.value = formNames
			// getInfo()
			for(let x in row){
				if(x=='cheliangmingcheng'){
					form.value.cheliangmingcheng = row[x];
					disabledForm.value.cheliangmingcheng = true;
					continue;
				}
				if(x=='leixing'){
					form.value.leixing = row[x];
					disabledForm.value.leixing = true;
					continue;
				}
				if(x=='guige'){
					form.value.guige = row[x];
					disabledForm.value.guige = true;
					continue;
				}
				if(x=='jiage'){
					form.value.jiage = row[x];
					disabledForm.value.jiage = true;
					continue;
				}
				if(x=='quchedidian'){
					form.value.quchedidian = row[x];
					disabledForm.value.quchedidian = true;
					continue;
				}
				if(x=='zuchekaishishijian'){
					form.value.zuchekaishishijian = row[x];
					disabledForm.value.zuchekaishishijian = true;
					continue;
				}
				if(x=='zuchejieshushijian'){
					form.value.zuchejieshushijian = row[x];
					disabledForm.value.zuchejieshushijian = true;
					continue;
				}
				if(x=='zucheshizhang'){
					form.value.zucheshizhang = row[x];
					disabledForm.value.zucheshizhang = true;
					continue;
				}
				if(x=='zongjia'){
					form.value.zongjia = row[x];
					disabledForm.value.zongjia = true;
					continue;
				}
				if(x=='cheliangtupian'){
					form.value.cheliangtupian = row[x];
					disabledForm.value.cheliangtupian = true;
					continue;
				}
				if(x=='huiyuanzhanghao'){
					form.value.huiyuanzhanghao = row[x];
					disabledForm.value.huiyuanzhanghao = true;
					continue;
				}
				if(x=='huiyuanxingming'){
					form.value.huiyuanxingming = row[x];
					disabledForm.value.huiyuanxingming = true;
					continue;
				}
				if(x=='huiyuanshouji'){
					form.value.huiyuanshouji = row[x];
					disabledForm.value.huiyuanshouji = true;
					continue;
				}
				if(x=='huiyuanshenfenzheng'){
					form.value.huiyuanshenfenzheng = row[x];
					disabledForm.value.huiyuanshenfenzheng = true;
					continue;
				}
				if(x=='haichedidian'){
					form.value.haichedidian = row[x];
					disabledForm.value.haichedidian = true;
					continue;
				}
				if(x=='yidihaichedidian'){
					form.value.yidihaichedidian = row[x];
					disabledForm.value.yidihaichedidian = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
			formVisible.value = true
		}

		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
			if(json.hasOwnProperty('huiyuanzhanghao')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.huiyuanzhanghao = json.huiyuanzhanghao
				disabledForm.value.huiyuanzhanghao = true;
			}
			if(json.hasOwnProperty('huiyuanxingming')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.huiyuanxingming = json.huiyuanxingming
				disabledForm.value.huiyuanxingming = true;
			}
			if(json.hasOwnProperty('huiyuanshouji')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.huiyuanshouji = json.huiyuanshouji
				disabledForm.value.huiyuanshouji = true;
			}
			if(json.hasOwnProperty('huiyuanshenfenzheng')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.huiyuanshenfenzheng = json.huiyuanshenfenzheng
				disabledForm.value.huiyuanshenfenzheng = true;
			}
		})
		context?.$http({
			url: `option/quchedidian/didian`,
			method: 'get'
		}).then(res=>{
			haichedidianLists.value = res.data.data
		})
		context?.$http({
			url: `option/quchedidian/yidihaichedian`,
			method: 'get'
		}).then(res=>{
			yidihaichedidianLists.value = res.data.data
		})
	}
	//初始化
	//声明父级调用
	defineExpose({
		init
	})
	//关闭
	const closeClick = () => {
		formVisible.value = false
	}
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save=()=>{
		if(form.value.cheliangtupian!=null) {
			form.value.cheliangtupian = form.value.cheliangtupian.replace(new RegExp(context?.$config.url,"g"),"");
		}
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		if(type.value == 'cross'){
			if(crossColumnName.value!=''){
				if(!crossColumnName.value.startsWith('[')){
					for(let o in objcross){
						if(o == crossColumnName.value){
							objcross[o] = crossColumnValue.value
						}
					}
					//修改跨表数据
					changeCrossData(objcross)
				}else{
					crossUserId = context?.$toolUtil.storageGet('userid')
					crossRefId = objcross['id']
					crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
				}
			}
		}
		formRef.value.validate((valid)=>{
			if(valid){
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000, 
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get', 
						params: params 
					}).then(res=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post', 
								data: form.value 
							}).then(res=>{
								context?.$toolUtil.message(`操作成功`,'success',()=>{
									formVisible.value = false
									emit('formModelChange')
								})
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(res=>{
						context?.$toolUtil.message(`操作成功`,'success',()=>{
							formVisible.value = false
							emit('formModelChange')
						})
					})
				}
			}
		})
	}
	//修改跨表数据
	const changeCrossData=(row)=>{
		context?.$http({
			url: `${crossTable.value}/update`,
			method: 'post',
			data: row
		}).then(res=>{})
	}
</script>
<style lang="scss" scoped>
	// 表单
	.formModel_form{
		border-radius: 6px;
		padding: 30px;
		box-shadow: 0 0px 0px rgba(85, 255, 255, 0.5);
		// form item
		:deep(.el-form-item) {
			border: 1px solid #ddd;
			margin: 0;
			display: flex;
			//label
			.el-form-item__label {
			 border: 1px solid #ddd;
			 padding: 0;
			 background: rgba(236,236,236,1);
			 display: block;
			 width: 120px;
			 border-width: 0 2px 0 0;
			 text-align: center;
			}
			// 内容盒子
			.el-form-item__content {
				padding: 0 20px;
				display: flex;
				width: calc(100% - 120px);
				justify-content: flex-start;
				align-items: center;
				flex-wrap: wrap;
				// 输入框
				.list_inp {
					border: 1px solid #ddd;
					box-shadow: 0 0 0px rgba(85, 255, 255, 0.5);
					padding: 0 10px;
					width: 100%;
					line-height: 36px;
					box-sizing: border-box;
					height: 36px;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
						padding: 0;
					}
					.is-focus {
						box-shadow: none !important;
					}
				}
				//日期选择器
				.list_date {
					border: 1px solid #ddd;
					border-radius: 0;
					box-shadow: 0 0 0px rgba(85, 255, 255, 0.5);
					width: 100%;
					line-height: 36px;
					box-sizing: border-box;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
					}
				}
				// 下拉框
				.list_sel {
					border: 1px solid #ddd;
					border-radius: 0;
					box-shadow: 0 0 0px rgba(85, 255, 255, 0.5);
					padding: 0 10px;
					width: 100%;
					line-height: 36px;
					box-sizing: border-box;
					//去掉默认样式
					.select-trigger{
						height: 100%;
						.el-input{
							height: 100%;
							.el-input__wrapper{
								border: none;
								box-shadow: none;
								background: none;
								border-radius: 0;
								height: 100%;
								padding: 0;
							}
							.is-focus {
								box-shadow: none !important;
							}
						}
					}
				}
				//图片上传样式
				.el-upload-list  {
					//提示语
					.el-upload__tip {
						margin: 7px 0 0;
						color: #999;
						display: flex;
						font-size: 12px;
						justify-content: flex-start;
						align-items: center;
					}
					//外部盒子
					.el-upload--picture-card {
						border: 1px dashed #000;
						cursor: pointer;
						background-color: #fff;
						border-radius: 8px;
						width: 100px;
						line-height: 110px;
						text-align: center;
						height: 100px;
						//图标
						.el-icon{
							color: #000;
							font-size: 32px;
						}
					}
					.el-upload-list__item {
						border: 1px dashed #000;
						cursor: pointer;
						background-color: #fff;
						border-radius: 8px;
						width: 100px;
						line-height: 110px;
						text-align: center;
						height: 100px;
					}
				}
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		padding: 40px 0 0;
		display: flex;
		width: 100%;
		justify-content: center;
		align-items: center;
		.formModel_cancel {
			border: 0;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 24px;
			margin: 0 10px 0 0;
			outline: none;
			color: #fff;
			background: rgba(27, 78, 133, 1);
			width: auto;
			font-size: 14px;
			height: 32px;
		}
		.formModel_cancel:hover {
			background: rgba(27, 78, 133, 0.5);
		}
		
		.formModel_confirm {
			border: 0;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 24px;
			margin: 0 10px 0 0;
			outline: none;
			color: #fff;
			background: rgba(241, 49, 100, 1);
			width: auto;
			font-size: 14px;
			height: 32px;
		}
		.formModel_confirm:hover {
			background: rgba(241, 49, 100, .5);
		}
	}
</style>