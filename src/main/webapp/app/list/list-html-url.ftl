<!-- 通过url获取列表数据 -->
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <!--引入头部-->
    <!--#include virtual="../include/head-file.ftl" -->
</head>
<body>
    <!-- 通过data-url属性去异步获取数据 -->
    <table data-toggle="table" data-url="list-html-url.json">
        <thead>
            <tr>
                <th data-field="id">Item ID</th>
                <th data-field="name">Item Name</th>
                <th data-field="price">Item Price</th>
            </tr>
        </thead>
    </table>
</body>
<script>
    
</script>
</html>