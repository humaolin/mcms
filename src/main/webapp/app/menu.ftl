<!-- 菜单栏目 -->
<link href="css/menu.css" rel="stylesheet" type="text/css">
<div :class="['ms-menu-full',{'ms-menu-fold':menuFoldActive}]" id='ms-menu'>
    <ul>
        <li v-for='(list,index) of menuList' :key='index'>
            <div class="main-menu" @click='menuActive(index)' @mouseover='mouseoverMenu(index)'>
                <i :class="['iconfont',list.icon]"></i>
                <span v-text='list.title'></span>
                <i class="iconfont icon-xia" :ref="'icon-xia'+index"></i>
            </div>
            <ul v-if='list.subMenu' :ref='index'>
                <li v-for='(sub,index) of list.subMenu' :key='index' v-text='sub.title' @click.self.stop='subActive(sub)'></li>
            </ul>
        </li>
    </ul>
    <!-- 菜单展开 -->
    <div class="ms-sidebar-handle" title="展开菜单"  @click='menuFold' ref='iconActive'></div>
</div>
<script>
    var msMenuVue = new Vue({
        el: '#ms-menu',
        data: {
            menuList: [{
                    icon: 'icon-bianji',
                    title: '哦了吗',
                    subMenu: [{
                        title: '列表',
                        url: './emui/list.ftl'
                    }, {
                        title: '表单',
                        url: './emui/from.ftl'
                    }]
                },{
                    icon: 'icon-bianji',
                    title: 'layout布局',
                    subMenu: [{
                        title: '左右布局-default',
                        url: './layout/layout-default.ftl'
                    }, {
                        title: '左右布局-content',
                        url: './layout/layout-content.ftl'
                    }]
                }, {
                    icon: 'icon-bianji',
                    title: 'table',
                    subMenu: [{
                            title: 'table-html',
                            url: './table/table-html.ftl'
                        }, {
                            title: 'table-html-url',
                            url: './table/table-html-url.ftl'
                        }, {
                            title: 'table-JS',
                            url: './table/table-js.ftl'
                        },
                        {
                            title: 'table-tree',
                            url: './table/table-tree.ftl'
                        },
                    ]
                }, {
                    icon: 'icon-bianji',
                    title: 'form',
                    subMenu: [{
                            title: '表单-horizontal',
                            url: './form/form-horizontal.ftl'
                        },
                        {
                            title: '表单-vertical',
                            url: './form/form-vertical.ftl'
                        }
                    ]
                }, {
                    icon: 'icon-huiyuandaochudaoru',
                    title: 'element组件库',
                    subMenu: [{
                            title: 'button按钮',
                            url: '/element/button.ftl'
                        },{
                            title: 'alert全局提示',
                            url: '/element/alert.ftl'
                        },{
                            title: 'modal模态框',
                            url: '/element/modal.ftl'
                        },{
                            title: 'loading数据加载',
                            url: '/element/loading.ftl'
                        },{
                            title: 'upload文件上传',
                            url: '/element/upload.ftl'
                        }
                    ]
                }, {
                    icon: 'icon-zhongdianzhibiaozidingyi',
                    title: '自定义管理',
                    subMenu: [{
                            title: '自定义管理',
                            url: './article-management3.htm'
                        },
                        {
                            title: '自定义设置',
                            url: './article-management4.htm'
                        }
                    ]
                }, {
                    icon: 'icon-quanxian',
                    title: '权限管理',
                    subMenu: [{
                            title: '管理员权限',
                            url: './article-management5.htm'
                        },
                        {
                            title: '自定义权限',
                            url: './article-management6.htm'
                        }
                    ]
                },
                {
                    icon: 'icon-xitongpeizhi',
                    title: '系统管理',
                    subMenu: [{
                            title: '网站设置',
                            url: './article-management7.htm'
                        },
                        {
                            title: '内容管理',
                            url: './article-management8.htm'
                        }
                    ]
                }
            ],
            menuFoldActive: false, //菜单折叠
        },
        methods: {
            // 菜单折叠
            menuFold: function (event, index) {
                $('.main-menu').each(function () {
                    $(this).removeClass('main-menu-active')
                })
                $('.sub-active').each(function () {
                    $(this).removeClass('sub-active')
                })
                event.currentTarget.classList.toggle('main-menu-active')
                this.$refs[index][0].classList.toggle('sub-active') //子菜单
            },
            // 菜单未折叠
            menuFull: function (index) {
                // $('.sub-active').each(function () {
                //     $(this).removeClass('sub-active')
                // })
                // $('.icon-xia').each(function () {
                //     $(this).removeClass('active')
                // })
                $('.sub-item-active').each(function () {
                    $(this).removeClass('sub-item-active')
                })
                this.$refs['icon-xia' + index][0].classList.toggle('active') //箭头样式切换
                this.$refs[index][0].classList.toggle('sub-active') //子菜单
            },
            // 鼠标点击菜单栏
            menuActive: function (index) {
                if (this.menuFoldActive) {
                    // 菜单折叠
                    this.menuFold(event, index)
                } else {
                    // 菜单未折叠
                    this.menuFull(index)
                }
            },
            mouseoverMenu: function (index) {
                if (this.menuFoldActive) {
                    // 菜单折叠
                    this.menuFold(event, index)
                }
            },
            // 点击子菜单
            subActive: function (sub) {
                let that = this
                // 传递数据
                var pass = pageVue.tabs.some(function (item, index) {
                    // 已经点过了就不要新增
                    return item.title == sub.title
                })
                if (!pass) {
                    pageVue.tabs.push({
                        title: sub.title,
                        url: sub.url
                    })
                }
                pageVue.currentTab = sub.url
                if (that.menuFoldActive) {
                    // 菜单折叠
                    $('.sub-active').each(function () {
                        $(this).removeClass('sub-active').fadeOut(200)
                    })
                    $('.main-menu').each(function () {
                        $(this).removeClass('main-menu-active')
                    })
                } else {
                    // 菜单未折叠
                    $('.sub-active').each(function () {
                        $(this).removeClass('sub-active').fadeOut(200)
                    })
                    $('li').each(function () {
                        $(this).removeClass('sub-item-active')
                    })
                    // 子菜单添加激活样式
                    event.target.classList.add('sub-item-active')
                    event.path[1].classList.add('sub-active')
                }
            }
        }
    })
</script>