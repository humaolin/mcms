<!-- 头部导航 -->
<link href="css/header.css" rel="stylesheet" type="text/css">
<div class="ms-layout-top ms-admin-header">
    <!-- logo -->
    <div class="ms-layout ms-layout-row ms-admin-logo">
        <img src="images/logo.png">
        <span class="ms-admin-version"><span v-text='msVersion'></span><img src="images/version.png"></span>
        <!-- <i class="iconfont icon-liebiaoxiangzuo" @click='menuFold' ref='iconActive'></i> -->
    </div>
    <!-- 菜单列表 -->
    <ul>
        <li @click='openMenu(index)' v-for='(item,index) of headerList' :key='index' v-text='item.title'></li>
        <li><i class="iconfont icon-gengduo2" @click.stop.self='shortcutMenuStatus = !shortcutMenuStatus'></i></li>
    </ul>
    <!-- 快捷菜单 -->
    <transition name='ms'>
        <!-- 避免闪烁 -->
        <template>
            <ul class="ms-layout ms-layout-row ms-admin-shortcut-menu" v-if='shortcutMenuStatus'>
                <template>
                    <!-- <li v-for='(sub,index) of item.title' :key='sub.title' v-text='sub.title' @click='jumpMenu(sub)'></li> -->
                    <li v-for="(item,index) of shortcutMenuLists" :key='index' v-text='item.title' @click='jumpMenu(item)'></li>
                </template>
                <i class="iconfont icon-gengduo2" @click.stop.self='shortcutMenuStatus = !shortcutMenuStatus'></i>
            </ul>
        </template>
    </transition>
    <!-- 导航右部分 -->
    <div class="ms-layout ms-layout-row ms-layout-right ms-admin-header-right">
        <ms-dropdown :title="peopleInfo.name" :src='peopleInfo.pubIcon'></ms-dropdown>
        <span class="ms-layout ms-layout-vertical-center">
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
            //headerList:['内容管理','会员管理','自定义管理','权限管理','系统管理'],//头部菜单
            headerList:msMenuVue.menuList,//头部菜单
            msVersion:'v4.7.0'//版本号
        },
        methods:{
            menuFold:function(){
               msMenuVue.menuFoldActive = !msMenuVue.menuFoldActive;
               this.$refs.iconActive.classList.toggle('icon-active')
               pageVue.$refs.pageActive.classList.toggle('page-active');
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