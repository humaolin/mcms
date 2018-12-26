<!-- 通过url获取列表数据 -->
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <!--引入头部-->
    <!--#include virtual="../include/head-file.ftl" -->
    <link href="../css/list.css" rel="stylesheet" type="text/css">
</head>
<body>
    <!-- 通过data-url属性去异步获取数据 -->
    <div class="ms-container">
        <table data-toggle="table" data-url="list-html-url.json">
            <thead>
                <tr>
                    <th data-field="id">Item ID</th>
                    <th data-field="name">Item Name</th>
                    <th data-field="price">Item Price</th>
                </tr>
            </thead>
        </table>
    </div>
</body>
</html>
<script>

</script>