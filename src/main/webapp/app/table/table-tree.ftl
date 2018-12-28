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
		<div class="ms-layout-top ms-admin-nav-btn">
			<button class="btn btn-sm ms-btn-primary"><span class="glyphicon glyphicon-plus"></span>&nbsp;新增</button>
			<button class="btn btn-sm btn-danger"><span class="glyphicon glyphicon-trash"></span>&nbsp;删除</button>
		</div>
		<div class="ms-container ms-layout-scroll ms-admin-container">
			<table id="ms-table-tree" class="table table-hover"></table>
		</div>
	</div>
</body>

</html>
<script>
	var tableTreeVue = new Vue({
		el: '#ms-table-tree',
		methods:{
			// 点击事件
			clickHandler:function(row){
				// do some thinging
			}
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
					title: 'id' //列显示文字
				}, {
					field: 'pid',
					title: '树的父级ID'
				}, {
					field: 'name',
					title: 'name',
					formatter:function(value,row,index){
                		return "<a onclick=clickHandler("+row+")>"+value+"</a>"
            		}
				}, {
					field: 'price',
					title: 'price'
				}],
				//当用户选择某一行时触发
				onCheck:function(element,row){

				}
			})

		}
	})
</script>