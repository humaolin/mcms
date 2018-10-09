/**
 * basic
 */

(function() {
	/**
	 * 更新文章点击数
	 * data:json格式参数
	 * func:成功回调
	 */
	function hit(data, func) {
        http.get(ms.base + "/basic/"+ data.basicId + "/hit.do", data
        		) .then(func, (err) => { 
                console.log(err);
            })
    }
    let basic = {
		hit:hit
	}

    window.ms.basic = basic;
}());