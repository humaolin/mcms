/**
 * 验证码
 */
(function() {
	/**
	 * 获取验证码
	 * data:json格式参数
	 * func:成功回调
	 */
	function code(func) {
        http.get(ms.base + "/code"
        		) .then(func, (err) => { 
                console.log(err);
            })
    }
    let ms = {
    	code:code
	}

    window.ms = ms;
}());