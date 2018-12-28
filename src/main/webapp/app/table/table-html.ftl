<!-- 通过html属性生成列表 -->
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

</script>