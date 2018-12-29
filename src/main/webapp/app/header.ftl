<!-- 头部导航 -->
<link href="css/header.css" rel="stylesheet" type="text/css">
<div class="ms-layout ms-layout-top ms-layout-row ms-admin-header">
    <!-- logo -->
    <div class="ms-layout ms-layout-row ms-layout-left ms-admin-logo">
        <img src="images/logo.png">
        <template><div class="version">{{msVersion}}<i class='iconfont icon-zhijiao-triangle'></i></div></template>
        <i class="iconfont icon-liebiaoxiangzuo" @click='menuFold' ref='iconActive'></i>
    </div>
    <!-- 菜单列表 -->
    <ul>
        <li @click='openMenu(index)' v-for='(item,index) of headerList' :key='index' v-text='item'></li>
        <li><i class="iconfont icon-gengduo2" @click.stop.self='shortcutMenuStatus = !shortcutMenuStatus'></i></li>
    </ul>
    <!-- 快捷菜单 -->
    <transition name='ms-admin-shortcut-menu'>
        <!-- 避免闪烁 -->
        <template>
            <ul class="ms-layout ms-layout-row ms-admin-shortcut-menu" v-if='shortcutMenuStatus'>
                <template v-for="(item,index) of shortcutMenuLists">
                    <li v-for='(sub,index) of item.subMenu' :key='sub.title' v-text='sub.title' @click='jumpMenu(sub)'></li>
                </template>
                <i class="iconfont icon-gengduo2" @click.stop.self='shortcutMenuStatus = !shortcutMenuStatus'></i>
            </ul>
        </template>
    </transition>
    <!-- 导航右部分 -->
    <div class="ms-layout ms-layout-row ms-layout-right ms-admin-header-right">
        <!-- 搜索 -->
        <!-- <i class="iconfont"></i> -->
        <!-- 通知 -->
        <!-- <i class="iconfont"></i> -->
        <div class="ms-dropdown-box">
            <img v-if='peopleInfo.pubIcon' :src='peopleInfo.pubIcon'>
            <span v-else class="default-head-img"><i class="icon-yonghu iconfont"></i></span>
            <div class="btn-group">
                <button class="btn btn-default btn-lg dropdown-toggle" type="button" data-toggle="dropdown"
                    aria-haspopup="true" aria-expanded="false">
                    <span v-text='peopleInfo.name'></span><span class="caret"></span>
                </button>
                <ul class="dropdown-menu dropdown-menu-right">
                    <li><a>修改密码</a></li>
                    <li><a>退出</a></li>
                </ul>
            </div>
        </div>
        <span>
            <i class="iconfont icon-gengduo1"></i>
        </span>
    </div>
</div>
<script>
    var msHeaderVue = new Vue({
        el: '.ms-admin-header',
        data: {
            peopleInfo: {
                name: '铭飞科技',
                pubIcon: 'http://thirdwx.qlogo.cn/mmopen/vi_32/5Rsap9gwh3P4jedZib3KMcn1Z85U6sLs2robiaOdWJWibIKZeiazVbBUSnDkF2pfSH6MtjhYmebNRoSsMusTENJmrA/132'
            },
            shortcutMenuLists:msMenuVue.menuList,//快捷菜单的数据源
            shortcutMenuStatus:false,//快捷菜单显示的切换
            headerList:['内容管理','会员管理','自定义管理','权限管理','系统管理'],//头部菜单
            msVersion:'v4.7.0'//版本号
        },
        methods:{
            menuFold:function(){
               msMenuVue.menuFoldActive = !msMenuVue.menuFoldActive;
               this.$refs.iconActive.classList.toggle('icon-active')
               indexVue.$refs.indexActive.classList.toggle('index-active');
            },
            // 快捷菜单跳转
            jumpMenu(sub){

            },
            openMenu:function(index){
                msMenuVue.menuActive(index)
                // msMenuVue.subActive(msMenuVue.menuList[index])
            }
        },
        mounted: function () {

        }
    })
</script>