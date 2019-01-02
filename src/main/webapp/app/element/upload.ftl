<!-- 文件上传组件 -->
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
        <h4>全局文件上传组件</h4>
        <hr>
        <div class="ms-layout ms-layout-row">
            <ms-upload :fileUrl="'http://mingsoft/upload/'" :puRealName="'铭飞科技'" :id="'upload'" :tips="'这里只能写10个字23'"></ms-upload>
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
                ms.admin.alert(type, '这是一个' + type + "提示框，2s后自动消失");
            },
        },
    })
</script>