/**
 * 文章
 */
(function() {
	/**
	 * 文章列表信息
	 * data:json格式参数
	 * func:成功回调
	 */
	function list(data, func) {
        http.get(ms.base + "/mcms/article/list.do", data, {
			headers: {
				'Content-Type': 'application/x-www-form-urlencoded'
			}
		}) .then(func, (err) => { 
                console.log(err);
            })
    }
	/**
	 * 查看文章详细信息
	 * basicId:文章编号
	 * data:json格式参数
	 * func:成功回调
	 */
	function detail(basicId, func) {
        http.get(ms.base + "/mcms/article/"+ basicId + "/detail.do"
        		) .then(func, (err) => { 
                console.log(err);
            })
    }
    let article = {
		list:list,
		detail:detail
	}
    window.ms.mcms = mcms;
    window.ms.mcms.article = article;
}());