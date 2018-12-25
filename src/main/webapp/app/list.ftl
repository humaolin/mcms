<!--引入头部-->
<!--#include virtual="include/head-file.ftl" -->
<!-- 列表页面 -->
<link href="css/list.css" rel="stylesheet" type="text/css">
<div class="ms-list">
    <table id="ms-list-table" class="ms-table"></table>
</div>
<script>
    var msListVue = new Vue({
        el: "#ms-list",
        data: {

        },
        methods: {

        },
        mounted:function(){
            $('#ms-list-table').bootstrapTable({
            columns: [{
                field: 'taskTitle',
                title: '栏目名',
                align: 'center',
            }, {
                field: 'peopleId',
                title: '编制人',
                align: 'center',
                formatter: function(value, row) {
                    return '<span>' + row.puRealName + '</span>';
                },
            },{
                field: 'taskCost',
                title: '送审金额',
                align: 'center',
            },{
                field: 'taskStartDate',
                title: '开始时间',
                align: 'center',
            }, {
                field: 'taskEndDate',
                title: '结束时间',
                align: 'center',
            }, {
                field: 'taskStatus',
                title: '状态',
                formatter: function(value, row) {
                   
                }
            }, {
                field: 'operation',
                title: '操作',
                formatter: function(value, row) {

                }
            }],
        })
        }
    })
</script>