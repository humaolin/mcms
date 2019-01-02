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
        <p>主题按钮</p>
        <div>
            <ms-button theme='primary'>主题按钮</ms-button>
            <ms-button theme='success'>成功按钮</ms-button>
            <ms-button theme='danger'>失败按钮</ms-button>
            <ms-button theme='warning'>警示按钮</ms-button>
            <ms-button theme='info'>帮助提示按钮</ms-button>
            <ms-button theme='default'>默认按钮</ms-button>
        </div>
        <p>
            <table id="ms-table-theme"></table>
        </p>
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
        <p>
            <table id="ms-table-type"></table>
        </p>
        <hr>

    </div>
</body>

</html>
<script>
    new Vue({
        el: '#element',
        data: {

        },
        methods: {

        },
        mounted: function () {
            $('#ms-table-theme').bootstrapTable({
                columns: [{
                    field: 'type',
                    title: '按钮主题',
                    algin: 'center'
                }, {
                    field: 'typeParm',
                    title: '参数',
                    algin: 'center'
                }, {
                    field: 'example',
                    title: '调用示例',
                    algin: 'center'
                }],
                data: [{
                    type: '主题色',
                    typeParm: 'primary',
                    example: "theme='primary'"
                },{
                    type: '成功',
                    typeParm: 'success',
                    example: "theme='success'"
                },{
                    type: '失败',
                    typeParm: 'danger',
                    example: "theme='danger'"
                },{
                    type: '警告',
                    typeParm: 'warning',
                    example: "theme='warning'"
                },{
                    type: '帮助提示',
                    typeParm: 'info',
                    example: "theme='info'"
                },{
                    type: '默认',
                    typeParm: 'default',
                    example: "theme='default'"
                }],
            });
            $('#ms-table-type').bootstrapTable({
                columns: [{
                    field: 'type',
                    title: '图标类型',
                    algin: 'center'
                }, {
                    field: 'typeParm',
                    title: 'type参数',
                    algin: 'center'
                }, {
                    field: 'example',
                    title: '调用示例',
                    algin: 'center'
                }],
                data: [{
                    type: '新增',
                    typeParm: 'add',
                    example: "type='add'"
                },{
                    type: '上传图片',
                    typeParm: 'pic',
                    example: "type='pic'"
                },{
                    type: '更多',
                    typeParm: 'more',
                    example: "type='more'"
                },{
                    type: '返回',
                    typeParm: 'back',
                    example: "type='back'"
                },{
                    type: '重置',
                    typeParm: 'repeat',
                    example: "type='repeat'"
                },{
                    type: '刷新',
                    typeParm: 'refresh',
                    example: "type='refresh'"
                },{
                    type: '收缩',
                    typeParm: 'shrink',
                    example: "type='shrink'"
                },{
                    type: '保存',
                    typeParm: 'save',
                    example: "type='save'"
                },{
                    type: '删除',
                    typeParm: 'del',
                    example: "type='del'"
                },{
                    type: '保存',
                    typeParm: 'save',
                    example: "type='save'"
                },{
                    type: '搜索',
                    typeParm: 'serach',
                    example: "type='serach'"
                }],
            });
        }
    })
</script>