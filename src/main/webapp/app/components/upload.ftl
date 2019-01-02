<!-- 上传组件 -->
<script type="text/x-template" id="ms-upload">
    <div class='ms-upload'>
    <div class="ms-upload-btn col-sm-10">
        <div class="ms-files">
            <ul class="ms-file-list">
                <li class="ms-file-item" v-for="(file, index) in fileList">
                    <span class="ms-file-type">
                        <i :class="['iconfont',file.type]" :type="file.type"></i>
                    </span>
                    <div class="ms-file-info">
                        <div class="ms-file-name">
                            <span class="ms-file-del" @click="fileManagemenDel(index,file.path)">
                                <!-- 图标 -->
                                <i class="iconfont icon-shanchu"></i>
                                <span>删除</span>
                            </span>
                            <a :href="base+file.path" target="_blank">{{file.name}}</a>
                        </div>
                        <div class="ms-file-desc">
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
            <div class="ms-file-upload-btn" :id="id">
                <a><i class="iconfont icon-shangchuan1"></i><span>上传文件</span></a>
                <span class="ms-file-upload-tips" ref='ms-file-upload-tips' v-text="tips"></span>
            </div>
        </div>
    </div>
</div>
</script>
<!-- 上传控件 -->
<script src="../js/ms.upload.js"></script>
<script>
    Vue.component('ms-upload', {
        template: '#ms-upload',
        props: {
            fileUrl: {
                require: true,
            },
            puRealName: {
                require: true,
                default: 'admin'
            },
            id: {
                require: true,
                default: 'fileUpload'
            },
            tips: {
                require: false,
                default: "每次最多上传5个文件"
            }
        },
        data: function () {
            return {
                fileList: [],
                base: ms.base,
            }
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
                        Nmonth = this.padStart(datetime.getMonth() + 1),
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
            padStart: function (num) {
                return num < 10 ? "0" + num : num;
            },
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
                    _file.size = this.changeFlieSize(files[i].size);
                    _file.type = this.flieType(files[i].type);
                    // 用户名
                    _file.peopleName = this.puRealName;
                    // (headerVue.people.puRealName) ? headerVue.people.puRealName :
                    //     headerVue.people.peoplePhone;
                    this.fileList.push(_file);
                }
                uploader.start();
            },
            uploadProgress: function (uploader, file) {
                for (let i = 0; i < this.fileList.length; i++) {
                    if (file.id === this.fileList[i].id) {
                        this.fileList[i].percent = file.percent;
                    }
                }
            },
            fileUploaded: function (uploader, file, responseObject) {
                for (let i = 0; i < this.fileList.length; i++) {
                    if (file.id === this.fileList[i].id) {
                        this.fileList[i].uploadTime = file.lastModifiedDate.getFullYear() + '-' + (Number(
                                new Date().getMonth()) + 1) + '-' + new Date().getDate() + ' ' + new Date()
                            .getHours() + ':' + new Date().getMinutes();
                        this.fileList[i].path = responseObject.response;
                    }
                }
            }
        },
        mounted: function () {
            let that = this;
            ms.upload(that.id, {
                "mime_types": "file",
                "allowedFile": "ZIP,zip,DOC,doc,docx,xls,XLS,xlsx,RAR,rar,ppt,pptx,pdf,txt,png,jpg,jpeg",
                "max_file_size": "10M",
                "prevent_duplicates": false,
                "uploadFloderPath": that.fileUrl,
                filesAdded: that.filesAdded,
                //文件上传进度
                uploadProgress: that.uploadProgress,
                fileUploaded: that.fileUploaded,
            })
        }
    })
