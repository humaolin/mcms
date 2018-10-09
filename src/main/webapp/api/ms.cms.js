/**
 * 搜索，根据搜索结果生成html页面
 */
(function() {
	/**
	 * 对文章进行搜索，推荐使用自定义搜索里面的代码生成
	 * data:json格式参数
	 * func:成功回调
	 */
	function search(data, func) {
        http.get(ms.base + "/cms/" + data.searchId + "/search.do", data, {
			headers: {
				'Content-Type': 'application/x-www-form-urlencoded'
			}
		}) .then(func, (err) => { 
                console.log(err);
            })
    }
    let cms = {
		search:search
	}

    window.ms.cms = cms;
}());