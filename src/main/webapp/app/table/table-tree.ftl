<!-- 树形表格 -->
<!DOCTYPE html>
<html lang="zh-CN">

<head>
	<!--引入头部-->
	<!--#include virtual="../include/head-file.ftl" -->
	<link href="../css/table.css" rel="stylesheet" type="text/css">
</head>

<body>
	<div class="ms-layout ms-layout-col">
		<!-- 引用页面如果存在按钮组，请注释这一段 -->
        <!-- <div class="ms-layout-top ms-admin-nav-btn">
			<ms-button type='add' @click='save' theme='primary'>新增</ms-button>
			<ms-button type='del' @click='del' theme='danger'>删除</ms-button>
			<div class="ms-layout ms-layout-row ms-layout-right-side">
				<ms-button type='shrink' @click='shrink' theme='default'>收缩</ms-button>
				<ms-button type='refresh' @click='refresh' theme='default'>刷新</ms-button>
				<ms-button type='repeat' @click='repeat' theme='default'>重置</ms-button>
				<ms-button type='back' @click='back' theme='default'>返回</ms-button>
				<ms-button type='more' @click='more' theme='default'>更多</ms-button>
				<ms-button type='pic' @click='pic' theme='default'>上传图片</ms-button>
			</div>
		</div> -->
		<div class="ms-layout ms-layout-scroll ms-admin-container">
			<table id="ms-table-tree" class="table table-hover"></table>
		</div>
	</div>
</body>

</html>
<script>
	var tableTreeVue = new Vue({
		el: '.ms-layout',
		methods:{
			// 新增
			save:function(){

			},
			// 删除
			del:function(){

			},
			// 收缩
			shrink:function(){

			},
			// 刷新
			refresh:function(){

			},
			// 重置
			repeat:function(){

			},
			// 返回
			back:function(){

			},
			// 更多
			more:function(){

			},
			// 收缩
			shrink:function(){

			},
			// 上传图片
			pic:function(){

			},
		},
		mounted: function () {
			$('#ms-table-tree').bootstrapTable({
				treeShowField: 'name', //哪一列需要显示树形
				// 通过url的形式获取数据
				// 也可以通过data选项去获取异步数据
				url: 'table-tree.json',
				// 定义表头
				columns: [{
                    checkbox: true,
                    align: 'center'
                },{
					field: 'id', //列标识符 唯一
					title: '项目名称', //列显示文字
					align: 'center'
				}, {
					field: 'pid',
					title: '父项目',
					align: 'center'
				}, {
					field: 'name',
					title: '建设项目全称',
					align: 'center',
					formatter:function(value,row,index){
                		return "<a onclick=clickHandler("+row+")>"+value+"</a>"
            		}
				}, {
					field: 'price',
					title: '投标价格',
					align: 'center'
				}],
				//当用户选择某一行时触发
				onCheck:function(element,row){

				}
			})

		}
	})
</script>