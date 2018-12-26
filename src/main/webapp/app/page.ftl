<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title></title>
    <!--引入头部-->
    <!--#include virtual="include/head-file.ftl" -->
</head>

<body>
	<!-- 引入公共样式 -->
	<link href="css/page.css" rel="stylesheet" type="text/css">
    <!-- 引入菜单 -->
    <!--#include virtual="menu.ftl" -->
    <!-- 引入头部 -->
    <!--#include virtual="header.ftl" -->
    <div class='index' ref='indexActive'>
        <div class="index-tabs">
			<Tabs type="card" closable @on-tab-remove="handleTabRemove" :animated="false" @on-tab-remove='TabClose' :value='currentTab'>
					<Tab-Pane :label="tab.title"  v-for="(tab,index) in tabs" :key="index" :name='tab.url' v-if="tab0" >
						<div class="ms-container">
							<iframe :src='tab.url'></iframe>
						</div>
					</Tab-Pane>
			</Tabs>
        </div>
    </div>
</body>

</html>

<script>
    var indexVue = new Vue({
        el: ".index",
        data: {
			tabs:[],
			tab0:true,
			menuList:menuVue.menuList,
			tabValue:'',
			currentTab:'',
		},
		methods:{
			handleTabRemove (name) {
                this['tab' + name] = false;
			},
			TabClose:function(name){
				console.log(name)
			}
		},
		watch:{
			tabs:function(n,o){
				console.log('n',n);
			},
			tabValue:function(n,o){
				console.log('tabValuen',n);
			},
		},
    })
</script>