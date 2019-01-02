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
        <h4>按钮 - 页面元素</h4>
        <hr>
        <p>主题按钮</p>
        <div>
            <ms-button theme='primary'>主题按钮</ms-button>
            <ms-button theme='success'>成功按钮</ms-button>
            <ms-button theme='danger'>失败按钮</ms-button>
            <ms-button theme='warning'>警示按钮</ms-button>
            <ms-button theme='info'>帮助提示按钮</ms-button>
            <ms-button theme='default'>默认按钮</ms-button>
        </div>
        <hr>
        <p>带图标按钮</p>
        <div>
            <ms-button theme="primary" type='add'>主题按钮</ms-button>
            <ms-button theme="success" type='save'>成功按钮</ms-button>
            <ms-button theme="danger" type='back'>失败按钮</ms-button>
            <ms-button theme="warning" type='pic'>警示按钮</ms-button>
            <ms-button theme="info" type='refresh'>帮助提示按钮</ms-button>
            <ms-button theme="default" type='refresh'>默认按钮</ms-button>
        </div>
        <hr>
        <p>头部按钮组</p>
        <div class="ms-layout-top ms-admin-nav-btn">
            <ms-button type='add' theme='primary'>新增</ms-button>
            <ms-button type='del' theme='danger'>删除</ms-button>
            <div class="ms-layout ms-layout-row ms-layout-right-side">
                <ms-button type='shrink' theme='default'>收缩</ms-button>
                <ms-button type='refresh' theme='default'>刷新</ms-button>
                <ms-button type='repeat' theme='default'>重置</ms-button>
                <ms-button type='back' theme='default'>返回</ms-button>
                <ms-button type='more' theme='default'>更多</ms-button>
                <ms-button type='pic' theme='default'>上传图片</ms-button>
            </div>
        </div>
        <hr>
        <p>绑定了事件的按钮</p>
        <div>
            <ms-button theme="primary" type='add' @click='alertShow'>主题按钮</ms-button>
            <ms-button theme="success" type='save' @click='alertShow'>成功按钮</ms-button>
            <ms-button theme="danger" type='back' @click='alertShow'>失败按钮</ms-button>
            <ms-button theme="warning" type='pic' @click='alertShow'>警示按钮</ms-button>
            <ms-button theme="info" type='refresh' @click='alertShow'>帮助提示按钮</ms-button>
            <ms-button theme="default" type='refresh' @click='alertShow'>默认按钮</ms-button>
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
            alertShow: function () {
                alert('你点了' + event.target.innerText)
            },
        },
    })
</script>