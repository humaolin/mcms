package net.mingsoft.cms.biz;

import java.util.Map;

/**
 * @ClassName net.mingsoft.cms.biz.IDynamicCommandService
 * @Description
 * @Author yanx
 * @Date 2025/12/1
 **/
public interface IDynamicCommandService {

    /**
     * 根据动态标签策略，查询数据动态命令
     * @param params
     * @return
     */
    default Map<String, Object> doFind(Map params){
        return null;
    }

}
