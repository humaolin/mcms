铭飞组件库使用说明
## 确保ms.ftl文件已经引入在headfile文件中

<!-- loading加载组件调用示例 -->
<ms-loading :ms_loading_show='true'></ms-loading>
    ms_loading_show: 是否显示组件   

<!-- button组件调用示例 -->
<ms-button :type='add' @clickHandler='saveHandler'></ms-button>
    type可选值：[add] [serach] [del] [save] [shrink] [refresh] [repeat] [back] [more] [pic]
    @clickHandler: 监听组件触发的emit事件  saveHandler点击按钮你想处理的事情

<!-- 全局提示组件 -->
<ms-alert ref='ms_alert'></ms-alert>
    status:[success] [error] [warning] [info]
    message:传递显示的文件，支持传递html
    使用方法：this.$refs.ms_alert.alertShow(status, message) //this是当前vue环境的vue实例


<!-- 全局弹窗 -->
<ms-modal :id='' :title='' :btn='' :submitType=''></ms-modal>
    id:弹窗的id属性
    title:弹窗标题 
    btn:yes显示底部按钮，no不显示
    @ok、@no:保存按钮调用父组件事件 ok => 保存的事件  no => 取消的事件
    submitType:弹窗按钮的显示文字，默认是 保存

<!-- 文件上传组件 -->
<ms-upload :fileUrl='' :puRealName='' :id='' :tips=''></ms-upload>
    fileUrl:文件上传保存的路径   必传       默认：‘’
    puRealName: 文件上传者姓名  必传       默认：admin
    id: 文件上传按钮控件ID      必传       默认：fileUpload
    tips: 文件上传按钮提示文本   非必传     默认：每次最多上传5个文件