<!-- 菜单组件 -->
<!-- 没做完这个 -->
<script type="text/x-template" id="ms-menu">
    <li>
        <div class="main-menu">
            <i :class="['iconfont',icon]"></i>
            <span v-text='title'></span>
            <i class="iconfont icon-xia"></i>
        </div>
        <ul v-if='sub_menu.length'>
            <li v-for='(sub,index) of sub_menu' :key='index' v-text='sub.title' @click.self.stop='subActive(sub)'></li>
        </ul>
    </li>
  </script>
<script>
    Vue.component('ms-menu', {
        template: '#ms-menu',
        props: {
            icon: {
                require: false,
                default: 'icon-bianji'
            },
            title:{
                require:false,
                default:'默认菜单'
            },
            sub_menu:{
                type:Array,
                require:false
            }
        },
        computed: {

        },
        methods: {

        }
    })
</script>
<style>
ul,
ul {
  margin: 0;
  padding-top: 16px;
}
ul > li,
ul > li {
  min-height: 40px;
  display: inline-block;
  display: flex;
  justify-content: center;
  flex-direction: column;
  align-items: center;
}
ul > li .main-menu,
ul > li .main-menu {
  width: 100%;
  height: 40px;
  display: flex;
  justify-content: flex-start;
  align-items: center;
  padding: 0 20px;
}
ul > li .main-menu > span,
ul > li .main-menu > span {
  margin-left: 16px;
  line-height: 1;
}
ul > li .main-menu > i,
ul > li .main-menu > i {
  font-size: 15px;
  color: #999;
  font-weight: initial;
}
ul > li .main-menu .icon-zhongdianzhibiaozidingyi,
ul > li .main-menu .icon-zhongdianzhibiaozidingyi {
  font-size: 12px;
  color: #999;
  font-weight: initial;
}
ul > li .main-menu > i:nth-of-type(2),
ul > li .main-menu > i:nth-of-type(2) {
  display: inline-block;
  margin-left: auto;
}
ul > li .main-menu .active,
ul > li .main-menu .active {
  transform: rotate(180deg);
}
ul > li .main-menu:hover,
ul > li .main-menu:hover {
  cursor: pointer;
  color: #0099ff;
}
ul > li > ul,
ul > li > ul {
  display: none;
  width: 100%;
  height: auto;
}
ul > li > ul > li,
ul > li > ul > li {
  padding: 0 20px 0 50px;
  width: 100%;
  height: 40px;
  text-align: left;
  line-height: 40px;
}
ul > li > ul > li:hover,
ul > li > ul > li:hover {
  cursor: pointer;
  color: #0099ff;
}
ul > li > ul .sub-item-active,
ul > li > ul .sub-item-active {
  border-left: 2px solid #0099ff;
  background: #fff;
  color: #0099ff;
}
ul > li .sub-active,
ul > li .sub-active {
  display: block;
  background: #f2f2f2;
}
.ms-menu-fold {
  width: 60px;
  height: calc(100% - 50px);
}
ul > li {
  position: relative;
}
ul > li .main-menu span,
ul > li .main-menu .icon-xia {
  display: none !important;
}
ul > li .main-menu-active {
  border: 1px solid #ddd;
  border-left: none;
  border-right: none;
  background: #fff;
  position: relative;
  right: -1px;
  z-index: 2;
}
ul > li > ul {
  position: absolute;
  background: #fff;
  border: 1px solid #ddd;
  width: 160px;
  height: auto;
  left: 59px;
  top: 0px;
  z-index: 5;
}
ul > li > ul > li:hover {
  font-size: 14px;
  color: #333;
  font-weight: bold;
  background: #fafafa;
}
ul > li > ul .sub-item-active {
  border-left: none;
  background: #fafafa;
  color: #0099ff;
  font-size: 14px;
  color: #333;
  font-weight: bold;
}
ul > li .sub-active {
  background: #fff !important;
  box-shadow: 2px 3px 5px 0.1px rgba(0, 0, 0, 0.1);
}

</style>