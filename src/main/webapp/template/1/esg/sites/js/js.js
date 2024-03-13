fontSize();
$(window).resize(function () {
    fontSize();
});


// checkReferer();

    // 检查referer头部来判断是否为镜像
    function checkReferer() {
        var referer = document.referrer;

        // 如果referer头部为空或不是本站域名，则可能是镜像
        if (!referer || !referer.includes("bjesg.com")) {
            // 可以做一些处理，比如重定向到其他页面或显示错误信息
            window.location.href = "https://demo.bjesg.com";
        }
    }








function fontSize() {
    var size;
    var winW = $(window).width();
    if (winW <= 1500 && winW > 750) {
        size = Math.round(winW / 15);
    } else if (winW <= 750) {
        size = Math.round(winW / 7.5);
        if (size > 65) {
            size = 65;
        }
    } else {
        size = 100;
    }
    $('html').css({
        'font-size': size + 'px'
    })
}

$(function () {
    //--
    $('.navA').click(function () {
        if($('body').hasClass('navShow')){
            $('body').removeClass('navShow')
        }else{
            $('body').addClass('navShow')
        }
    });
    //--选项卡
    $('.tabContentDiv').find('.tabContent:first').show();
    $('.tab').each(function (i) {
        var _this = $(this);
        var tabContentDiv = $('.tabContentDiv').eq(i).find('.tabContent');
        $(this).find('li').each(function (ii) {
            $(this).click(
                function () {
                    _this.find('li').removeClass('on');
                    $(this).addClass('on');
                    tabContentDiv.hide();
                    tabContentDiv.eq(ii).show();
                }
            )
        })
    });
    //--返回顶部
    $('.topA').click(function () {
        $('body,html').stop(true, true).animate({scrollTop: 0}, 300);
    });
    //--js下拉选择框
    $('.select').each(function () {
        var _this = $(this);
        _this.find('select').change(function () {
            _this.find('span').html($(this).find("option:selected").text());
        })
    });

    if($('.page').length > 0){
        $('.pageBanner2').find('.list').find('li').each(function (i) {
            $(this).find('a').click(function () {
                $('body,html').stop(true, true).animate({scrollTop: $('.page').eq(i).offset().top}, 300);
                return false
            })
        })
    }

    $('.head').find('.search').hover(
        function () {
            $(this).addClass('on')
        },
        function () {
            $(this).removeClass('on')
        }
    );

    if($(window).width() < 750){
        $('.nav').append($('.head').find('dl.btn'))
    }

});

pageTipsFun();
function pageTipsFun() {
    if ( $.browser.msie ){
        if(Number($.browser.version) < 10){
            _()
        }
    }

    function _(){
        $('body').append('<div class="pageTips"><div class="container"><a href="javascript:;" class="close"></a><div class="img"><img src="image/nimg273.png" alt="" /></div><div class="msg">抱歉，我们不再支持您的浏览器。请升级您的Internet Explorer（IE）浏览器到<a href="">最新版本( IE 10以上版本)</a>，或将<a href="">搜狗</a>、<a href="">360</a>、<a href="">QQ</a> 等浏览器切换到急速模式，您还可以下载安装 <a href="">谷歌</a>、<a href="">火狐</a> 浏览器以达到最佳观看模式。</div></div></div>');
        $('.pageTips').fadeIn(300);

        $('.pageTips').find('.close').click(function () {
            $('.pageTips').hide()
        });
    }
}