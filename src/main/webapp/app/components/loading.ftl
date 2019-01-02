<!-- 数据加载loading动画组件 -->
<script type="text/x-template" id="ms-loading">
    <div class="ms-loading" v-show='ms_loading_show'>
        <span class="loading-icon"></span>
    </div>
</script>
<script>
    Vue.component('ms-loading', {
        template: '#ms-loading',
        props: {
            ms_loading_show:{
                default:false,
                require:true
            }
        },
        methods: {

        }
    })
</script>
<style>
    .ms-loading {
        width: 100%;
        height: 100%;
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        margin: auto;
        z-index: 9999 !important;
        background: #fff;
    }
    @-o-keyframes msLoading {
        from {
            -webkit-transform: rotate(0deg);
        }
        to {
            -webkit-transform: rotate(360deg);
        }
    }
    @keyframes msLoading {
        from {
            -webkit-transform: rotate(0deg);
        }
        to {
            -webkit-transform: rotate(360deg);
        }
    }
    /* Firefox */
    @-moz-keyframes msLoading {
        from {
            -webkit-transform: rotate(0deg);
        }
        to {
            -webkit-transform: rotate(360deg);
        }
    }
     /* Safari 和 Chrome */
    @-webkit-keyframes msLoading{
        from {
            -webkit-transform: rotate(0deg);
        }
        to {
            -webkit-transform: rotate(360deg);
        }
    }
    /* Opera */
    @-o-keyframes msLoading{
        from {
            -webkit-transform: rotate(0deg);
        }

        to {
            -webkit-transform: rotate(360deg);
        }
    }

    /* loading图标 */
    .loading-icon {
        display: block;
        width: 80px;
        height: 80px;
        position: absolute;
        left: 0;
        top: 0;
        right: 0;
        bottom: 0;
        margin: auto;
        background: url('../images/icon-jiazai.png') no-repeat;
        background-size: cover;
        animation: msLoading 2s linear infinite;
        -moz-animation: msLoading 2s linear infinite;
        -webkit-animation: msLoading 2s linear infinite;
        -o-animation: msLoading 2s linear infinite;
    }
</style>