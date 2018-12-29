<!-- 上传组件 -->
<script type="text/x-template" id="ms-upload">
    <div class="uploadButton col-sm-10">
            <div class="value_file">
                <ul class="mod_files">
                    <li class="cl" v-for="(file, index) in fileList">
                        <span class="mod_att">
                            <i :class="['iconfont',file.type]" :type="file.type"></i>
                        </span>
                        <div class="info">
                            <div class="title">
                                <span class="del" @click="fileManagemenDel(index,file.path)">
                                    <!-- 图标 -->
                                    <i class="iconfont icon-shanchu"></i>
                                    <span>删除</span>
                                </span>
                                <a :href="base+file.path" target="_blank">{{file.name}}</a>
                            </div>
                            <div class="desc">
                                <!-- 进度条 ，上传完隐藏进度条 -->
                                <div class="progress" v-if='!(file.percent == 100)'>
                                    <div class="progress-bar progress-bar-success" role="progressbar" aria-valuenow="40"
                                        aria-valuemin="0" aria-valuemax="100" :style="{width:file.percent +'%'}">
                                        <span class="sr-only"></span>
                                    </div>
                                </div>
                                <span class="element" v-if='!(file.percent == 100)' v-text="(file.percent != 100)?'上传中':'处理完成'"></span>
                                <div v-if='file.percent == 100'>
                                    <span>{{file.size}}| </span>
                                    <span v-text="file.peopleName + '上传于  '+ getDate(file.uploadTime)"></span>
                                </div>
                            </div>
                        </div>
                    </li>
                </ul>
                <!-- 上传按钮 -->
                <div class="value_add" id="fileUpload">
                    <a class="pn pn_simple">
                        <i class="iconfont icon-shangchuan1"></i><span>上传文件</span>
                    </a>
                    <span class="uploadTips" ref='uploadTips'>每次最多上传10个文件</span>
                </div>
            </div>
        </div>
