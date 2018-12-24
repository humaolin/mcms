<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title></title>
    <!--引入头部-->
    <!--#include virtual="include/head-file.ftl" -->
</head>

<body>
    <!-- 引入菜单 -->
    <!--#include virtual="menu.ftl" -->
    <!-- 引入头部 -->
    <!--#include virtual="header.ftl" -->
    <div class='index' ref='indexActive'>
        <div class="index-tabs">
			<Tabs type="card" closable @on-tab-remove="handleTabRemove" v-if='tabs.length' :animated="false" >
					<Tab-Pane :label="tab.title"  v-for="(tab,index) in tabs" :key="tab.index" :name='tab.url' v-if="tab0">
						<iframe :src='tab.url'></iframe>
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
			menuList:menuVue.menuList
		},
		methods:{
			handleTabRemove (name) {
                this['tab' + name] = false;
			},
		},
		watch:{
			tabs:function(n,o){
				console.log('n',n);
			},
		},
    })
</script>