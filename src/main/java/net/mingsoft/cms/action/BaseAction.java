
package net.mingsoft.cms.action;

import java.util.MissingResourceException;


public class BaseAction extends net.mingsoft.basic.action.BaseAction{
    @Override
    protected String getResString(String key) {
        // TODO Auto-generated method stub
        String str = "";
        try {
            str = super.getResString(key);
        } catch (MissingResourceException e) {
            str = getLocaleString(key,net.mingsoft.cms.constant.Const.RESOURCES);
        }

        return str;
    }
}
