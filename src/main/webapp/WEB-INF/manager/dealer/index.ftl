<!DOCTYPE html>
<html>
<head>
	<title>经销商</title>
		<#include "../../include/head-file.ftl">
</head>
<body>
	<div id="index" class="ms-index" v-cloak>
		<ms-search ref="search" @search="search" :condition-data="conditionList" :conditions="conditions"></ms-search>
			<el-header class="ms-header" height="50px">
				<el-col :span="12">
					<@shiro.hasPermission name="dealer:dealer:save">
					<el-button type="primary" icon="el-icon-plus" size="mini" @click="save()">新增</el-button>
				</@shiro.hasPermission>
					<@shiro.hasPermission name="dealer:dealer:del">
					<el-button type="danger" icon="el-icon-delete" size="mini" @click="del(selectionList)"  :disabled="!selectionList.length">删除</el-button>
					</@shiro.hasPermission>
				</el-col>
			</el-header>
		<el-main class="ms-container">
			<el-table height="calc(100vh - 68px)" v-loading="loading" ref="multipleTable" border :data="dataList" tooltip-effect="dark" @selection-change="handleSelectionChange">
				<template slot="empty">
					{{emptyText}}
				</template>
				<el-table-column type="selection" width="40"></el-table-column>
                 <el-table-column label="经销商名称" align="left" prop="dealerName">
                 </el-table-column>
                 <el-table-column label="经销商编码" align="left" prop="dealerCode">
                 </el-table-column>
            <el-table-column label="在售车型" align="left" prop="carModel" :formatter="carModelFormat">
            </el-table-column>
            <el-table-column label="经销商类型" align="left" prop="dealerType" :formatter="dealerTypeFormat">
            </el-table-column>
            <el-table-column label="经销商级别" align="left" prop="dealerLevel" :formatter="dealerLevelFormat">
            </el-table-column>
                 <el-table-column label="联系电话" align="left" prop="dealerPhone">
                 </el-table-column>
                 <el-table-column label="服务热线" align="left" prop="servicePhone">
                 </el-table-column>
            <el-table-column label="省份" align="left" prop="provinceId" :formatter="provinceIdFormat">
            </el-table-column>
            <el-table-column label="城市" align="left" prop="cityId" :formatter="cityIdFormat">
            </el-table-column>
                 <el-table-column label="地址" align="left" prop="dealerAddress">
                 </el-table-column>
                 <el-table-column label="坐标" align="left" prop="dealerLocation">
                 </el-table-column>
            <el-table-column label="状态" align="left" prop="status" :formatter="statusFormat">
            </el-table-column>
				<el-table-column label="操作" width="180" align="center">
					<template slot-scope="scope">
						<@shiro.hasPermission name="dealer:dealer:update">
						<el-link type="primary" :underline="false" @click="save(scope.row.id)">编辑</el-link>
						</@shiro.hasPermission>
						<@shiro.hasPermission name="dealer:dealer:del">
						<el-link type="primary" :underline="false" @click="del([scope.row])">删除</el-link>
						</@shiro.hasPermission>
					</template>
				</el-table-column>
			</el-table>
            <el-pagination
					background
					:page-sizes="[10,20,30,40,50,100]"
					layout="total, sizes, prev, pager, next, jumper"
					:current-page="currentPage"
					:page-size="pageSize"
					:total="total"
					class="ms-pagination"
					@current-change='currentChange'
					@size-change="sizeChange">
            </el-pagination>
         </el-main>
	</div>
</body>

