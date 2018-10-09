/**
 * 自定义模型绑定字段
 */
(function() {
	/**
	 * 获取栏目与自定义模型绑定的字段信息
	 * data:json格式参数
	 * func:成功回调
	 */
	function getEntity(data, func) {
        http.get(ms.base + "/field/" + data.columId + "/getEntity.do", data
        		) .then(func, (err) => { 
                console.log(err);
            })
    }
    let field = {
    	getEntity:getEntity
	}
    window.ms.field = field;
}());