<!-- 内容布局 -->
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <title></title>
    <!-- 引入头部 -->
    <!--#include virtual="../include/head-file.ftl" -->
    <link href="../css/layout.css" rel="stylesheet" type="text/css">
</head>
<body>
    <div class="ms-layout">
        <!-- 侧边 -->
        <div class="ms-aside">
            左右布局
        </div>
        <!-- 内容区 -->
        <div class="ms-main-content">
            <!-- 头部 -->
            <div class="ms-main-header">
                <!-- 头部按钮组 -->
                <div class="ms-btn-area">
                    <div class="ms-btn-group">
                        <button class="btn btn-sm btn-primary">添加</button>
                        <button class="btn btn-sm btn-danger">删除</button>
                    </div>
                    <div class="ms-btn-group">
                        <button class="btn btn-sm">收缩</button>
                        <button class="btn btn-sm">刷新</button>
                        <button class="btn btn-sm">重置</button>
                        <button class="btn btn-sm">返回</button>
                        <button class="btn btn-sm">更多</button>
                    </div>
                </div>
                <!-- 缩收区域 -->
                <div class="ms-shrinkage">
                    <form>
                        <div class="row ms-row">
                            <div class="form-group col-sm-5">
                                <label class="col-sm-4 control-label ms-label">文章属性</label>
                                <div class="col-sm-8">
                                    <input class="form-control input-sm" placeholder="请输入文本"/>
                                </div>
                            </div>
                            <div class="form-group col-sm-5">
                                <label class="col-sm-4 control-label ms-label">文章标题</label>
                                <div class="col-sm-8">
                                    <input class="form-control input-sm" placeholder="请输入数字"/>
                                </div>
                            </div>
                            <div class="form-group col-sm-2">
                                <button class="btn btn-sm btn-primary">查询</button>
                                <button class="btn btn-sm btn-danger">重置</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
            <!-- 列表 -->
            <div class="ms-container">
                <table id="ms-table"></table>
            </div>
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