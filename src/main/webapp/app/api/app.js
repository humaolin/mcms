/**
 * 接口描述
 */
(function() {

    function method(data,func) {
        http.get(ms.base + "/organization/employee/list.do",data,{
			headers: {
				'Content-Type': 'application/x-www-form-urlencoded'
			}
		}).then(func, function(err){
                console.log(err)
            })
    }

    let app = {
    	method:method
	}
    //window.app = app;
}());