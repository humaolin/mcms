/**
 * 解决ifream弹窗问题,直接使用选择器调用
 */
;
(function($, window, document, undefined) {
    $.fn.openModal = function() {
        
        //优先id选择器
        var el = this.attr("id");
        if (el != undefined) {
            el = "#" + el;
        } else {
            alert("请设置模态框的id属性");
            return;
        }
        var topBody = $(top.document.body);
        // 将模态框的代码添加到顶层页面里面
        //topBody.append($(parentEl).html());
        topBody.append($(el).prop("outerHTML"));
        // 打开父页面的modal框
        window.top.$(el).modal();
        // 阻止模态框的多次弹出
        window.top.$(el).on('hidden.bs.modal', function() {
            if ($(el, top.document) != null) {
                $(el, top.document).remove();
            }
            return;
        });
    }
})(jQuery, window, document);

/**
 * 获取page窗体对象
 */
function topIframe() {
	return window.top;
}
function pageIframe() {
	return topIframe().pageVue.$refs.pageIframe.contentWindow.msModalVue
}


(function(window) {
    var bootstrap = {
        /**
         * 在顶层主界面弹窗显示url内容
         * @param  {[string]} url  [资源文件地址]
         * @param  {[function]} func [弹窗显示后调用的方法]
         * @return {[type]}      [description]
         */
        openModal:function(url, func) {

            var modalId = "modal-"+new Date().getTime();
            // 为角色管理模态框加宽
            window.top.$("body").append('<div class="modal fade" tabindex="-1" role="dialog" id="'+modalId+'"><div class="modal-dialog" role="document"><div class="modal-content"></div></div></div>');

            count = 0
            var modal = window.top.$("#"+modalId);
            modal.find('.modal-content').load(url + "?t=" + new Date().getTime(), function() {
                modal.modal();
            });

            modal.on('show.bs.modal', function(e) {
                if (++count == 1) { //防止多次调用，boostrap的modalbug
                    var form = modal.find('form');
                    if (form.length > 0) {
                        form[0].reset();
                        var bootstrapValidator = form.data('bootstrapValidator');
                        if (bootstrapValidator != undefined) {
                            bootstrapValidator.resetForm(true);
                        }
                    }

                    if (func != undefined) {
                        eval(func());
                    }
                }

            })

            modal.on('hidden.bs.modal', function(e) {
                window.top.$("#"+modalId).remove();
            })
        },

        /**
         * 关闭对应 openModal打开的弹窗
         */
        closeModal:function(){
            window.top.$(".modal").modal("hide");
        }
    }
    if (typeof ms != "object") {
        window.ms = {};
    }
    window.ms.bootstrap = bootstrap;
})(window);

// alert全局提示框
(function(window){
    function alert (type,message){
        return window.top.pageVue.$refs.alert.alertShow(type,message);
    }
    var admin = {
        alert:alert
    }
    window.ms.admin = admin
})(window)
