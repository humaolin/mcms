<!-- 树形表格 -->
<!DOCTYPE html>
<html lang="zh-CN">

<head>
	<!--引入头部-->
	<!--#include virtual="../include/head-file.ftl" -->
	<link href="../css/table.css" rel="stylesheet" type="text/css">
</head>

<body>
	<div class="ms-layout ms-layout-col" id="table-tree">
		<div class="ms-layout ms-layout-scroll ms-admin-container">
			<table id="ms-table-tree" class="table table-hover"></table>
		</div>
	</div>
</body>

</html>
<script>
	var tableTreeVue = new Vue({
		el: '#table-tree',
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