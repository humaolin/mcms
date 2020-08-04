<!DOCTYPE html>
<html>
<head>
    <title>经销商</title>
    <#include "../../include/head-file.ftl">
    <link rel="stylesheet" href="https://cache.amap.com/lbs/static/main1119.css"/>
    <!--为了您的正常使用，请前往高德地图开发者中心申请key替换-->
    <script type="text/javascript"
            src="https://webapi.amap.com/maps?v=1.4.11&key=25a2856bfb184749ffc3ccdc912bce5c&plugin=AMap.Autocomplete,AMap.PlaceSearch,AMap.CitySearch"></script>
    <script type="text/javascript" src="https://cache.amap.com/lbs/static/addToolbar.js"></script>
    <script src="//webapi.amap.com/ui/1.0/main.js?v=1.0.11"></script>
</head>
<body>
<div id="form" v-loading="loading" v-cloak>
    <el-header class="ms-header ms-tr" height="50px">
        <el-button type="primary" icon="iconfont icon-baocun" size="mini" @click="save()" :loading="saveDisabled">保存
        </el-button>
        <el-button size="mini" icon="iconfont icon-fanhui" plain onclick="javascript:history.go(-1)">返回</el-button>
    </el-header>
    <el-main class="ms-container">
        <el-form ref="form" :model="form" :rules="rules" label-width="120px" label-position="right" size="small">
            <el-form-item label="经销商名称" prop="dealerName">
                <el-input
                        v-model="form.dealerName"
                        :disabled="false"
                        :readonly="false"
                        :style="{width:  '100%'}"
                        :clearable="true"
                        placeholder="请输入经销商名称">
                </el-input>
            </el-form-item>
            <el-form-item label="经销商编码" prop="dealerCode">
                <el-input
                        v-model="form.dealerCode"
                        :disabled="false"
                        :readonly="false"
                        :style="{width:  '100%'}"
                        :clearable="true"
                        placeholder="请输入经销商编码">
                </el-input>
            </el-form-item>
            <el-form-item label="在售车型" prop="carModel">
                <el-checkbox-group
                        v-model="form.carModel"
                        :style="{width: ''}"
                        :disabled="false">
                    <el-checkbox :style="{display: true ? 'inline-block' : 'block'}" :label="item.value"
                                 v-for='(item, index) in carModelOptions' :key="item.value + index">
                        {{item.label}}
                    </el-checkbox>
                </el-checkbox-group>
            </el-form-item>
            <el-form-item label="经销商类型" prop="dealerType">
                <el-select v-model="form.dealerType"
                           :style="{width: '100%'}"
                           :filterable="false"
                           :disabled="false"
                           :multiple="false" :clearable="false"
                           placeholder="请选择经销商类型">
                    <el-option v-for='item in dealerTypeOptions' :key="item.value" :value="item.value"
                               :label="item.label"></el-option>
                </el-select>
            </el-form-item>
            <el-form-item label="经销商级别" prop="dealerLevel">
                <el-select v-model="form.dealerLevel"
                           :style="{width: '100%'}"
                           :filterable="false"
                           :disabled="false"
                           :multiple="false" :clearable="false"
                           placeholder="请选择经销商级别">
                    <el-option v-for='item in dealerLevelOptions' :key="item.value" :value="item.value"
                               :label="item.label"></el-option>
                </el-select>
            </el-form-item>
            <el-form-item label="联系电话" prop="dealerPhone">
                <el-input
                        v-model="form.dealerPhone"
                        :disabled="false"
                        :readonly="false"
                        :style="{width:  '100%'}"
                        :clearable="true"
                        placeholder="请输入联系电话">
                </el-input>
            </el-form-item>
            <el-form-item label="服务热线" prop="servicePhone">
                <el-input
                        v-model="form.servicePhone"
                        :disabled="false"
                        :readonly="false"
                        :style="{width:  '100%'}"
                        :clearable="true"
                        placeholder="请输入服务热线">
                </el-input>
            </el-form-item>
            <el-form-item label="省份" prop="provinceId">
                <el-select v-model="form.provinceId"
                           :style="{width: '100%'}"
                           :filterable="true"
                           :disabled="false"
                           :multiple="false" :clearable="false"
                           placeholder="请选择省份">
                    <el-option v-for='item in provinceIdOptions' :key="item.value" :value="item.value"
                               :label="item.label"></el-option>
                </el-select>
            </el-form-item>
            <el-form-item label="城市" prop="cityId">
                <el-select v-model="form.cityId"
                           :style="{width: '100%'}"
                           :filterable="true"
                           :disabled="false"
                           :multiple="false" :clearable="false"
                           placeholder="请选择城市">
                    <el-option v-for='item in cityIdOptions' :key="item.value" :value="item.value"
                               :label="item.label"></el-option>
                </el-select>
            </el-form-item>
            <el-form-item label="地址" prop="dealerAddress">
                <el-input
                        v-model="form.dealerAddress"
                        :disabled="false"
                        :readonly="false"
                        :style="{width:  '100%'}"
                        :clearable="true"
                        placeholder="请输入地址">
                </el-input>
            </el-form-item>
            <el-form-item label="坐标" prop="dealerLocation">
                <div class="gaode-div">
                    <div class="gaode" style=" position: absolute;width: calc(100vw - 150px);height: 470px;">
                        <div id="container"></div>
                        <div id="panel"></div>
                        <div id="myPageTop">
                            <table>
                                <tr>
                                    <td>
                                        <label>请输入关键字：</label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <input id="searchInput"/>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                </div>
            </el-form-item>
            <el-form-item label="状态" prop="status">
                <el-select v-model="form.status"
                           :style="{width: '100%'}"
                           :filterable="false"
                           :disabled="false"
                           :multiple="false" :clearable="true"
                           placeholder="请选择状态">
                    <el-option v-for='item in statusOptions' :key="item.value" :value="item.value"
                               :label="item.label"></el-option>
                </el-select>
            </el-form-item>
        </el-form>

    </el-main>
