<!-- 按钮组件 -->
<script type="text/x-template" id="ms-button">
    <button :class="['btn','btn-sm',buttonType.class,themeBtn]" @click='clickHandler'>
        <span :class="['glyphicon',buttonType.icon]" v-if='buttonType'></span>
        &nbsp;<slot></slot>
    </button>
  </script>
<script>
    Vue.component('ms-button', {
        template: '#ms-button',
        props:{
            type:{
                require:true,
                default:''
            },
        },
        data:function(){
            return {
                themeBtn:''
            }
        },
        computed:{
            buttonType:function(){
                var type = {
                    // 添加
                    add:{
                        icon:'glyphicon-plus',
                    },
                    // 搜索
                    serach:{
                        icon:'glyphicon-search',
                    },
                    // 删除
                    del:{
                        icon:'glyphicon-trash',
                    },
                    // 保存
                    save:{
                        icon:'glyphicon-floppy-save',
                    },
                    // 收缩
                    shrink:{
                        icon:'glyphicon-menu-up',
                    },
                    // 刷新
                    refresh:{
                        icon:'glyphicon-refresh',
                    },
                    // 重置
                    repeat:{
                        icon:'glyphicon-repeat',
                    },
                    // 返回
                    back:{
                        icon:'glyphicon-share-alt',
                    },
                    // 更多
                    more:{
                        icon:'glyphicon-th',
                    },
                    // 上传图片
                    pic:{
                        icon:'glyphicon-picture',
                    },
                   
                }
                return type[this.type] || false
            },
        },
        methods: {
            // 向外触发事件，父组件通过@click进行监听
            clickHandler:function(){
                this.$emit('click');
            },
        },
        mounted:function(){
            // 获取组件上传递的theme属性的属性值
            for (var key in this.$attrs) {
                if (this.$attrs.hasOwnProperty(key)) {
                    if(key == 'theme'){
                        this.themeBtn = 'ms-admin-btn-' + this.$attrs[key]
                    }
                }
            }
        }
    })
</script>
<style>
    button{
        height: 30px;
    }
</style>