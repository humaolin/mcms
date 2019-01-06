<!DOCTYPE html>
<html>

<head>
    <title>表格</title>
    <!--#include virtual="include/head-file.ftl" -->
</head>

<body>
    <div id="app">
        <el-header class="ms-header" height="50px">
            <el-col :span="12">
                <el-button type="primary" icon="el-icon-edit" size="mini" @click="submitForm('ruleForm')">新增</el-button>
                <el-button type="danger" icon="el-icon-delete" size="mini" @click="resetForm('ruleForm')">删除</el-button>
            </el-col>
            <el-col :span="12" class="ms-tr">
                <el-button size="mini" icon="el-icon-back" plain>返回</el-button>
            </el-col>
        </el-header>
        <el-main class="ms-container">
            <el-table ref="multipleTable" :data="tableData3" tooltip-effect="dark" @selection-change="handleSelectionChange">
                <el-table-column type="selection" width="55"></el-table-column>
                <el-table-column label="日期" width="120"><template slot-scope="scope">{{ scope.row.date }}</template></el-table-column>
                <el-table-column label="姓名" width="120">
                    <template slot-scope="scope"><a :href="'from.ftl?id='+scope.row.name">{{ scope.row.name }}</a></span>
                    </template>
                </el-table-column>
                <el-table-column prop="address" label="地址" show-overflow-tooltip></el-table-column>
            </el-table>
            <el-pagination background layout="prev, pager, next" :total="total" class="ms-pagination" @current-change="page">
            </el-pagination>
        </el-main>
    </div>
</body>

</html>
<script>
var bVue = new Vue({
    el: '#app',
    data: {
        tableData3: [{
            date: '2016-05-03',
            name: '王小虎',
            address: '上海市普陀区金沙江路 1518 弄'
        }, {
            date: '2016-05-02',
            name: '王小虎',
            address: '上海市普陀区金沙江路 1518 弄'
        }, {
            date: '2016-05-04',
            name: '王小虎',
            address: '上海市普陀区金沙江路 1518 弄'
        }, {
            date: '2016-05-01',
            name: '王小虎',
            address: '上海市普陀区金沙江路 1518 弄'
        }, {
            date: '2016-05-08',
            name: '王小虎',
            address: '上海市普陀区金沙江路 1518 弄'
        }, {
            date: '2016-05-06',
            name: '王小虎',
            address: '上海市普陀区金沙江路 1518 弄'
        }, {
            date: '2016-05-07',
            name: '王小虎',
            address: '上海市普陀区金沙江路 1518 弄'
        }],
        multipleSelection: [],
        total: 100, //总记录数量
        pageNo: 1 //当前页码

    },
    methods: {
        //查询列表
        list: function() {
            //根据this.pageNo查询列表
        },
        //选中行，selection返回每一行选中行的对象
        handleSelectionChange: function(selection) {
            alert(JSON.stringify(selection));
        },
        //分页，pageNo新的页码
        page: function(pageNo) {
            this.pageNO = pageNo;
            this.list();

        }
    }
})
</script>