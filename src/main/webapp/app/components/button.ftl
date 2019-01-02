<!-- 按钮组件 -->
<script type="text/x-template" id="ms-button">
    <button :class="['btn','btn-sm',buttonType.class,{'ms-admin-btn-primary':!buttonType}]" @click='clickHandler'>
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
            }
        },
        computed:{
            buttonType:function(){
                var type = {
                    // 添加
                    add:{
                        icon:'glyphicon-plus',
                        class:'ms-admin-btn-primary'
                    },
                    // 搜索
                    serach:{
                        icon:'glyphicon-search',
                        class:'ms-admin-btn-primary'
                    },
                    // 删除
                    del:{
                        icon:'glyphicon-trash',
                        class:'btn-danger'
                    },
                    // 保存
                    save:{
                        icon:'glyphicon-floppy-save',
                        class:'btn-success'
                    },
                    // 收缩
                    shrink:{
                        icon:'glyphicon-menu-up',
                        class:'ms-admin-btn-default'
                    },
                    // 刷新
                    refresh:{
                        icon:'glyphicon-refresh',
                        class:'ms-admin-btn-default'
                    },
                    // 重置
                    repeat:{
                        icon:'glyphicon-repeat',
                        class:'ms-admin-btn-default'
                    },
                    // 返回
                    back:{
                        icon:'glyphicon-share-alt',
                        class:'ms-admin-btn-default'
                    },
                    // 更多
                    more:{
                        icon:'glyphicon-th',
                        class:'ms-admin-btn-default'
                    },
                    // 上传图片
                    pic:{
                        icon:'glyphicon-picture',
                        class:'ms-admin-btn-default'
                    },
                   
                }
                return type[this.type] || false
            }
        },
        methods: {
            clickHandler:function(){
                this.$emit('btn_click');
            }
        }
    })
</script>
<style>
    button{
        height: 30px;
    }
</style>