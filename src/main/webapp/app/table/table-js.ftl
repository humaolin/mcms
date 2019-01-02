<!-- 通过JavaScript生成列表 -->
<!DOCTYPE html>
<html lang="zh-CN">

<head>
    <!--引入头部-->
    <!--#include virtual="../include/head-file.ftl" -->
    <link href="../css/table.css" rel="stylesheet" type="text/css">
</head>

<body>
    <div class="ms-layout">
        <div class="ms-layout-top ms-admin-nav-btn">
            <ms-button type='add' @click='save' theme='primary'>新增</ms-button>
            <ms-button type='del' @click='del' theme='danger'>删除</ms-button>
            <div class="ms-layout ms-layout-row ms-layout-right-side">
                <ms-button type='shrink' @click='shrink' theme='default'>收缩</ms-button>
                <ms-button type='refresh' @click='refresh' theme='default'>刷新</ms-button>
                <ms-button type='repeat' @click='repeat' theme='default'>重置</ms-button>
                <ms-button type='back' @click='back' theme='default'>返回</ms-button>
                <ms-button type='more' @click='more' theme='default'>更多</ms-button>
                <ms-button type='pic' @click='pic' theme='default'>上传图片</ms-button>
            </div>
        </div>
        <div class="ms-layout ms-layout-scroll ms-admin-container">
            <table id="ms-table"></table>
        </div>
    </div>
</body>

</html>
<script>
    var tableHtmlUrl = new Vue({
        el: '.ms-layout',
        methods: {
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
        },
        mounted: function () {
            $('#ms-table').bootstrapTable({
                columns: [{
                    checkbox: true,
                    align: 'center'
                }, {
                    field: 'id',
                    title: '序号'
                }, {
                    field: 'name',
                    title: '项目名',
                    formatter: function (value, row, index) {
                        return "<a onclick=clickHandler(" + row + ")>" + value + "</a>"
                    }
                }, {
                    field: 'note',
                    title: '列表生成方式'
                }],
                data: [{
                    id: 1,
                    name: 'Item 1',
                    note: '通过JavaScript动态生成'
                }, {
                    id: 2,
                    name: 'Item 2',
                    note: '$2'
                }],
                //当用户选择某一行时触发
                onCheck: function (element, row) {

                }
            });
        }
    })
</script>