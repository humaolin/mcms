<!--全局提示框-->
<script type="text/x-template" id="ms-alert">
    <transition>
        <div class="alert" role="alert" v-show="isShow">
            <i :class="['iconfont',iconType]"></i>
           <span v-html='message'></span>
        </div>
   </transition>
</script>
<script type="text/javascript">
    Vue.component('ms-alert', {
        template: '#ms-alert',
        data() {
            return {
                isShow: false, //是否显示
                status: '',//显示弹窗的状态
                message: '',//显示的文字
            }
        },
        computed: {
            iconType: function () {
                let statusType = {
                    success: 'icon--', //成功
                    error: 'icon-cuowu1', //失败
                    warning: 'icon-zhuyi', //警示
                    info: 'icon-tishi', //帮助
                }
                return statusType[this.status]
            }
        },
        methods: {
            /**
            * status:String 弹窗状态
            * message: String 弹窗显示的内容
            **/
            alertShow: function (status, message) {
                var that = this;
                that.status = status;
                that.message = message
                that.isShow = true;
                setTimeout(function () {
                    that.isShow = false;
                }, 2000)
            }
        }
    })
</script>
<style>
    /* 全局提示框样式 */
    .alert {
        height: 40px;
        position: absolute;
        top: -46px;
        left: 50%;
        z-index: 99999 !important;
        transform: translateX(-50%);
        border-radius: 4px;
        box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.149019607843137);
        background-color: #fff !important;
        background-image: none;
        border-color: #e4e4e4;
        padding: 9px 20px;
        color: #333;
        font-size: 14px;
        display: flex;
        justify-content: space-around;
        /* display: none; */
    }

    .alert>i {
        width: 14px;
        height: 14px;
        margin-right: 10px;
        display: inline-block;
        position: relative;
        top: -1px;
    }

    /* 定义图标颜色 */
    /* 成功 */
    .icon-- {
        color: #5cb85c;
    }

    /* 警示 */
    .icon-zhuyi {
        color: #f0ad4e;
    }

    /* 失败 */
    .icon-cuowu1 {
        color: #d9534f;
    }

    /* 帮助 */
    .icon-tishi {
        color: #5bc0de;
    }

    /* 弹窗的过渡效果 */
    .v-enter-active {
        transition: all .3s ease;
    }

    .v-leave-active {
        transition: all .8s cubic-bezier(1.0, 0.5, 0.8, 1.0);
    }

    .v-enter,
    .v-leave-to {
        opacity: 0;
    }
</style>