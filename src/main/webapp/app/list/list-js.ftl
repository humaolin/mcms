<!-- 通过JavaScript生成列表 -->
<!--引入头部-->
<!--#include virtual="../include/head-file.ftl" -->
<table id="ms-table"></table>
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