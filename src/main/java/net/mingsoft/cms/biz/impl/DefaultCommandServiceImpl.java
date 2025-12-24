package net.mingsoft.cms.biz.impl;

import net.mingsoft.cms.biz.IDynamicCommandService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

/**
 * @ClassName net.mingsoft.cms.biz.impl.DefaultCommandServiceImpl
 * @Description
 * @Author yanx
 * @Date 2025/12/1
 **/
@Service("defaultCommandService")
public class DefaultCommandServiceImpl implements IDynamicCommandService {

    @Override
    public Map<String, Object> doFind(Map params) {
        /**
         * 从params中找到自定义参数，执行逻辑返回数据给动态指令即可
         */
        return new HashMap<>(){{
            put("value1", "");
            put("value2", "");
        }};
    }
}
