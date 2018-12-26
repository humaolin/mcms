<!--引入头部-->
<!--#include virtual="include/head-file.ftl" -->
<!-- 表单页面 -->
<link href="css/form.css" rel="stylesheet" type="text/css">
<div class='ms-form'>
    <form id='ms-form'>
        <div class="row">
            <div class="form-group col-sm-6">
                <label class="col-sm-3 control-label">商品名称：</label>
                <div class="col-sm-9">
                    <input class="form-control input-sm" placeholder="请输入商品名称" name="projectName"
                    data-bv-stringlength="true" required data-bv-notempty-message="商品名称" data-bv-stringlength-max="30"
                    data-bv-stringlength-message="商品名称长度不得超过30" />
                </div>
            </div>
            <div class="form-group col-sm-6">
                <label class="col-sm-3 control-label">排序：</label>
                <div class="col-sm-9">
                    <input class="form-control input-sm" placeholder="请输入排序" pattern="^[0-9]{3}$"
                    data-bv-stringlength="true" required data-bv-notempty-message="排序名称" data-bv-stringlength-max="3"
                    data-bv-stringlength-message="排序长度不得超过3"/>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="form-group col-sm-6">
                <label class="col-sm-3 control-label">所属栏目：</label>
                <div class="col-sm-9">
                    <input class="form-control input-sm" />
                </div>
            </div>
            <div class="form-group col-sm-6">
                <label class="col-sm-3 control-label">现价：</label>
                <div class="col-sm-9">
                    <input class="form-control input-sm" />
                </div>
            </div>
        </div>
        <div class="row">
            <div class="form-group col-sm-6">
                <label class="col-sm-3 control-label">品牌：</label>
                <div class="col-sm-9">
                    <input class="form-control input-sm" />
                </div>
            </div>
            <div class="form-group col-sm-6">
                <label class="col-sm-3 control-label">原价：</label>
                <div class="col-sm-9">
                    <input class="form-control input-sm" />
                </div>
            </div>
        </div>
        <div class="row">
            <div class="form-group col-sm-6">
                <label class="col-sm-3 control-label">编码：</label>
                <div class="col-sm-9">
                    <input class="form-control input-sm" />
                </div>
            </div>
            <div class="form-group col-sm-6">
                <label class="col-sm-3 control-label">库存：</label>
                <div class="col-sm-9">
                    <input class="form-control input-sm" />
                </div>
            </div>
        </div>
        <div class="row">
            <div class="form-group col-sm-12 ms-single-row">
                <label class="col-sm-2 control-label">商品详情：</label>
                <div class="col-sm-10">
                    <textarea class="form-control input-sm"></textarea>
                </div>
            </div>
        </div>
    </form>
    <!-- <div class="ms-form-footer">
        <button class="btn btn-default" @click="msFormcancel()">取消</button>
        <button class="btn btn-primary" @click="msFormSaveOrUpdate()">保存</button>
	</div> -->
</div>
<script>
    var msFormVue = new Vue({
        el: ".ms-form",
        data: {
            msForm: {
               
            },
        },
        methods:{
            // 取消
            msFormcancel:function(){

            },
            // 保存或更新
            msFormSaveOrUpdate:function(){

            }
        },
        mounted:function(){
            $('#ms-form').bootstrapValidator({

            })
        }
    })
</script>