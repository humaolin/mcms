<!-- loading组件 -->
<!DOCTYPE html>
<html lang="zh-CN">

<head>
    <!--引入头部-->
    <!--#include virtual="../include/head-file.ftl" -->
    <title>组件展示</title>
    <link href="../css/layout.css" rel="stylesheet" type="text/css">
    <link href="../css/admin.css" rel="stylesheet" type="text/css">
</head>

<body>
    <div class="ms-layout ms-admin-container ms-layout-scroll" id="element">
        <h4>全局loading数据加载</h4>
        <hr>
        <div class="ms-layout">
            <div class="ms-layout ms-layout-row ms-admin-nav-btn">
                <ms-button theme='success' @click="msAlert(true)">触发全局loading</ms-button>
                <ms-button theme='danger' @click="msAlert(false)">关闭数据loading</ms-button>
            </div>
            <div class="ms-layout ms-admin-container" style="position:relative">
                数据加载完毕
                <ms-loading :ms_loading_show='ms_loading_show'></ms-loading>
            </div>
        </div>
    </div>
</body>

</html>
<script>
    new Vue({
        el: '#element',
        data: {
            ms_loading_show:false
        },
        methods: {
            // 加载loading效果
            msAlert: function (type) {
                // this.ms_loading_show = true 显示加载动画效果
                // this.ms_loading_show = false 不显示加载动画效果
               type ? this.ms_loading_show = true : this.ms_loading_show = false
            },
        },
    })
</script>