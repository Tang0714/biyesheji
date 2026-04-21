
<template>
	<div class="app-contain" :style='{"minHeight":"100vh","padding":"0","margin":"20px auto 60px","borderRadius":"0px","background":"#fff","width":"86%","position":"relative","height":"100%"}'>
		<div class="bread_view">
			<el-breadcrumb separator=">" class="breadcrumb">
				<el-breadcrumb-item class="first_breadcrumb" :to="{ path: '/' }">首页</el-breadcrumb-item>
				<el-breadcrumb-item class="second_breadcrumb" v-for="(item,index) in breadList" :key="index">{{item.name}}</el-breadcrumb-item>
			</el-breadcrumb>
		</div>
		<el-form ref="formRef" :model="form" class="add_form" label-width="120px" :rules="rules">
			<el-row>
				<el-col :span="8">
					<el-form-item label="车辆名称" prop="cheliangmingcheng">
						<el-input class="list_inp" v-model="form.cheliangmingcheng" placeholder="车辆名称"
							 type="text" 							:readonly="!isAdd||disabledForm.cheliangmingcheng?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="类型" prop="leixing">
						<el-input class="list_inp" v-model="form.leixing" placeholder="类型"
							 type="text" 							:readonly="!isAdd||disabledForm.leixing?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="规格" prop="guige">
						<el-input class="list_inp" v-model="form.guige" placeholder="规格"
							 type="text" 							:readonly="!isAdd||disabledForm.guige?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="价格" prop="jiage">
						<el-input class="list_inp" v-model.number="form.jiage" placeholder="价格"
							 type="number" 							:readonly="!isAdd||disabledForm.jiage?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="取车地点" prop="quchedidian">
						<el-input class="list_inp" v-model="form.quchedidian" placeholder="取车地点"
							 type="text" 							:readonly="!isAdd||disabledForm.quchedidian?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="租车开始时间" prop="zuchekaishishijian">
						<el-date-picker
							class="list_date"
							v-model="form.zuchekaishishijian"
							format="YYYY-MM-DD HH:mm:ss"
							value-format="YYYY-MM-DD HH:mm:ss"
							type="datetime"
							:disabled-date="zuchekaishishijianDisabledDate"
							style="width:100%;"
							:readonly="!isAdd||disabledForm.zuchekaishishijian?true:false"
							placeholder="请选择租车开始时间" />
					</el-form-item>
				</el-col>
				<el-col :span="8">
					<el-form-item label="租车结束时间" prop="zuchejieshushijian">
						<el-date-picker
							class="list_date"
							v-model="form.zuchejieshushijian"
							format="YYYY-MM-DD HH:mm:ss"
							value-format="YYYY-MM-DD HH:mm:ss"
							type="datetime"
							:disabled-date="zuchejieshushijianDisabledDate"
							style="width:100%;"
							:readonly="!isAdd||disabledForm.zuchejieshushijian?true:false"
							placeholder="请选择租车结束时间" />
					</el-form-item>
				</el-col>
				<el-col :span="8">
					<el-form-item label="租车时长" prop="zucheshizhang">
						<el-input class="list_inp" v-model="form.zucheshizhang" placeholder="租车时长"
							 type="text" 							:readonly="!isAdd||disabledForm.zucheshizhang?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="总价" prop="zongjia">
						<el-input class="list_inp" v-model.number="form.zongjia" placeholder="总价"
							 type="number" 							:readonly="!isAdd||disabledForm.zongjia?true:false" />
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
				<el-col :span="8">
					<el-form-item label="会员账号" prop="huiyuanzhanghao">
						<el-input class="list_inp" v-model="form.huiyuanzhanghao" placeholder="会员账号"
							 type="text" 							:readonly="!isAdd||disabledForm.huiyuanzhanghao?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="会员姓名" prop="huiyuanxingming">
						<el-input class="list_inp" v-model="form.huiyuanxingming" placeholder="会员姓名"
							 type="text" 							:readonly="!isAdd||disabledForm.huiyuanxingming?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="会员手机" prop="huiyuanshouji">
						<el-input class="list_inp" v-model="form.huiyuanshouji" placeholder="会员手机"
							 type="text" 							:readonly="!isAdd||disabledForm.huiyuanshouji?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="会员身份证" prop="huiyuanshenfenzheng">
						<el-input class="list_inp" v-model="form.huiyuanshenfenzheng" placeholder="会员身份证"
							 type="text" 							:readonly="!isAdd||disabledForm.huiyuanshenfenzheng?true:false" />
					</el-form-item>
				</el-col>

				<el-col :span="8">
					<el-form-item label="还车地点" prop="haichedidian">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.haichedidian?true:false"
							v-model="form.haichedidian" 
							placeholder="请选择还车地点"
							style="width:100%;"
							>
							<el-option v-for="(item,index) in haichedidianLists" :label="item"
								:value="item"
								>
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
				<el-col :span="8">
					<el-form-item label="异地还车地点" prop="yidihaichedidian">
						<el-select
							class="list_sel"
							:disabled="!isAdd||disabledForm.yidihaichedidian?true:false"
							v-model="form.yidihaichedidian" 
							placeholder="请选择异地还车地点"
							style="width:100%;"
							>
							<el-option v-for="(item,index) in yidihaichedidianLists" :label="item"
								:value="item"
								>
							</el-option>
						</el-select>
					</el-form-item>
				</el-col>
			</el-row>
			<div class="formModel_btn_box">
				<el-button class="formModel_cancel" @click="backClick">取消</el-button>
				<el-button class="formModel_confirm" @click="save"
					type="success"
					>
					保存
				</el-button>
			</div>
		</el-form>
	</div>
