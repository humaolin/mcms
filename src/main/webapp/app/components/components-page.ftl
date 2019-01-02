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
                <ms-button @click="msAlert('success')">全局成功提示</ms-button>
                <ms-button @click="msAlert('error')">全局失败提示</ms-button>
                <ms-button @click="msAlert('warning')">全局警示提示</ms-button>
                <ms-button @click="msAlert('info')">全局帮助提示</ms-button>
            </div>
        </div>
        <div class="ms-layout">
            <h4>全局loading组件</h4>
            <div class="ms-layout ms-layout-row">
                <ms-loading :ms_loading_show='ms_loading_show'></ms-loading>
                <ms-button @click="msLoading">触发loading</ms-button>
            </div>
        </div>
        <hr>
        <div class="ms-layout">
            <h4>全局button组件</h4>
            <div class="ms-layout ms-layout-row ms-admin-nav-btn">
                <ms-button type='add' @click='save'>新增</ms-button>
                <ms-button type='del' @click='del'>删除</ms-button>
                <ms-button type='shrink' @click='shrink'>收缩</ms-button>
                <ms-button type='refresh' @click='refresh'>刷新</ms-button>
                <ms-button type='repeat' @click='repeat'>重置</ms-button>
                <ms-button type='back' @click='back'>返回</ms-button>
                <ms-button type='more' @click='more'>更多</ms-button>
                <ms-button type='pic' @click='pic'>上传图片</ms-button>
            </div>
        </div>
        <div class="ms-layout">
            <h4>全局modal组件</h4>
            <div class="ms-layout ms-layout-row">
                <ms-modal id='test_modal' click="alert('保存成功')" @ok='modalSave' @no='modalCancel'>这是一个全局的模态框modal</ms-modal>
                <ms-button @click='openModal'>打开模态框</ms-button>
            </div>
        </div>
        <hr>
        <div class="ms-layout">
            <h4>全局文件上传组件</h4>
            <div class="ms-layout ms-layout-row">
                <ms-upload :fileUrl="'http://mingsoft/upload/'" :puRealName="'铭飞科技'" :id="'upload'" :tips="'这里只能写10个字2332'"></ms-upload>
            </div>
        </div>
        <hr>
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

            },
            // 打开模态框
            openModal:function(){
                $('#test_modal').modal()
            },
            // 模态框保存
            modalSave:function(){
                this.$refs.alert.alertShow('success', '你点了保存按钮');
            },
            // 模态框取消事件
            modalCancel:function(){
                this.$refs.alert.alertShow('success',  '你点了取消按钮');
            }
        },
    })
</script>