</script>
<style>
    .ms-upload {
        display: flex;
        /* align-items: center; */
        padding-bottom: 20px;
        user-select: none;
        width: 100%;
    }

    .ms-upload .ms-upload-btn {
        justify-content: flex-start !important;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn {
        position: relative;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn a {
        width: 96px;
        height: 30px;
        float: left;
        line-height: 30px;
        vertical-align: middle;
        border: 1px solid #e4e4e4;
        background: #fff;
        color: #333;
        display: inline-block;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-radius: 4px;
        padding: 0 8px;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn a i {
        text-align: center;
        font-weight: 400 !important;
        text-decoration: none !important;
        position: relative;
        padding-left: 1px;
        font-size: 14px;
        color: #333;
        font-weight: initial;
        margin-right: 5px;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn a>span {
        color: #555;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn a:hover {
        cursor: pointer;
        background-color: #0099ff;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn a:hover>i {
        color: #fff !important;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn a:hover>span {
        color: #fff !important;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn a:hover+.ms-file-upload-tips {
        display: inline-block !important;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn .ms-file-upload-tips {
        display: none;
        top: -35px;
        left: -26px;
        background: #4C4C4C;
        border-radius: 3px;
        box-sizing: border-box;
        padding: 4px;
        font-size: 14px;
        color: #fff;
        font-weight: initial;
        position: absolute;
        width: 152px;
        height: 28px;
        line-height: 19px;
    }

    .ms-upload .ms-upload-btn .ms-file-upload-btn .ms-file-upload-tips::after {
        content: "";
        width: 0;
        height: 0;
        position: absolute;
        left: 50%;
        margin-left: -3px;
        top: 25px;
        border-top: solid 5px transparent;
        border-left: solid 5px #4C4C4C;
        border-bottom: solid 5px transparent;
        transform: rotate(90deg);
    }

    .ms-upload .ms-upload-btn .moxie-shim,
    .ms-upload .ms-upload-btn .moxie-shim-html5 {
        top: 100% !important;
        margin-top: -30px !important;
        width: 96px !important;
    }

    .ms-upload .ms-upload-btn .ms-files {
        width: 100%;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list {
        margin-bottom: 10px !important;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item {
        display: flex;
        align-items: center;
        position: relative;
        padding: 5px 0;
        height: 51px;
        box-sizing: border-box;
        width: 100%;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type {
        display: block;
        width: 36px;
        height: 36px;
        margin-right: 5px;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type>i {
        font-size: 35px;
        color: #555;
        font-weight: initial;
        width: 36px;
        height: 36px;
        display: flex;
        justify-content: center;
        flex-direction: column;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type .excel {
        color: #53c455;
        transform: scale(1.2);
        position: relative;
        left: 1px;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type .word {
        color: #4d97ff;
        transform: scale(1.2);
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type .zip {
        color: #f48337;
        position: relative;
        left: 2px;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type .pdf {
        color: #ff6770;
        transform: scale(1.04);
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type .ppt {
        color: #ff5b5a;
        transform: scale(1.2);
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type .defaultType {
        color: #4d97ff;
        transform: scale(1.05);
        left: 3px;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type .txt {
        color: #ff9f51;
        transform: scale(1.4);
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item>.ms-file-type .tupian {
        color: #e16770;
        transform: scale(1.2);
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-name {
        line-height: 20px !important;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-name>a {
        text-decoration: none;
        font-size: 14px;
        color: #555;
        font-weight: initial;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-name .ms-file-del {
        display: none;
        position: absolute;
        top: 8px;
        right: 8px;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-name .ms-file-del>i,
    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-name .ms-file-del>span {
        font-size: 12px;
        color: #ccc;
        font-weight: initial;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-name .ms-file-del:hover {
        cursor: pointer;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-desc {
        color: #999;
        position: relative;
        margin-top: 3px;
        display: flex;
        align-items: center;
        min-width: 142px;
        line-height: 20px !important;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-desc .progress {
        height: 5px !important;
        line-height: 5px !important;
        display: inline-block;
        width: 100px;
        margin-bottom: 0 !important;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-desc .progress>.progress-bar {
        float: left;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-desc .element {
        font-size: 12px;
        position: absolute;
        right: 0;
        margin-left: 8px;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item .ms-file-info .ms-file-desc .progress-bar-success {
        background-color: #64e28b !important;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item:hover .ms-file-info>.ms-file-name>.ms-file-del {
        display: block;
    }

    .ms-upload .ms-upload-btn .ms-files .ms-file-list .ms-file-item:hover {
        background-color: rgba(235, 247, 255, 0.5);
    }
</style>