<!-- 全局模态框 -->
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
        <h4>全局模态框modal</h4>
        <hr>
        <div class="ms-layout">
            <div class="ms-layout ms-layout-row ms-admin-nav-btn">
                <ms-button theme='success' @click="msModal('success')">打开全局模态框</ms-button>
                <ms-button theme='danger' @click="msModal('error')">全局失败提示</ms-button>
                <ms-button theme='warning' @click="msModal('warning')">全局警示提示</ms-button>
                <ms-button theme='info' @click="msModal('info')">全局帮助提示</ms-button>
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
            msModal: function (type) {
                window.top.pageVue.$refs.alert.alertShow(type, '这是一个' + type + "提示框，2s后自动消失");
            },
        },
    })
</script>