<!-- 下拉框组件 -->
<script type="text/x-template" id="ms-dropdown">
    <div class="ms-dropdown">
        <img v-if='src' :src='src'>
        <span v-else class="ms-default-head-img ms-layout-vertical-center"><i class="icon-yonghu iconfont"></i></span>
        <div class="dropdown">
            <button class="btn btn-default btn-lg dropdown-toggle" type="button" data-toggle="dropdown"
                aria-haspopup="true" aria-expanded="false">
                <span v-text='title'></span>
            </button>
            <ul class="dropdown-menu dropdown-menu-right">
                <li><a>修改密码</a></li>
                <li><a>退出</a></li>
            </ul>
        </div>
    </div>
</script>
<script>
    Vue.component('ms-dropdown', {
        template: '#ms-dropdown',
        props: {
            title:{
                require:true,
                default:'admin'
            },
            src:{
                require:true,
                default:''
            }
        },
        methods: {

        }
    })
</script>
<style>
.ms-dropdown {
  display: flex;
  display: -webkit-flex;
  justify-content: flex-start;
  align-items: center;
}
.ms-dropdown > img,
.ms-dropdown > .ms-default-head-img {
  border-radius: 50%;
  width: 24px;
  height: 24px;
}
.ms-dropdown .ms-default-head-img {
  background: #eee;
}
.ms-dropdown .ms-default-head-img > i {
  font-size: 14px;
  color: #fff;
  font-weight: normal;
}

.dropdown {
  height: 50px;
}
.dropdown button {
  background-color: transparent !important;
  border: none !important;
  box-shadow: none !important;
  padding-left: 8px !important;
  padding-right: 0px !important;
}
.dropdown button > span {
  font-size: 14px !important;
  color: #fff !important;
  font-weight: normal !important;
  text-shadow: none !important;
}
.dropdown .dropdown-menu {
  top: 48px;
  border-radius: 0 0 4px 4px;
  padding: 0;
}
.dropdown .dropdown-menu li > a {
  padding: 8px 20px;
  transition: all .3s;
}
.dropdown .dropdown-menu li > a:hover {
  background: #4aa6fc;
  color: #fff;
}
</style>