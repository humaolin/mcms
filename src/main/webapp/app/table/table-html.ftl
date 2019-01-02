<!-- 通过html属性生成列表 -->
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
            <!-- 直接通过表格结构，写静态数据 -->
            <table data-toggle="table" id="ms-table">
                <!-- 表头 -->
                <thead>
                    <tr>
                        <th>Item ID</th>
                        <th>Item Name</th>
                        <th>Item Price</th>
                    </tr>
                </thead>
                <!-- 表格主体 -->
                <tbody>
                    <!-- 行 -->
                    <tr>
                        <!-- 单元格 -->
                        <td><a href="https://github.com/wenzhixin/bootstrap-table">bootstrap-table</a></td>
                        <td>Item 1</td>
                        <td>$1</td>
                    </tr>
                    <tr>
                        <td><a href="https://github.com/wenzhixin/bootstrap-table"></a>2</td>
                        <td>Item 2</td>
                        <td>$2</td>
                    </tr>
                    <tr>
                        <td><a href="https://github.com/wenzhixin/bootstrap-table"></a>2</td>
                        <td>Item 2</td>
                        <td>$2</td>
                    </tr>
                    <tr>
                        <td><a href="https://github.com/wenzhixin/bootstrap-table"></a>2</td>
                        <td>Item 2</td>
                        <td>$2</td>
                    </tr>
                    <tr>
                        <td><a href="https://github.com/wenzhixin/bootstrap-table"></a>2</td>
                        <td>Item 2</td>
                        <td>$2</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</body>

</html>
<script>
    var tableHtmlVue = new Vue({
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
        }
    })
</script>