</template>
<script setup>
	import {
		ref,
		getCurrentInstance,
		watch,
		onUnmounted,
		onMounted,
		nextTick,
		computed
	} from 'vue';
	import {
		useRoute,
		useRouter
	} from 'vue-router';
	const context = getCurrentInstance()?.appContext.config.globalProperties;
	const route = useRoute()
	const router = useRouter()
	//基础信息
	const tableName = 'huiyuanhaiche'
	const formName = '会员还车'
	//基础信息
	const breadList = ref([{
		name: formName
	}])
	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//form表单
	const form = ref({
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
	})
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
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
	const isAdd = ref(false)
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

	//methods
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init = (formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null) => {
			form.value.zuchekaishishijian = context?.$toolUtil.getCurDateTime()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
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
		}
		context?.$http({
			url: `${context?.$toolUtil.storageGet('frontSessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
			if(json.hasOwnProperty('huiyuanzhanghao') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.huiyuanzhanghao = json.huiyuanzhanghao
				disabledForm.value.huiyuanzhanghao = true;
			}
			if(json.hasOwnProperty('huiyuanxingming') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.huiyuanxingming = json.huiyuanxingming
				disabledForm.value.huiyuanxingming = true;
			}
			if(json.hasOwnProperty('huiyuanshouji') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
				form.value.huiyuanshouji = json.huiyuanshouji
				disabledForm.value.huiyuanshouji = true;
			}
			if(json.hasOwnProperty('huiyuanshenfenzheng') && context?.$toolUtil.storageGet("frontRole")!="管理员"){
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
	//取消
	const backClick = () => {
		history.back()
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
									history.back()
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
							history.back()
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
	onMounted(()=>{
		type.value = route.query.type?route.query.type:'add'
		let row = null
		let table = null
		let statusColumnName = null
		let tips = null
		let statusColumnValue = null
		if(type.value == 'cross'){
			row = context?.$toolUtil.storageGet('crossObj')?JSON.parse(context?.$toolUtil.storageGet('crossObj')):{}
			table = context?.$toolUtil.storageGet('crossTable')
			statusColumnName = context?.$toolUtil.storageGet('crossStatusColumnName')
			tips = context?.$toolUtil.storageGet('crossTips')
			statusColumnValue = context?.$toolUtil.storageGet('crossStatusColumnValue')
		}
		init(route.query.id?route.query.id:null, type.value,'', row, table, statusColumnName, tips, statusColumnValue)
	})
	
</script>
<style lang="scss" scoped>
	// 面包屑盒子
	.bread_view {
		border-radius: 0px;
		padding: 12px 20px;
		margin: 0px auto;
		background: none;
		width: 100%;
		border-color: #eee;
		border-width: 0 0 0px;
		position: relative;
		border-style: solid;
		:deep(.breadcrumb) {
			font-size: 14px;
			line-height: 1;
			.el-breadcrumb__separator {
				margin: 0 9px;
				color: #999;
				font-weight: 500;
			}
			.first_breadcrumb {
				.el-breadcrumb__inner {
					color: #333;
					display: inline-block;
				}
			}
			.second_breadcrumb {
				.el-breadcrumb__inner {
					color: #999;
					display: inline-block;
				}
			}
		}
	}
	// 表单
	.add_form{
		border: 1px solid #ddd;
		border-radius: 0px;
		padding: 40px 7% 50px;
		background: url(http://clfile.zggen.cn/20231113/974a5cd5eb9840c9b1a4576231567b5c.png);
		// form item
		:deep(.el-form-item) {
			border: 0px solid #eee;
			padding: 6px 0;
			margin: 0 0 20px 0;
			background: none;
			display: flex;
			//label
			.el-form-item__label {
			 background: none;
			 display: block;
			 width: auto;
			 min-width: 150px;
			 text-align: right;
			}
			// 内容盒子
			.el-form-item__content {
				display: flex;
				width: calc(100% - 150px);
				justify-content: flex-start;
				align-items: center;
				flex-wrap: wrap;
				// 输入框
				.list_inp {
					padding: 0 10px;
					background: #fff;
					width: auto;
					border-color: #ccc;
					border-width: 1px;
					line-height: 36px;
					box-sizing: border-box;
					border-style: solid;
					min-width: 100%;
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
					border-radius: 0px;
					background: #fff;
					width: auto;
					border-color: #ccc;
					border-width: 1px;
					line-height: 36px;
					box-sizing: border-box;
					border-style: solid;
					min-width: 100%;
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
					border-radius: 0px;
					padding: 0 10px;
					background: #fff;
					width: auto;
					border-color: #ccc;
					border-width: 1px;
					line-height: 36px;
					box-sizing: border-box;
					border-style: solid;
					min-width: 100%;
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
						font-size: 14px;
						justify-content: flex-start;
						align-items: center;
					}
					//外部盒子
					.el-upload--picture-card {
						border: 1px solid #ccc;
						cursor: pointer;
						border-radius: 0px;
						background: #fff;
						width: 150px;
						line-height: 90px;
						text-align: center;
						height: 80px;
						//图标
						.el-icon{
							color: #999;
							font-weight: 600;
							font-size: 24px;
						}
					}
					.el-upload-list__item {
						border: 1px solid #ccc;
						cursor: pointer;
						border-radius: 0px;
						background: #fff;
						width: 150px;
						line-height: 90px;
						text-align: center;
						height: 80px;
					}
				}
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		padding: 0 150px;
		display: flex;
		width: 100%;
		justify-content: center;
		align-items: center;
		.formModel_cancel {
			border: 1px solid #ccc;
			cursor: pointer;
			border-radius: 0px;
			padding: 0 40px;
			margin: 0 20px 0 0;
			color: #999;
			background: #f9f9f9;
			width: auto;
			font-size: 14px;
			line-height: 40px;
			transition: all 0.3s;
			height: 40px;
		}
		.formModel_cancel:hover {
			transform: rotate(0deg) scale(0.9) skew(0deg, 0deg) translate3d(0px, -10px, 0px);
		}
		
		.formModel_confirm {
			border: 0px solid #11396190;
			cursor: pointer;
			border-radius: 0px;
			padding: 0 40px;
			margin: 0 20px 0 0;
			color: #fff;
			background: #3a73ab;
			width: auto;
			font-size: 14px;
			line-height: 40px;
			transition: all 0.3s;
			height: 40px;
		}
		.formModel_confirm:hover {
			transform: rotate(0deg) scale(0.9) skew(0deg, 0deg) translate3d(0px, -10px, 0px);
		}
	}
</style>