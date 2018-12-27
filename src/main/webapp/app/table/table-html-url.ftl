<!-- 通过url获取列表数据 -->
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
        <!-- 通过data-url属性去异步获取数据 -->
        <div class="ms-container">
            <table data-toggle="table" data-url="table-html-url.json">
                <thead>
                    <tr>
                        <th data-field="id">Item ID</th>
                        <th data-field="name">Item Name</th>
                        <th data-field="price">Item Price</th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</body>
</html>
<script>

</script>