<!-- 组件使用展示页 -->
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
    <div class="ms-layout ms-admin-container" id="components-page">
        <ms-alert ref='alert'></ms-alert>
        <div class="ms-layout">
            <h4>全局提示组件</h4>
            <div class="ms-layout ms-layout-row ms-admin-nav-btn">
                <ms-button @btn_click="msAlert('success')">全局成功提示</ms-button>
                <ms-button @btn_click="msAlert('error')">全局失败提示</ms-button>
                <ms-button @btn_click="msAlert('warning')">全局警示提示</ms-button>
                <ms-button @btn_click="msAlert('info')">全局帮助提示</ms-button>
            </div>
        </div>
        <div class="ms-layout">
            <h4>全局loading组件</h4>
            <div class="ms-layout ms-layout-row">
                <ms-loading :ms_loading_show='ms_loading_show'></ms-loading>
                <ms-button @btn_click="msLoading">触发loading</ms-button>
            </div>
        </div>
        <div class="ms-layout">
            <h4>全局button组件</h4>
            <div class="ms-layout ms-layout-row ms-admin-nav-btn">
                <ms-button type='add' @btn_click='save'>新增</ms-button>
                <ms-button type='del' @btn_click='del'>删除</ms-button>
                <ms-button type='shrink' @btn_click='shrink'>收缩</ms-button>
                <ms-button type='refresh' @btn_click='refresh'>刷新</ms-button>
                <ms-button type='repeat' @btn_click='repeat'>重置</ms-button>
                <ms-button type='back' @btn_click='back'>返回</ms-button>
                <ms-button type='more' @btn_click='more'>更多</ms-button>
                <ms-button type='pic' @btn_click='pic'>上传图片</ms-button>
            </div>
        </div>
    </div>
</body>

</html>
<script>
    var componentsPageVue = new Vue({
        el: '#components-page',
        data: {
            ms_loading_show: false
        },
        methods: {
            msAlert: function (type) {
                this.$refs.alert.alertShow(type, '这是一个' + type + "提示框，2s后自动消失");
            },
            msLoading: function () {
                this.ms_loading_show = true;
            },
            // 新增
            save: function () {

            },
            // 删除
            del: function () {

            },
            // 收缩
            shrink: function () {

            },
            // 刷新
            refresh: function () {

            },
            // 重置
            repeat: function () {

            },
            // 返回
            back: function () {

            },
            // 更多
            more: function () {

            },
            // 收缩
            shrink: function () {

            },
            // 上传图片
            pic: function () {

            }
        },
    })
</script>