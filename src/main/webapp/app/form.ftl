<!-- 新增文章表单 -->
<div id="article-add-form" class="article-add-form">
        <div class="modal-header">
            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">×</span></button>
            <h4 class="modal-title">推荐</h4>
        </div>
        <div class="modal-body-padding">
            <form id="fieldForm" class="form-horizontal">
                <div class="row">
                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label">类型</label>
                        <div class="col-sm-10">
                            <select class="form-control" name="tfType" id="tfType" required data-bv-notempty-message="类型选择不能为空">
                                <option value=""></option>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label"><span tabindex="0" class="glyphicon glyphicon-question-sign"
                                data-toggle="popover" role="button" data-trigger="focus" data-container="body"
                                data-placement="" title="" data-content="字段名称" data-original-title="提示"></span>标签名</label>
                        <div class="col-sm-10">
                            <input class="form-control" name="tfName" placeholder="请输入" v-model="fieldForm.tfName"
                                maxlength="50" required data-bv-notempty-message="标签名不能为空" data-bv-stringlength="true"
                                data-bv-stringlength-max="50" data-bv-stringlength-message="标签名长度不得超过50" />
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="form-group col-sm-12 field-sort">
                        <label class="col-sm-2 control-label"><span tabindex="0" class="glyphicon glyphicon-question-sign"
                                data-toggle="popover" role="button" data-trigger="focus" data-container="body"
                                data-placement="" title="" data-content="选择的数据展示排序" data-original-title="提示"></span>排序<span
                                class="tips">(选填)</span></label>
                        <div class="col-sm-10">
                            <input class="form-control" name="tfSort" placeholder="请输入" pattern="^\d{0,3}$"
                                data-bv-regexp-message="排序不得超过3个字符" v-model="fieldForm.tfSort" />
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
        var articleAddFormVue = new Vue({
            el: "#article-add-form",
            data: {
                fieldForm: {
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
                    tfSort:""
                },
                cmdType:"", //表类型
            },
            methods: {
                
            },
            mounted() {
                let that = this;
            },
        });
    </script>