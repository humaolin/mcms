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
        <h4>loading数据加载</h4>
        <hr>
        <div class="ms-layout">
            <div class="ms-layout ms-layout-row ms-admin-nav-btn">
                <ms-button theme='success' @click="msAlert(true,'global')">触发全局loading</ms-button>
                <ms-button theme='danger' @click="msAlert(false,'global')">关闭全局数据loading</ms-button>
            </div>
            <ms-loading :ms_loading_show='global_ms_loading_show'></ms-loading>
            <hr>
            <div class="ms-layout ms-layout-row ms-admin-nav-btn">
                <ms-button theme='success' @click="msAlert(true,'local')">触发局部容器loading</ms-button>
                <ms-button theme='danger' @click="msAlert(false,'local')">关闭局部容器数据loading</ms-button>
            </div>
            <div class="ms-layout ms-admin-container" style="position:relative">
                数据加载完毕，在局部容器中使用的时候，一定要确保父元素的position有值且不为static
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
            ms_loading_show: false, //全局
            global_ms_loading_show: false //局部容器
        },
        methods: {
            // 加载loading效果
            msAlert: function (type, display) {
                // this.ms_loading_show = true 显示加载动画效果
                // this.ms_loading_show = false 不显示加载动画效果
                if (display == 'global') {
                    type ? this.global_ms_loading_show = true : this.global_ms_loading_show = false
                } else {
                    type ? this.ms_loading_show = true : this.ms_loading_show = false
                }

            },
        },
    })
</script>