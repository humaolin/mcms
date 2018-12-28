<!DOCTYPE html>
<html lang="zh-CN">
<head>
	<title>布局演示</title>
	<!--#include virtual="../include/head-file.ftl" -->
</head>
<style type="text/css">
	div{border: 1px solid red;}
	body{
		height: 100vh;
	}
	.ms-layout,.ms-layout-container {
		display: flex;
        display: -webkit-flex;
        flex: 1;
		flex-direction: column;
		height: 100%;
	}
	
	.ms-layout-top,.ms-layout-bottom {
		height: 50px;
	}

	.ms-layout-left,.ms-layout-right {
		width: 300px
	}
	.ms-layout-row,.ms-layout-col {
		height: 100%;
	}
	.ms-layout-col {
		flex-direction: column;
		
	}

	.ms-layout-row {
		flex-direction: row;
		
	}


</style>
<body>
	<div class="ms-layout">
			<div class="ms-layout-top">
				顶部
			</div>
			<div class="ms-layout-container ms-layout-row">
				<div class="ms-layout-left">左边</div>
					<div class="ms-layout-container">
						<div class="ms-layout-top">
							顶部
						</div>
						<div class="ms-layout-container">内容</div>
						<div class="ms-layout-bottom">
							顶部
						</div>						
					</div>
				<div class="ms-layout-right">右边</div>
			</div>
			<div class="ms-layout-bottom">底部</div>
	</div>
</body>
</html>