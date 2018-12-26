<!-- 通过html属性生成列表 -->
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <!--引入头部-->
    <!--#include virtual="../include/head-file.ftl" -->
</head>
<body>
    <!-- 直接通过表格结构，写静态数据 -->
    <table data-toggle="table">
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
                <td>2</td>
                <td>Item 2</td>
                <td>$2</td>
            </tr>
        </tbody>
    </table>
</body>
<script>
    
</script>
</html>