</script>
<script>
    Vue.component('ms-upload', {
        template: '#ms-upload',
        props: {

        },
        computed: {

        },
        methods: {
            //计算发生了多久
            getDate: function (data) { //dateTimeStamp是一个时间毫秒，注意时间戳是秒的形式，在这个毫秒的基础上除以1000，就是十位数的时间戳。13位数的都是时间毫秒。
                dateTimeStamp = new Date(data).getTime();
                var minute = 1000 * 60, //把分，时，天，周，半个月，一个月用毫秒表示
                    hour = minute * 60,
                    day = hour * 24,
                    week = day * 7,
                    halfamonth = day * 15,
                    month = day * 30,
                    now = new Date().getTime(), //获取当前时间毫秒
                    diffValue = now - dateTimeStamp, //时间差
                    minC = diffValue / minute, //计算时间差的分，时，天，周，月
                    hourC = diffValue / hour,
                    dayC = diffValue / day,
                    weekC = diffValue / week,
                    monthC = diffValue / month;
                if (diffValue < 0) {
                    return '刚刚';
                }
                if (monthC >= 1 && monthC <= 3) {
                    result = " " + parseInt(monthC) + "月前"
                } else if (weekC >= 1 && weekC <= 3) {
                    result = " " + parseInt(weekC) + "周前"
                } else if (dayC >= 1 && dayC <= 6) {
                    result = " " + parseInt(dayC) + "天前"
                } else if (hourC >= 1 && hourC <= 23) {
                    result = " " + parseInt(hourC) + "小时前"
                } else if (minC >= 1 && minC <= 59) {
                    result = " " + parseInt(minC) + "分钟前"
                } else if (diffValue >= 0 && diffValue <= minute) {
                    result = "刚刚"
                } else {
                    var datetime = new Date();
                    datetime.setTime(dateTimeStamp);
                    var Nyear = datetime.getFullYear(),
                        Nmonth = this.padStart(datetime.getMonth()+1),
                        Ndate = this.padStart(datetime.getDate()),
                        Nhour = this.padStart(datetime.getHours()),
                        Nminute = this.padStart(datetime.getMinutes()),
                        Nsecond = this.padStart(datetime.getSeconds());
                    result = Nyear + "-" + Nmonth + "-" + Ndate
                }
                return result == 'NaN-NaN-NaN' ? data : result;
            },
            flieType: function (type) {
                var typeObj = {
                    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet': 'icon-Excel excel', // 图表xlsx
                    'application/vnd.ms-excel': 'icon-Excel excel', // 图表xls
                    'application/vnd.openxmlformats-officedocument.wordprocessingml.document': 'icon-word1 word', // 文档docx
                    'application/msword': 'icon-word1 word', // 文档doc
                    'text/plain': 'icon-wenbenx txt', // txt文件
                    'application/x-zip-compressed': 'icon-yasuobao zip', // 压缩包
                    'application/pdf': 'icon-PPT pdf', // pdf文档
                    'application/vnd.ms-powerpoint': 'icon-ppt ppt', // PPT
                    'image/jpeg': 'icon-tupian1 tupian', // 图片 jpeg格式
                    'image/jpg': 'icon-tupian1 tupian', // 图片 jpg格式
                    'image/png': 'icon-tupian1 tupian', // 图片 png格式
                }
                return typeObj[type] || 'icon-yasuobao defaultType'
            },
            // 保留小数点后一位
            changeNumType: function (num) {
                return num.toString().indexOf('.') > -1 ? /[0-9]+\.[0-9]{1}/.exec(num.toString())[0] : num
            },
            // 对文件尺寸大小进行转换并保留一位小数
            changeFlieSize: function (size) {
                return size / 1024 < 1024 ? this.changeNumType((size / 1024)) + 'KB' : this.changeNumType((
                    size / 1024 / 1024)) + 'MB'
            },
            // 数字补零
            padStart:function(num){
                return num < 10 ? "0" + num : num;
            }
        },
        mounted: function () {
            ms.upload("fileUpload", {
                "mime_types": "file",
                "allowedFile": "ZIP,zip,DOC,doc,docx,xls,XLS,xlsx,RAR,rar,ppt,pptx,pdf,txt,png,jpg,jpeg",
                "max_file_size": "10M",
                "prevent_duplicates": false,
                "uploadFloderPath": "/upload/" + mainIframe().projectHeadVue.companyId + "/" + that
                    .archiveForm.projectId + "/project-archive",
                filesAdded: function (uploader, files) {
                    //开始上传
                    let _file = {
                        id: "",
                        name: "",
                        size: "",
                        type: "", //文件类型
                        percent: 0,
                        peopleName: "", //上传者
                        uploadTime: "",
                        path: "",
                    };
                    for (let i = 0; i < files.length; i++) {
                        _file.id = files[i].id;
                        _file.name = files[i].name;
                        _file.size = that.changeFlieSize(files[i].size);
                        _file.type = that.flieType(files[i].type);
                        // 用户名
                        _file.peopleName = (headerVue.people.puRealName) ? headerVue.people.puRealName :
                            headerVue.people.peoplePhone;
                        that.fileList.push(_file);
                    }
                    uploader.start();
                },
                //文件上传进度
                uploadProgress: function (uploader, file) {
                    for (let i = 0; i < that.fileList.length; i++) {
                        if (file.id === that.fileList[i].id) {
                            that.fileList[i].percent = file.percent;
                        }
                    }
                },
                fileUploaded: function (uploader, file, responseObject) {
                    for (let i = 0; i < that.fileList.length; i++) {
                        if (file.id === that.fileList[i].id) {
                            that.fileList[i].uploadTime = file.lastModifiedDate.getFullYear() +
                                '-' +
                                (Number(new Date().getMonth()) +
                                    1) + '-' + new Date().getDate() +
                                ' ' + new Date().getHours() + ':' + new Date().getMinutes();
                            that.fileList[i].path = responseObject.response;
                        }
                    }
                }
            })
        }
    })
</script>