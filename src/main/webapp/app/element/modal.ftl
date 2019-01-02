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
                <ms-modal id='test_modal' click='window.top.contentWindow.msModalVue.modalSave' click='msModalVue.modalCancel' title='element/modal.ftl'>您是否需要删除选中的内容</ms-modal>
                <ms-button theme='success' @click='modal'>打开模态框</ms-button>
            </div>
        </div>
    </div>
</body>

</html>
<script>
    var msModalVue = new Vue({
        el: '#element',
        methods: {
            // 打开模态框
            modal: function () {
                $('#test_modal').openModal()
            },
            // 模态框保存
            modalSave: function () {
                ms.admin.alert('success', '你点了保存按钮');
            },
            // 模态框取消事件
            modalCancel: function () {
                ms.admin.alert('success', '你点了取消按钮');
            }
        },
    })
</script>