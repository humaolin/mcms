<!-- 按钮button元素 -->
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
        <h4>全局提示alert -- 只需在最顶层页面引入一次即可</h4>
        <hr>
        <div class="ms-layout">
            <div class="ms-layout ms-layout-row ms-admin-nav-btn">
                <ms-button theme='success' @click="msAlert('success')">全局成功提示</ms-button>
                <ms-button theme='danger' @click="msAlert('error')">全局失败提示</ms-button>
                <ms-button theme='warning' @click="msAlert('warning')">全局警示提示</ms-button>
                <ms-button theme='info' @click="msAlert('info')">全局帮助提示</ms-button>
            </div>
        </div>
    </div>
</body>

</html>
<script>
    new Vue({
        el: '#element',
        data: {

        },
        methods: {
            msAlert: function (type) {
                window.top.pageVue.$refs.alert.alertShow(type, '这是一个' + type + "提示框，2s后自动消失");
            },
        },
    })
</script>