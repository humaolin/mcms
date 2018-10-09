/**
 * 分类
 */
(function() {
	/**
	 * 根据分类编号查找其父分类实体,如果父分类不存在则返回该分类实体
	 * data:json格式参数
	 * func:成功回调
	 */
	function getParentCategory(data, func) {
        http.get(ms.base +"/category/" + data.categoryId +  "/getParentCategory.do", data
        		) .then(func, (err) => { 
                console.log(err);
            })
    }
	/**
	 * 查询子集栏目，目前支持该子集的栏目查询，不支持第三级栏目的查询
	 * data:json格式参数
	 * func:成功回调
	 */
	function queryChildren(data, func) {
        http.get(ms.base +"/category/" + data.categoryId +  "/queryChildren.do", data
        		) .then(func, (err) => { 
                console.log(err);
            })
    }
	
    let category = {
		getParentCategory:getParentCategory,
		queryChildren:queryChildren
	}

    window.ms.category = category;
}());