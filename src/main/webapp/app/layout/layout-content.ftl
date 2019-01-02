<!-- 内容布局 -->
<!DOCTYPE html>
<html lang="zh-CN">

<head>
    <title></title>
    <!-- 引入头部 -->
    <!--#include virtual="../include/head-file.ftl" -->
    <link href="../css/layout.css" rel="stylesheet" type="text/css">
    <link href="../css/admin.css" rel="stylesheet" type="text/css">
</head>

<body>
    <div class="ms-layout ms-layout-row" id='app'>
        <!-- 侧边 -->
        <div class="ms-layout-left ms-admin-left">
            左右布局
        </div>
        <div class="ms-layout-right">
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
            <div class="ms-layout-top ms-admin-shrinkage">
                <form class="ms-layout">
                    <div class="row ms-admin-row">
                        <div class="form-group col-sm-5">
                            <label class="col-sm-4 control-label ms-admin-label">文章属性</label>
                            <div class="col-sm-8">
                                <input class="form-control input-sm" placeholder="请输入文本" />
                            </div>
                        </div>
                        <div class="form-group col-sm-5">
                            <label class="col-sm-4 control-label ms-admin-label">文章标题</label>
                            <div class="col-sm-8">
                                <input class="form-control input-sm" placeholder="请输入数字" />
                            </div>
                        </div>
                        <div class="form-group ms-admin-shrinkage-btn">
                            <ms-button type='serach' click='msLayoutVue.save' theme='primary'>查询</ms-button>
                            <ms-button type='repeat' click='msLayoutVue.del' theme='default'>重置</ms-button>
                        </div>
                    </div>
                </form>
            </div>

            <div class="ms-layout">
                <iframe :src="url" class="ms-admin-iframe"></iframe>
            </div>
        </div>
    </div>
</body>
</html>
<script>
    var msLayoutVue = new Vue({
        el: "#app",
        data: {
            url: '../table/table-tree.ftl'//这个应用时替换地址
        },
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
        },
    })
</script>