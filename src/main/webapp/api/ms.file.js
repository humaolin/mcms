/**
 * 文件
 */
(function() {
	/**
	 * 上传文件
	 * data:json格式参数
	 * func:成功回调
	 */
	function upload(data, func) {
        http.post(ms.base + "/file/upload.do", data,{
			headers: {
				'Content-Type': 'multipart/form-data'
			}
		}) .then(func, (err) => { 
                console.log(err);
            })
    }
    let file = {
        upload:upload
	}

    window.ms.file = file;
}());