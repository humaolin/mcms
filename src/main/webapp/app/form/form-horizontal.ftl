<!-- 水平并列风格表单 -->
<!DOCTYPE html>
<html lang="zh-CN">

<head>
    <!--引入头部-->
    <!--#include virtual="../include/head-file.ftl" -->
    <!-- 表单页面 -->
    <link href="../css/form.css" rel="stylesheet" type="text/css">
</head>

<body>
    <div class='ms-layout' id="ms-form-horizontal">
        <div class="ms-layout-top ms-admin-nav-btn">
            <ms-button type='add' @btn-click='save'>新增</ms-button>
            <ms-button type='del' @btn-click='del'>删除</ms-button>
            <div class="ms-layout ms-layout-row ms-layout-right-side">
                <ms-button type='shrink' @btn-click='shrink'>收缩</ms-button>
                <ms-button type='refresh' @btn-click='refresh'>刷新</ms-button>
                <ms-button type='repeat' @btn-click='repeat'>重置</ms-button>
                <ms-button type='back' @btn-click='back'>返回</ms-button>
                <ms-button type='more' @btn-click='more'>更多</ms-button>
                <ms-button type='pic' @btn-click='pic'>上传图片</ms-button>
            </div>
        </div>
        <form id='ms-form' class="ms-layout ms-admin-container">
            <div class="row">
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">单行文本：</label>
                    <div class="col-sm-9">
                        <input class="form-control input-sm" placeholder="请输入文本" name="projectName"
                            data-bv-stringlength="true" required data-bv-notempty-message="文本" data-bv-stringlength-max="30"
                            data-bv-stringlength-message="文本长度不得超过30" />
                    </div>
                </div>
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">数字框：</label>
                    <div class="col-sm-9">
                        <input class="form-control input-sm" placeholder="请输入数字" pattern="^[0-9]{3}$"
                            data-bv-stringlength="true" required data-bv-notempty-message="排序名称"
                            data-bv-stringlength-max="3" data-bv-stringlength-message="排序长度不得超过3" type="number" />
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">密码框：</label>
                    <div class="col-sm-9">
                        <input class="form-control input-sm" type="password" />
                    </div>
                </div>
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">禁用框：</label>
                    <div class="col-sm-9">
                        <input class="form-control input-sm" disabled='disabled' />
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">只读框：</label>
                    <div class="col-sm-9">
                        <input class="form-control input-sm" readonly='readonly' />
                    </div>
                </div>
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">单选框：</label>
                    <div class="col-sm-9">
                        <label class="radio-inline"><input type="radio" checked value="man" name='sex'>男</label>
                        <label class="radio-inline"><input type="radio" value="woman" name='sex'> 女</label>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">开始时间：</label>
                    <div class="col-sm-9">
                        <input class="form-control input-sm" name="ms-bootstrap-datepicker" placeholder="请选择时间" type="text"
                            readonly>
                    </div>
                </div>
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">结束时间：</label>
                    <div class="col-sm-9">
                        <input class="form-control input-sm" name="ms-bootstrap-datepicker" placeholder="请选择时间" type="text"
                            readonly>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">Select2：</label>
                    <div class="col-sm-9">
                        <select class="form-control input-sm" name="ms-select2" required>
                            <option v-for='(option,index) of msForm.msSelect2Lists' :key='index' :value='option.value'
                                v-text='option.value'></option>
                        </select>
                    </div>
                </div>
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">普通下拉框：</label>
                    <div class="col-sm-9">
                        <select class="form-control input-sm">
                            <option>铭飞科技</option>
                            <option>铭飞科技内容管理系统4.7.0</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="form-group col-sm-6">
                    <label class="col-sm-3 control-label ms-admin-label">复选框：</label>
                    <div class="col-sm-9">
                        <label class="checkbox-inline"><input type="checkbox" />苹果</label>
                        <label class="checkbox-inline"><input type="checkbox" />香蕉</label>
                        <label class="checkbox-inline"><input type="checkbox" />西瓜</label>
                        <label class="checkbox-inline"><input type="checkbox" />栗子</label>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="form-group col-sm-12 ms-form-single-row">
                    <label class="col-sm-2 control-label ms-admin-label">文本域：</label>
                    <div class="col-sm-10">
                        <textarea class="form-control input-sm"></textarea>
                    </div>
                </div>
            </div>
        </form>
    </div>
</body>

</html>
<script>
    var msFormVue = new Vue({
        el: "#ms-form-horizontal",
        data: {
            msForm: {
                msSelect2Lists: [{
                        value: '铭飞科技'
                    },
                    {
                        value: '铭飞cms4.7.0'
                    }
                ],
            },
        },
        methods: {},
        mounted: function () {
            // 实例化表单验证
            $('#ms-form').bootstrapValidator({

            })
            //实例化时间控件bootstrap-datepicker 同时配置中文显示 
            $("[name='ms-bootstrap-datepicker']").datepicker({
                language: 'zh-CN',
                autoclose: true, //点击日期之后，立即关闭
                format: 'yyyy-mm-dd'
            })
            // 初始化select2
            $("[name='ms-select2']").select2({
                placeholder: '请选择',
                language: 'zh-CN', //中文显示
                width: '100%',
            })
        }
    })
</script>