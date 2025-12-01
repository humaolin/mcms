package net.mingsoft.cms.tags;

import cn.hutool.extra.spring.SpringUtil;
import freemarker.core.Environment;
import freemarker.ext.beans.BeansWrapper;
import freemarker.ext.beans.BeansWrapperBuilder;
import freemarker.template.*;
import net.mingsoft.cms.biz.IDynamicCommandService;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.util.Map;
import java.util.Objects;

/**
 * 动态指令: 当出现更为复杂页面（或模块化更细情况）时候，可以使用动态指令进行数据查询，并返回数据给页面进行显示。以满足需求。
 * 比如场景：
 * 某个栏目模块首页中某个小div中内容，由管理端数据库单个或多个表数据维护（非cms_content中内容）。
 *
 * 此动态指令亦可与CustomTag、IncludeExTag放一起，再次更新至ms-mdiy.jar，亦可在此项目中直接运行
 * @ClassName net.mingsoft.cms.tags.DynamicCommandDirective
 * @Description
 * @Author yanx
 * @Date 2025/12/1
 **/

/**
 * 使用方法：
 *      1、在freemarker模板中：<dynamicCommand bean="dynamicCommandService" ...其他参数></dynamicCommand>
 *      2、在工程中定义beanName=dynamicCommandService的java类，实现IDynamicCommandService接口；参见 @DefaultCommandServiceImpl示例
 *      3、前端从field.value1, field.value2...获取数据并在dynamicCommand标签之间写逻辑并渲染页面即可
 * 配置参数：
 */
public class DynamicCommandDirective implements TemplateDirectiveModel {

    private final Logger logger = LoggerFactory.getLogger(this.getClass());
    private BeansWrapper build = new BeansWrapperBuilder(Configuration.DEFAULT_INCOMPATIBLE_IMPROVEMENTS).build();
    /**
     * 动态指令变量名
     */
    private final String VARIABLE_NAME = "field";


    @Override
    public void execute(Environment environment, Map map, TemplateModel[] templateModels, TemplateDirectiveBody templateDirectiveBody) throws TemplateException, IOException {
        String beanName = Objects.toString(map.get("bean"));
        if (StringUtils.isBlank(beanName)){
            logger.info("please config bean strategy");
            return;
        }
        IDynamicCommandService dynamicCommandService = SpringUtil.getBean(beanName, IDynamicCommandService.class);
        Map<String, Object> dynamicDatas = dynamicCommandService.doFind(map);
        environment.setVariable(VARIABLE_NAME, build.wrap(dynamicDatas));
        if (templateDirectiveBody != null){
            templateDirectiveBody.render(environment.getOut());
        }else {
            throw new RuntimeException("missing body");
        }
    }
}
