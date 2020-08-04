package cn.com.dfpv.dealer.action;

import java.util.MissingResourceException;

/**
 * dealer基础控制层
 * @author 你呀
 * 创建日期：2020-8-4 11:08:37<br/>
 * 历史修订：<br/>
 */
public class BaseAction extends net.mingsoft.basic.action.BaseAction{

	@Override
	protected String getResString(String key) {
		// TODO Auto-generated method stub
		String str = "";
		try {
			str = super.getResString(key);
		} catch (MissingResourceException e) {
			str = cn.com.dfpv.dealer.constant.Const.RESOURCES.getString(key);
		}

		return str;
	}

}
