<!-- 菜单组件 -->
<script type="text/x-template" id="ms-menu">
    <button :class="['btn','btn-sm',buttonType.class]" :onclick='click'>
        <span :class="['glyphicon',buttonType.icon]"></span>
        &nbsp;<slot></slot>
    </button>
  </script>
<script>
    Vue.component('ms-menu', {
        template: '#ms-menu',
        props:{
            type:{
                require:true,
                default:'add'
            },
            click:{
                require:true,
                default:"alert('请传递事件')"
            }
        },
        computed:{
           
        },
        methods: {
           
        }
    })
</script>