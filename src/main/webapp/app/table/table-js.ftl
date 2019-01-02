<!-- 通过JavaScript生成列表 -->
<!DOCTYPE html>
<html lang="zh-CN">

<head>
    <!--引入头部-->
    <!--#include virtual="../include/head-file.ftl" -->
    <link href="../css/table.css" rel="stylesheet" type="text/css">
</head>

<body>
    <div class="ms-layout" id="table-js">
        <div class="ms-layout ms-layout-scroll ms-admin-container">
            <table id="ms-table"></table>
        </div>
    </div>
</body>

</html>
<script>
    var tableHtmlUrl = new Vue({
        el: '#table-js',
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