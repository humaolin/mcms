<!--引入头部-->
<!--#include virtual="include/head-file.ftl" -->
<!-- 表单 -->
<div id="ms-form" class="ms-form">
    <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">×</span></button>
        <h4 class="modal-title">后台表单</h4>
    </div>
    <div class="modal-body-padding">
        <form id="fieldForm" class="form-horizontal">
            <div class='row'>
                <div class="form-group col-sm-6">
                    <label class="col-sm-2 control-label">输入框</label>
                    <div class="col-sm-10">
                        <input class="form-control" />
                    </div>
                </div>
                <div class="form-group col-sm-6">
                    <label class="col-sm-2 control-label">只读框</label>
                    <div class="col-sm-10">
                        <input class="form-control" readonly />
                    </div>
                </div>
            </div>
            <div class='row'>
                <div class="form-group col-sm-6">
                    <label class="col-sm-2 control-label">禁用</label>
                    <div class="col-sm-10">
                        <input class="form-control" disabled />
                    </div>
                </div>
                <div class="form-group col-sm-6">
                    <label class="col-sm-2 control-label">选择框</label>
                    <div class="col-sm-10">
                        <select class="form-control ms-select2" name="ms-select2" id="ms-select2" required
                            data-bv-notempty-message="类型选择不能为空">
                            <option v-for='(option,index) of msSelect2Lists' :key='index' :value='option.value' v-text='option.value'></option>
                        </select>
                    </div>
                </div>
            </div>
            <div class='row'>
                <div class="form-group col-sm-6">
                    <label class="col-sm-2 control-label">日期</label>
                    <div class="col-sm-10">
                        <input placeholder="请选择时间" size="16" type="text" name="ms-bootstrap-datepicker" id="ms-bootstrap-datepicker" readonly class="form_datetime form-control">
                    </div>
                </div>
                <div class="form-group col-sm-6">
                    <label class="col-sm-2 control-label">多行输入</label>
                    <div class="col-sm-10">
                        <input class="form-control" name="tfName" placeholder="请输入" maxlength="50" required
                            data-bv-notempty-message="标签名不能为空" data-bv-stringlength="true" data-bv-stringlength-max="50"
                            data-bv-stringlength-message="标签名长度不得超过50" />
                    </div>
                </div>
            </div>
        </form>
    </div>
    <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">取消</button>
        <button type="button" class="btn btn-primary" @click=saveOrUpdate>提交</button>
    </div>
</div>

<script type="text/javascript">
    var msFormVue = new Vue({
        el: "#ms-form",
        data: {
            msForm: {
                id: 0,
                tableId: 0, // 关联表的编号
                tfName: "", //字段名称
                tfType: "", //类型 
                tfDefault: "", //默认值
                tfDescription: "", //描述 
                tfUnique: 0, // 0不唯一1唯一
                tfRequired: 0, //  0非必填1必填
                tfConfig: "", // json配置
                tfHelp: "", // 帮助信息
                tfSort: ""
            },
            msSelect2Lists: [{
                value: '铭飞科技'
            }, {
                value: '铭飞cms4.7.0'
            }],
            cmdType: "", //表类型
        },
        methods: {

        },
        mounted() {
            let that = this;
            // 实例化selec2
            $('#ms-select2').select2({
                placeholder: '请选择',
                language: 'zh-CN', //中文显示
                width: '100%',
            })
            //实例化时间控件bootstrap-datepicker 同时配置中文显示 
			$("[name='ms-bootstrap-datepicker']").datepicker({
					language: 'zh-CN',
					autoclose: true, //点击日期之后，立即关闭
					format: 'yyyy-mm-dd'
				})
        },
    });
</script>