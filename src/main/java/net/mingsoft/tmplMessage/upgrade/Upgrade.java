package net.mingsoft.tmplMessage.upgrade;

import cn.hutool.core.collection.CollUtil;
import net.mingsoft.basic.biz.IModelBiz;
import net.mingsoft.basic.util.SpringUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class Upgrade {

	protected final Logger LOG = LoggerFactory.getLogger(this.getClass());

	/**
	 * 解密版本号所需的modelcode
	 */
	public void upgrade() {
		//业务处理代码
		IModelBiz modelBiz = SpringUtil.getBean(IModelBiz.class);

		if (CollUtil.isEmpty((Iterable<?>) modelBiz.excuteSql("select id FROM mdiy_model WHERE model_name = '留言板'"))) {
			//设置mdiy_model
			modelBiz.excuteSql("INSERT INTO `mdiy_model` (`ID`, `model_json`, `model_table_name`, `model_name`, `model_type`, `model_field`, `model_custom_type`, `update_date`, `update_by`, `create_date`, `create_by`, `del`, `NOT_DEL`) VALUES (1663843789640790017, '{\\\"searchJson\\\":\\\"[\\\\n        //称呼姓名\\\\n        {\\'action\\':\\'and\\', \\'field\\': \\'LEAVE_NAME\\', \\'el\\': \\'eq\\', \\'model\\': \\'leaveName\\', \\'name\\': \\'称呼姓名\\', \\'type\\': \\'input\\'},\\\\n        //联系电话\\\\n        {\\'action\\':\\'and\\', \\'field\\': \\'LEAVE_PHONE\\', \\'el\\': \\'eq\\', \\'model\\': \\'leavePhone\\', \\'name\\': \\'联系电话\\', \\'type\\': \\'input\\'},\\\\n        // 留言\\\\n        {\\'action\\':\\'and\\', \\'field\\': \\'CONTENT\\', \\'el\\': \\'eq\\', \\'model\\': \\'content\\', \\'name\\': \\'留言\\', \\'type\\': \\'textarea\\'},\\\\n]\\\\n\\\",\\\"isWebCode\\\":false,\\\"isWebSubmit\\\":true,\\\"html\\\":\\\"\\\\n<template id=\\\\\\\"custom-model\\\\\\\">\\\\n    <el-form ref=\\\\\\\"form\\\\\\\" :model=\\\\\\\"form\\\\\\\" :rules=\\\\\\\"rules\\\\\\\" label-width=\\\\\\\"120px\\\\\\\" label-position=\\\\\\\"right\\\\\\\" size=\\\\\\\"small\\\\\\\">\\\\n\\\\n            <!--称呼姓名-->\\\\n\\\\t        <el-form-item  label=\\\\\\\"称呼姓名\\\\\\\" prop=\\\\\\\"leaveName\\\\\\\">\\\\n\\\\t            <el-input\\\\n                        v-model=\\\\\\\"form.leaveName\\\\\\\"\\\\n                         :disabled=\\\\\\\"false\\\\\\\"\\\\n                          :readonly=\\\\\\\"false\\\\\\\"\\\\n                          :style=\\\\\\\"{width:  \\'100%\\'}\\\\\\\"\\\\n                          :clearable=\\\\\\\"true\\\\\\\"\\\\n                        placeholder=\\\\\\\"请输入称呼姓名\\\\\\\">\\\\n                </el-input>\\\\n\\\\t        </el-form-item>   \\\\n            <!--联系电话-->\\\\n\\\\t        <el-form-item  label=\\\\\\\"联系电话\\\\\\\" prop=\\\\\\\"leavePhone\\\\\\\">\\\\n\\\\t            <el-input\\\\n                        v-model=\\\\\\\"form.leavePhone\\\\\\\"\\\\n                         :disabled=\\\\\\\"false\\\\\\\"\\\\n                          :readonly=\\\\\\\"false\\\\\\\"\\\\n                          :style=\\\\\\\"{width:  \\'100%\\'}\\\\\\\"\\\\n                          :clearable=\\\\\\\"true\\\\\\\"\\\\n                        placeholder=\\\\\\\"请输入联系电话\\\\\\\">\\\\n                </el-input>\\\\n\\\\t        </el-form-item>   \\\\n        <!--留言-->\\\\t\\\\n\\\\t        <el-form-item  label=\\\\\\\"留言\\\\\\\" prop=\\\\\\\"content\\\\\\\">\\\\n\\\\t            <el-input\\\\n                        type=\\\\\\\"textarea\\\\\\\" :rows=\\\\\\\"5\\\\\\\"\\\\n                        :disabled=\\\\\\\"false\\\\\\\"\\\\n                        :readonly=\\\\\\\"form.id>0?true:false\\\\\\\"\\\\n                        v-model=\\\\\\\"form.content\\\\\\\"\\\\n                        :style=\\\\\\\"{width: \\'100%\\'}\\\\\\\"\\\\n                        placeholder=\\\\\\\"请输入留言\\\\\\\">\\\\n                </el-input>\\\\n\\\\t        </el-form-item>\\\\n\\\\t   \\\\n    </el-form>\\\\n</template>\\\\n\\\",\\\"script\\\":\\\"\\\\n\\\\nvar custom_model = Vue.component(\\\\\\\"custom-model\\\\\\\",{\\\\n    el: \\'#custom-model\\',\\\\n    data:function() {\\\\n        return {\\\\n\\\\n            modelId:0,\\\\n            modelName: \\\\\\\"留言板\\\\\\\",\\\\n            //表单数据\\\\n            form: {\\\\n                linkId:0,\\\\n                    // 称呼姓名\\\\n                    leaveName:\\'\\',\\\\n                    // 联系电话\\\\n                    leavePhone:\\'\\',\\\\n                    // 留言 \\\\n                    content:\\'\\',\\\\n            },\\\\n\\\\n            rules:{\\\\n                        // 称呼姓名\\\\n                        leaveName: [{\\\\\\\"required\\\\\\\":true,\\\\\\\"message\\\\\\\":\\\\\\\"称呼姓名不能为空\\\\\\\"},{\\\\\\\"min\\\\\\\":0,\\\\\\\"max\\\\\\\":255,\\\\\\\"message\\\\\\\":\\\\\\\"称呼姓名长度必须为0-255\\\\\\\"}],\\\\n                        // 联系电话\\\\n                        leavePhone:[{\\\\\\\"required\\\\\\\":true,\\\\\\\"message\\\\\\\":\\\\\\\"联系电话不能为空\\\\\\\"},{\\\\\\\"pattern\\\\\\\":/^([0-9]{3,4}-)?[0-9]{7,8}$|^\\\\\\\\d{3,4}-\\\\\\\\d{3,4}-\\\\\\\\d{3,4}$|^1[0-9]{10}$/,\\\\\\\"message\\\\\\\":\\\\\\\"联系电话格式不匹配\\\\\\\"},{\\\\\\\"min\\\\\\\":0,\\\\\\\"max\\\\\\\":255,\\\\\\\"message\\\\\\\":\\\\\\\"联系电话长度必须为0-255\\\\\\\"}],\\\\n                        // 留言\\\\n                        content: [{\\\\\\\"required\\\\\\\":true,\\\\\\\"message\\\\\\\":\\\\\\\"留言不能为空\\\\\\\"}],\\\\n            },\\\\n        }\\\\n    },\\\\n    watch:{\\\\n    },\\\\n    components:{\\\\n    },\\\\n    computed:{\\\\n    },\\\\n    methods: {\\\\n        validate:function(){\\\\n            var b = false\\\\n            this.$refs.form.validate(function(valid){\\\\n                b = valid;\\\\n            });\\\\n            return b;\\\\n        },\\\\n        save:function(callback) {\\\\n            var that = this;\\\\n            var url = this.formURL.save.url;\\\\n            if (that.form.id > 0) {\\\\n                url = this.formURL.update.url;\\\\n            }\\\\n            this.$refs.form.validate(function(valid) {\\\\n                if (valid) {\\\\n\\\\n                    var form = JSON.parse(JSON.stringify(that.form));\\\\n                    form.modelId = that.modelId;\\\\n                    ms.http.post(url, form).then(function (res) {\\\\n                        if(callback) {\\\\n                            callback(res);\\\\n                        }\\\\n                    });\\\\n                }\\\\n                else{\\\\n                    callback({\\\\n                        result:false,msg:\\'请检查表单输入项\\'\\\\n                    });\\\\n                }\\\\n            })\\\\n        },\\\\n        //获取当前留言板\\\\n        get:function(id) {\\\\n            var that = this;\\\\n            ms.http.get(this.formURL.get.url, Object.assign({\\\\\\\"modelId\\\\\\\":that.modelId},this.formURL.get.params)).then(function (res) {\\\\n                                                      if(res.result&&res.data){\\\\n                    that.form = res.data;\\\\n                }\\\\n            }).catch(function (err) {\\\\n                console.log(err);\\\\n            });\\\\n        },\\\\n\\\\n    },\\\\n    created:function() {\\\\n        var that = this;\\\\n        //渲染create\\\\n        that.get(this.form.linkId);\\\\n    }\\\\n});\\\",\\\"sql\\\":\\\"\\\\n    -- MESSAGE\\\\n    CREATE TABLE `{model}MESSAGE` (\\\\n        `id` BIGINT(11) UNSIGNED NOT NULL AUTO_INCREMENT,\\\\n        `LEAVE_PHONE` VARCHAR(255) DEFAULT NULL COMMENT \\'联系电话\\',\\\\n        `CONTENT` VARCHAR(255) DEFAULT NULL COMMENT \\'留言\\',\\\\n        `LEAVE_NAME` VARCHAR(255) DEFAULT NULL COMMENT \\'称呼姓名\\',\\\\n        \\\\n        `CREATE_DATE` DATETIME DEFAULT NULL COMMENT \\'创建时间\\',\\\\n        `CREATE_BY` VARCHAR(50) DEFAULT NULL COMMENT \\'创建人\\',\\\\n        `UPDATE_DATE` DATETIME DEFAULT NULL COMMENT \\'修改时间\\',\\\\n        `UPDATE_BY` VARCHAR(50) DEFAULT NULL COMMENT \\'修改人\\',\\\\n        `DEL` INT(1) DEFAULT 0 COMMENT \\'删除标记\\' ,\\\\n     PRIMARY KEY (`ID`) USING BTREE \\\\n    ) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT=\\'留言板\\';\\\\nALTER TABLE `{model}MESSAGE` \\\\nADD UNIQUE INDEX `{model}MESSAGE_UNIQUE_LINK_ID`(`LINK_ID`) USING BTREE COMMENT \\'link_id唯一索引\\';\\\\n\\\",\\\"tableName\\\":\\\"MESSAGE\\\"}', 'MDIY_FORM_MESSAGE', '留言板', '', '[\\n        {\\n        \\\"model\\\":\\\"leaveName\\\",\\n        \\\"key\\\":\\\"LEAVE_NAME\\\",\\n        \\\"field\\\":\\\"LEAVE_NAME\\\",\\n        \\\"javaType\\\":\\\"String\\\",\\n        \\\"jdbcType\\\":\\\"VARCHAR\\\",\\n        \\\"name\\\":\\\"称呼姓名\\\",\\n        \\\"type\\\":\\\"input\\\",\\n        \\\"length\\\":\\\"255\\\",\\n        \\\"isShow\\\":\\\"true\\\"\\n        }\\n        ,{\\n        \\\"model\\\":\\\"leavePhone\\\",\\n        \\\"key\\\":\\\"LEAVE_PHONE\\\",\\n        \\\"field\\\":\\\"LEAVE_PHONE\\\",\\n        \\\"javaType\\\":\\\"String\\\",\\n        \\\"jdbcType\\\":\\\"VARCHAR\\\",\\n        \\\"name\\\":\\\"联系电话\\\",\\n        \\\"type\\\":\\\"input\\\",\\n        \\\"length\\\":\\\"255\\\",\\n        \\\"isShow\\\":\\\"true\\\"\\n        }\\n        ,{\\n        \\\"model\\\":\\\"content\\\",\\n        \\\"key\\\":\\\"CONTENT\\\",\\n        \\\"field\\\":\\\"CONTENT\\\",\\n        \\\"javaType\\\":\\\"String\\\",\\n        \\\"jdbcType\\\":\\\"VARCHAR\\\",\\n        \\\"name\\\":\\\"留言\\\",\\n        \\\"type\\\":\\\"textarea\\\",\\n        \\\"length\\\":\\\"255\\\",\\n        \\\"isShow\\\":\\\"false\\\"\\n        }\\n]\\n\\n', 'form', NULL, NULL, NULL, NULL, 0, 0);\n");
			//创建业务数据表
			if (CollUtil.isEmpty((Iterable<?>)modelBiz.excuteSql("SHOW TABLES LIKE 'mdiy_form_message' "))){
				modelBiz.excuteSql("-- MESSAGE\n" +
						"    CREATE TABLE `MDIY_FORM_MESSAGE` (\n" +
						"        `id` BIGINT(11) UNSIGNED NOT NULL AUTO_INCREMENT,\n" +
						"        `LEAVE_PHONE` VARCHAR(255) DEFAULT NULL COMMENT '联系电话',\n" +
						"        `CONTENT` VARCHAR(255) DEFAULT NULL COMMENT '留言',\n" +
						"        `LEAVE_NAME` VARCHAR(255) DEFAULT NULL COMMENT '称呼姓名',\n" +
						"        \n" +
						"        `CREATE_DATE` DATETIME DEFAULT NULL COMMENT '创建时间',\n" +
						"        `CREATE_BY` VARCHAR(50) DEFAULT NULL COMMENT '创建人',\n" +
						"        `UPDATE_DATE` DATETIME DEFAULT NULL COMMENT '修改时间',\n" +
						"        `UPDATE_BY` VARCHAR(50) DEFAULT NULL COMMENT '修改人',\n" +
						"        `DEL` INT(1) DEFAULT 0 COMMENT '删除标记' ,\n" +
						"     PRIMARY KEY (`ID`) USING BTREE \n" +
						"    ) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='留言板'");
			}else {
				LOG.warn("mdiy_form_message表已存在");
			}
		}else {
			LOG.warn("留言板已存在，不用重复插入");
		}

		if (CollUtil.isEmpty((Iterable<?>) modelBiz.excuteSql("select id FROM mdiy_page WHERE page_title = '留言板'"))) {
			//设置mdiy_page
			modelBiz.excuteSql("INSERT INTO `mdiy_page` (`PAGE_MODEL_ID`, `PAGE_PATH`, `PAGE_TITLE`, `PAGE_TYPE`, `PAGE_KEY`, `NOT_DEL`, `DEL`, `CREATE_DATE`, `CREATE_BY`, `UPDATE_BY`, `UPDATE_DATE`) VALUES (NULL, 'message.htm', '留言板', 'cms', 'message', 0, 0, '2022-04-02 11:53:17', '81', NULL, '2022-04-02 11:53:17');");
		}else {
			LOG.warn("留言板已存在，不用重复插入");
		}


	}
}
