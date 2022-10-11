$(function(){
	var $editForm = $("#sign-form");
    $editForm.Validform({
        tiptype:3,
	ignoreHidden:true
    });

    $(".enter-ad .enter").click(function() {
        $(".join_hui_weixin").show();
    });
    $(".weixin-bg").click(function(){
        $(".join_hui_weixin").hide();
    });

});