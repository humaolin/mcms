<!-- 通过JavaScript生成列表 -->
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <!--引入头部-->
    <!--#include virtual="../include/head-file.ftl" -->
    <link href="../css/table.css" rel="stylesheet" type="text/css">
</head>
<body>
    <div class="ms-flex-column-container">
        <div class="ms-bth-group">
            <button class="btn btn-sm ms-btn-primary"><span class="glyphicon glyphicon-plus"></span>&nbsp;新增</button>
            <button class="btn btn-sm btn-danger"><span class="glyphicon glyphicon-trash"></span>&nbsp;删除</button>
        </div>
        <div class="ms-container">
            <table id="ms-table"></table>
        </div>
    </div>
</body>
</html>
<script>
    $('#ms-table').bootstrapTable({
        columns: [{
            field: 'id',
            title: '序号'
        }, {
            field: 'name',
            title: '项目名'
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
        }]
    });
</script>