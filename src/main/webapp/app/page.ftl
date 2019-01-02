<!DOCTYPE html>
<html>

<head>

	<title></title>
	<!--引入头部-->
	<!--#include virtual="include/head-file.ftl" -->
	<!-- 引入公共样式 -->
	<link href="css/page.css" rel="stylesheet" type="text/css">
</head>

<body>
	<div class="ms-layout">
		<!-- 引入菜单 -->
		<!--#include virtual="menu.ftl" -->
		<!-- 引入头部 -->
		<!--#include virtual="header.ftl" -->
		<div class="ms-layout page" ref='pageActive' id="page">
			<div class="page-tabs">
				<Tabs type="card" closable @on-tab-remove="handleTabRemove" :animated="false" @on-tab-remove='TabClose' :value='currentTab'
				 @on-click='tabActive'>
					<Tab-Pane :label="tab.title" v-for="(tab,index) in tabs" :key="index" :name='tab.url'>
						<iframe :src='tab.url' ref='pageIframe'></iframe>
					</Tab-Pane>
				</Tabs>
			</div>
			<!-- 最顶层引入alert组件 -->
			<ms-alert ref='alert'></ms-alert>
		</div>
	</div>
</body>

</html>

<script>
	var pageVue = new Vue({
		el: "#page",
		data: {
			tabs: [],
			tab0: true,
			menuList: msMenuVue.menuList,
			tabValue: '',
			currentTab: '',
		},
		methods: {
			handleTabRemove(name) {
				this['tab' + name] = false;
			},
			TabClose: function (name) {
				console.log(name)
			},
			tabActive: function (name) {
				console.log('TabName', name);
				this.currentTab = name
			}
		},
		watch: {
			tabs: function (n, o) {
				console.log('n', n);
			},
			tabValue: function (n, o) {
				console.log('tabValuen', n);
			},
		},
	})
</script>