</div>
</body>
</html>
<script>
    var form = new Vue({
        el: '#form',
        data: function () {
            return {
                loading: false,
                saveDisabled: false,
                //表单数据
                form: {
                    // 经销商名称
                    dealerName: '',
                    // 经销商编码
                    dealerCode: '',
                    // 在售车型

                    carModel: [],
                    // 经销商类型
                    dealerType: '1',
                    // 经销商级别
                    dealerLevel: '1',
                    // 联系电话
                    dealerPhone: '',
                    // 服务热线
                    servicePhone: '',
                    // 省份
                    provinceId: '',
                    // 城市
                    cityId: '',
                    // 地址
                    dealerAddress: '',
                    // 坐标
                    dealerLocation: '',
                    // 经度
                    lo: '',
                    // 纬度
                    la: '',
                    // 状态
                    status: '1',
                },
                carModelOptions: [],
                dealerTypeOptions: [{"value": "1", "label": "区域总代理"}, {"value": "2", "label": "结算中心"}, {
                    "value": "3",
                    "label": "整车销售"
                }, {"value": "4", "label": "售后服务"}],
                dealerLevelOptions: [{"value": "1", "label": "一级"}, {"value": "2", "label": "二级"}],
                provinceIdOptions: [],
                cityIdOptions: [],
                statusOptions: [{"value": "1", "label": "启用"}, {"value": "2", "label": "禁用"}],
                rules: {
                    // 经销商名称
                    dealerName: [{"required": true, "message": "经销商名称不能为空"}],
                    // 经销商编码
                    dealerCode: [{"required": true, "message": "经销商编码不能为空"}],
                    // 在售车型
                    carModel: [{"required": true, "message": "在售车型不能为空"}],
                    // 经销商级别
                    dealerLevel: [{"required": true, "message": "请选择经销商级别"}],
                    // 省份
                    provinceId: [{"required": true, "message": "请选择省份"}],
                    // 城市
                    cityId: [{"required": true, "message": "请选择城市"}],
                    // 地址
                    dealerAddress: [{"required": true, "message": "地址不能为空"}],
                },

            }
        },
        watch: {},
        computed: {},
        methods: {
            save: function () {
                var that = this;
                var url = ms.manager + "/dealer/dealer/save.do"
                if (that.form.id > 0) {
                    url = ms.manager + "/dealer/dealer/update.do";
                }
                this.$refs.form.validate(function (valid) {
                    if (valid) {
                        that.saveDisabled = true;
                        var data = JSON.parse(JSON.stringify(that.form));
                        if (data.carModel) {
                            data.carModel = data.carModel.join(',');
                        }
                        ms.http.post(url, data).then(function (data) {
                            if (data.result) {
                                that.$notify({
                                    title: '成功',
                                    message: '保存成功',
                                    type: 'success'
                                });
                                location.href = ms.manager + "/dealer/dealer/index.do";
                            } else {
                                that.$notify({
                                    title: '失败',
                                    message: data.msg,
                                    type: 'warning'
                                });
                            }
                            that.saveDisabled = false;
                        });
                    } else {
                        return false;
                    }
                })
            },

            //获取当前经销商
            get: function (id) {
                var that = this;
                this.loading = true
                ms.http.get(ms.manager + "/dealer/dealer/get.do", {"id": id}).then(function (res) {
                    that.loading = false
                    if (res.result && res.data) {
                        if (res.data.carModel) {
                            res.data.carModel = res.data.carModel.split(',');
                        }
                        that.form = res.data;
                    }
                }).catch(function (err) {
                    console.log(err);
                });
            },
            //获取carModel数据源
            carModelOptionsGet: function () {
                var that = this;
                ms.http.get("", {}).then(function (res) {
                    that.carModelOptions = res.data.rows;
                }).catch(function (err) {
                    console.log(err);
                });
            },
            //获取provinceId数据源
            provinceIdOptionsGet: function () {
                var that = this;
                ms.http.get("", {}).then(function (res) {
                    that.provinceIdOptions = res.data.rows;
                }).catch(function (err) {
                    console.log(err);
                });
            },
            //获取cityId数据源
            cityIdOptionsGet: function () {
                var that = this;
                ms.http.get("", {}).then(function (res) {
                    that.cityIdOptions = res.data.rows;
                }).catch(function (err) {
                    console.log(err);
                });
            },
        },
        created: function () {
            var that = this;
            this.carModelOptionsGet();
            this.provinceIdOptionsGet();
            this.cityIdOptionsGet();
            this.form.id = ms.util.getParameter("id");
            if (this.form.id) {
                this.get(this.form.id);
            }
        }
    });
    // 高德地图
    var map = new AMap.Map("container", {
        resizeEnable: true,
    });
    var marker = ""
    var cityInfo = "";
    var cityBounds = "";
    var options = {
        'showButton': true,//是否显示定位按钮
        'buttonPosition': 'LB',//定位按钮的位置
        /* LT LB RT RB */
        'buttonOffset': new AMap.Pixel(10, 20),//定位按钮距离对应角落的距离
        'showMarker': true,//是否显示定位点
        'markerOptions': {//自定义定位点样式，同Marker的Options
            'offset': new AMap.Pixel(-18, -36),
            'content': '<img src="https://a.amap.com/jsapi_demos/static/resource/img/user.png" style="width:36px;height:36px"/>'
        },
        'showCircle': true,//是否显示定位精度圈
        'circleOptions': {//定位精度圈的样式
            'strokeColor': '#0093FF',
            'noSelect': true,
            'strokeOpacity': 0.5,
            'strokeWeight': 1,
            'fillColor': '#02B0FF',
            'fillOpacity': 0.25
        }
    }
    map.on('click', function (e) {
        form.form.lo = e.lnglat.getLng();//x坐标
        form.form.la = e.lnglat.getLat();//y坐标
        var lnglatXY = [e.lnglat.getLng(), e.lnglat.getLat()];
        regeocoder(lnglatXY);
    });
    AMap.plugin(["AMap.Geolocation"], function () {
        var geolocation = new AMap.Geolocation(options);
        geolocation.getCurrentPosition(function (status, result) {
            if (!status == 'complete') {
                alert('定位失败');
            }
        });
        map.addControl(geolocation);
        geolocation.getCurrentPosition()
    });

    function regeocoder(loc) {
        //逆地理编码
        var geocoder = new AMap.Geocoder({
            radius: 1000,
            extensions: "all"
        });
        geocoder.getAddress(loc, function (status, result) {
            if (status === 'complete' && result.info === 'OK') {
                geocoder_CallBack(result);
            }
        });
        if (marker) {
            marker.setMap(null);
        }
        marker = new AMap.Marker({  //加点
            map: map,
            position: loc
        });
        map.setFitView();
    }

    function geocoder_CallBack(data) {
        form.form.dealerLocation = data.regeocode.formattedAddress; //返回地址描述
    }

    //搜索列表,
    AMapUI.loadUI(['misc/PoiPicker'], function (PoiPicker) {

        var poiPicker = new PoiPicker({
            input: 'searchInput',
        });
        poiPicker.on('poiPicked', function (poiResult) {
            //搜索定位赋值
            form.form.dealerLocation = poiResult.item.address;
            form.form.lo = poiResult.item.location.lng;
            form.form.la = poiResult.item.location.lat;
            var lnglatXY = [form.form.lo, form.form.la];
            regeocoder(lnglatXY);
            poiPicker.hideSearchResults();
            var source = poiResult.source,
                poi = poiResult.item;
            if (source !== 'search') {
                //suggest来源的，同样调用搜索
                poiPicker.searchByKeyword(poi.name);
            }
        });
    });
</script>
