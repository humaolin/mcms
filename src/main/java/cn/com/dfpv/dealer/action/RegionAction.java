package cn.com.dfpv.dealer.action;

import cn.com.dfpv.dealer.biz.IRegionBiz;
import cn.com.dfpv.dealer.entity.RegionEntity;
import io.swagger.annotations.Api;
import net.mingsoft.base.entity.ResultData;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

@Api(value = "区域接口")
@Controller("regionAction")
@RequestMapping("/${ms.manager.path}/region")
public class RegionAction extends BaseAction {

    @Autowired
    IRegionBiz iRegionBiz;

    @GetMapping("list")
    @ResponseBody
    public ResultData list(@RequestBody RegionEntity regionEntity) {
        List data = iRegionBiz.query(regionEntity);
        return ResultData.build().success(data);
    }
}
