<!--弹窗控件-->
<!--id:弹窗的id属性-->
<!--title:弹窗标题-->
<!--btn:yes显示底部按钮，no不显示-->
<!--@ok、@no:保存按钮调用父组件事件-->
<script type="text/x-template" id="ms-modal">
    <div class="modal fade" tabindex="-1" role="dialog" :id="id">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title">{{title}}</h4>
                </div>
                <div class="modal-body">
                    <slot></slot>
                </div>
                <div class="modal-footer" v-if="btn == 'yes'" >
                    <button type="button" class="btn btn-default" data-dismiss="modal" @click="cancle">取消</button>
                    <button type="button" class="btn btn-primary" @click="save" :onclick="click">{{submitType}}</button>
                </div>
            </div><!-- /.modal-content -->
        </div><!-- /.modal-dialog -->
    </div><!-- /.modal -->
</script>
<script type="text/javascript">
Vue.component('ms-modal', {
    template: '#ms-modal',
    props: {
        id: {
            required: true
        },
        title: {
            default: '标题'
        },
        btn: {
            default: 'yes'
        },
        submitType: {
        	default: '保存'
        }
    },
    methods: {
        save: function() {
            this.$emit('ok')
        },
        cancle: function() {
            this.$emit("no")
        }
    }
})
</script>