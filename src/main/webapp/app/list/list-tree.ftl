<!-- 树形表格 -->
<!DOCTYPE html>
<html lang="zh-CN">
<head>
	 
	<!--引入头部-->
	<!--#include virtual="../include/head-file.ftl" -->
	<link href="../css/list.css" rel="stylesheet" type="text/css">
</head>
<body>
	<div class="ms-container">
		<table id="ms-table-tree" class="table table-hover"></table>
	</div>
</body>
</html>
<script>
	var tableTreeVue = new Vue({
		el: '#ms-table-tree',
		mounted: function () {
			$('#ms-table-tree').bootstrapTable({
				treeShowField: 'name', //哪一列需要显示树形
				// 通过url的形式获取数据
				// 也可以通过data选项去获取异步数据
				url: 'list-tree.json',
				// 定义表头
				columns: [{
					field: 'id', //列标识符 唯一
					title: 'id' //列显示文字
				}, {
					field: 'pid',
					title: '树的父级ID'
				}, {
					field: 'name',
					title: 'name'
				}, {
					field: 'price',
					title: 'price'
				}]
			})

		}
	})
</script>