/**
 * 城市
 */
(function() {
	/**
	 * 所有城市数据
	 * data:json格式参数
	 * func:成功回调
	 */
	function list(data, func) {
        http.post(ms.base + "/basic/city/list.do", data, {
			headers: {
				'Content-Type': 'application/x-www-form-urlencoded'
			}
		}) .then(func, (err) => { 
                console.log(err);
            })
    }
	/**
	 * 根据编号获取城市详细信息
	 * data:json格式参数
	 * func:成功回调
	 */
	function get(data, func) {
        http.get(ms.base + "/basic/city/get.do", data
        		) .then(func, (err) => { 
                console.log(err);
            })
    }
	/**
	 * 查询层级城市，数据类型可选为树形结构返回
	 * data:json格式参数
	 * func:成功回调
	 */
	function query(data, func) {
        http.get(ms.base + "/basic/city/query.do", data
        		) .then(func, (err) => { 
                console.log(err);
            })
    }
    let city = {
    		list:list,
    		get:get,
    		query:query
	}

    window.ms.basic.city = city;
}());