</html>
<script>
var indexVue = new Vue({
	el: '#index',
	data:{
		conditionList:[
        {action:'and', field: 'dealer_name', el: 'eq', model: 'dealerName', name: '经销商名称', type: 'input'},
        {action:'and', field: 'dealer_code', el: 'eq', model: 'dealerCode', name: '经销商编码', type: 'input'},
            {action:'and', field: 'car_model', el: 'eq', model: 'carModel', name: '在售车型', key: 'value', title: 'label', type: 'checkbox', multiple: true},
            {action:'and', field: 'dealer_type', el: 'eq', model: 'dealerType', name: '经销商类型', key: 'value', title: 'label', type: 'select', multiple: false},
            {action:'and', field: 'dealer_level', el: 'eq', model: 'dealerLevel', name: '经销商级别', key: 'value', title: 'label', type: 'select', multiple: false},
        {action:'and', field: 'dealer_phone', el: 'eq', model: 'dealerPhone', name: '联系电话', type: 'input'},
        {action:'and', field: 'service_phone', el: 'eq', model: 'servicePhone', name: '服务热线', type: 'input'},
            {action:'and', field: 'province_id', el: 'eq', model: 'provinceId', name: '省份', key: 'value', title: 'label', type: 'select', multiple: false},
            {action:'and', field: 'city_id', el: 'eq', model: 'cityId', name: '城市', key: 'value', title: 'label', type: 'select', multiple: false},
        {action:'and', field: 'dealer_address', el: 'eq', model: 'dealerAddress', name: '地址', type: 'input'},
        {action:'and', field: 'dealer_location', el: 'eq', model: 'dealerLocation', name: '坐标', type: 'input'},
            {action:'and', field: 'status', el: 'eq', model: 'status', name: '状态', key: 'value', title: 'label', type: 'select', multiple: false},
		],
		conditions:[],
		dataList: [], //经销商列表
		selectionList:[],//经销商列表选中
		total: 0, //总记录数量
        pageSize: 10, //页面数量
        currentPage:1, //初始页
        manager: ms.manager,
		loadState:false,
		loading: true,//加载状态
		emptyText:'',//提示文字
                carModelOptions:[],
                dealerTypeOptions:[{"value":"1","label":"区域总代理"},{"value":"2","label":"结算中心"},{"value":"3","label":"整车销售"},{"value":"4","label":"售后服务"}],
                dealerLevelOptions:[{"value":"1","label":"一级"},{"value":"2","label":"二级"}],
                provinceIdOptions:[],
                cityIdOptions:[],
                statusOptions:[{"value":"1","label":"启用"},{"value":"2","label":"禁用"}],
		//搜索表单
		form:{
			sqlWhere:null,
		},
	},
	watch:{
	},
	methods:{
	    //查询列表
	    list: function() {
	    	var that = this;
			that.loading = true;
			that.loadState = false;
			var page={
				pageNo: that.currentPage,
				pageSize : that.pageSize
			}
			var form = JSON.parse(JSON.stringify(that.form))
			for (key in form){
				if(!form[key]){
					delete  form[key]
				}
			}
			history.replaceState({form:form,page:page},"");
			ms.http.post(ms.manager+"/dealer/dealer/list.do",form.sqlWhere?Object.assign({},{sqlWhere:form.sqlWhere}, page)
				:Object.assign({},form, page)).then(
					function(res) {
						if(that.loadState){
							that.loading = false;
						}else {
							that.loadState = true
						}
						if (!res.result||res.data.total <= 0) {
							that.emptyText = '暂无数据'
							that.dataList = [];
							that.total = 0;
						} else {
							that.emptyText = '';
							that.total = res.data.total;
							that.dataList = res.data.rows;
						}
					}).catch(function(err) {
				console.log(err);
			});
			setTimeout(function(){
				if(that.loadState){
					that.loading = false;
				}else {
					that.loadState = true
				}
			}, 500);
			},
		//经销商列表选中
		handleSelectionChange:function(val){
			this.selectionList = val;
		},
		//删除
        del: function(row){
        	var that = this;
        	that.$confirm('此操作将永久删除所选内容, 是否继续?', '提示', {
					    	confirmButtonText: '确定',
					    	cancelButtonText: '取消',
					    	type: 'warning'
					    }).then(function() {
					    	ms.http.post(ms.manager+"/dealer/dealer/delete.do", row.length?row:[row],{
            					headers: {
                					'Content-Type': 'application/json'
                				}
            				}).then(
	            				function(res){
		            				if (res.result) {
										that.$notify({
						     				type: 'success',
						        			message: '删除成功!'
						    			});
					    				//删除成功，刷新列表
					      				that.list();
					      			}else {
										that.$notify({
											title: '失败',
											message: res.msg,
											type: 'warning'
										});
									}
	            				});
					    })
        		},
		//新增
        save:function(id){
			if(id){
				location.href=this.manager+"/dealer/dealer/form.do?id="+id;
			}else {
				location.href=this.manager+"/dealer/dealer/form.do";
			}
        },
        //表格数据转换
		carModelFormat:function(row, column, cellValue, index){
			var value="";
				var that = this
			var con=[]
			if(cellValue){
				cellValue.split(',').forEach(function(item){
					var data = that.carModelOptions.find(function(value){
						return value.value==item;
					})
					if(data&&data.label){
						con.push(data.label);
					}
				})
			}
			value = con.join(',');
            return value;
		},
		dealerTypeFormat:function(row, column, cellValue, index){
			var value="";
			if(cellValue){
				var data = this.dealerTypeOptions.find(function(value){
					return value.value==cellValue;
				})
				if(data&&data.label){
					value = data.label;
				}
			}
            return value;
		},
		dealerLevelFormat:function(row, column, cellValue, index){
			var value="";
			if(cellValue){
				var data = this.dealerLevelOptions.find(function(value){
					return value.value==cellValue;
				})
				if(data&&data.label){
					value = data.label;
				}
			}
            return value;
		},
		provinceIdFormat:function(row, column, cellValue, index){
			var value="";
			if(cellValue){
				var data = this.provinceIdOptions.find(function(value){
					return value.value==cellValue;
				})
				if(data&&data.label){
					value = data.label;
				}
			}
            return value;
		},
		cityIdFormat:function(row, column, cellValue, index){
			var value="";
			if(cellValue){
				var data = this.cityIdOptions.find(function(value){
					return value.value==cellValue;
				})
				if(data&&data.label){
					value = data.label;
				}
			}
            return value;
		},
		statusFormat:function(row, column, cellValue, index){
			var value="";
			if(cellValue){
				var data = this.statusOptions.find(function(value){
					return value.value==cellValue;
				})
				if(data&&data.label){
					value = data.label;
				}
			}
            return value;
		},
        //pageSize改变时会触发
        sizeChange:function(pagesize) {
			this.loading = true;
            this.pageSize = pagesize;
            this.list();
        },
        //currentPage改变时会触发
        currentChange:function(currentPage) {
			this.loading = true;
			this.currentPage = currentPage;
            this.list();
        },
		search:function(data){
        	this.form.sqlWhere = JSON.stringify(data);
        	this.list();
		},
		//重置表单
		rest:function(){
			this.currentPage = 1;
			this.form.sqlWhere = null;
			this.$refs.searchForm.resetFields();
			this.list();
		},
            //获取carModel数据源
            carModelOptionsGet:function() {
                var that = this;
                ms.http.get("", {}).then(function (res) {
                    that.carModelOptions = res.data.rows;
                }).catch(function (err) {
                    console.log(err);
                });
            },
            //获取provinceId数据源
            provinceIdOptionsGet:function() {
                var that = this;
                ms.http.get("", {}).then(function (res) {
                    that.provinceIdOptions = res.data.rows;
                }).catch(function (err) {
                    console.log(err);
                });
            },
            //获取cityId数据源
            cityIdOptionsGet:function() {
                var that = this;
                ms.http.get("", {}).then(function (res) {
                    that.cityIdOptions = res.data.rows;
                }).catch(function (err) {
                    console.log(err);
                });
            },
	},
created:function(){
                this.carModelOptionsGet();
            this.provinceIdOptionsGet();
            this.cityIdOptionsGet();
	if(history.hasOwnProperty("state")&& history.state){
		this.form = history.state.form;
		this.currentPage = history.state.page.pageNo;
		this.pageSize = history.state.page.pageSize;
	}
		this.list();
	},
})
</script>
<style>
	#index .ms-container {
		height: calc(100vh - 78px);
	}
</style>
