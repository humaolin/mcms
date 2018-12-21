## front-web

> 铭飞通用模版

```     
├── api					接口文件目录，如果没有可以直接删除apis，通常由后端项目决定
│   └── app.js          接口模板文件，一个模块对应一个js文件
├── images            	图片文件夹
│   └── data          	测试数据图片 
│	    └── pic.jpg  	可以删除
├── include           	跟个人数据有关的页面
│   ├── footer.htm      底部导航
│   ├── head-file.htm   引用资源文件头
│   └── header.htm      顶部导航
├── js                	业务js文件
├── less              
│   ├── base          	通用
│	│   ├── mixin.less 	混合样式（函数样式）
│	│   └── style.less  风格设置
│   └── app.less        应用通用样式
├── people           	跟个人数据有关的页面
│   ├── head-file.htm   头文件,由于SSI的约束，不能使用../相对方式读取文件，只能采用复制一份方式处理，基本与外部head-file.htm文件一致
│   └── index.htm       应用通用样式
├── plugins           	第三方插件
│   └── name   			以插件名称定义的文件夹名称
│	    └── plugin.js  	具体的插件库，如果存在多个版本，需增加版本文件夹 例如:plugs/jquery/1.19/jquery.min.js
└── index.htm         	模板页面

```