package cn.com.dfpv.dealer.biz.impl;

import cn.com.dfpv.dealer.biz.IRegionBiz;
import cn.com.dfpv.dealer.dao.IRegionDao;
import net.mingsoft.base.biz.impl.BaseBizImpl;
import net.mingsoft.base.dao.IBaseDao;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service("regionBizImpl")
@Transactional
public class RegionBizImpl extends BaseBizImpl implements IRegionBiz {

    @Autowired
    IRegionDao iRegionDao;

    @Override
    protected IBaseDao getDao() {
        return iRegionDao;
    }
    
}
