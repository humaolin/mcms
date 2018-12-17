/**
The MIT License (MIT) * Copyright (c) 2016 铭飞科技(mingsoft.net)

 * Permission is hereby granted, free of charge, to any person obtaining a copy of
 * this software and associated documentation files (the "Software"), to deal in
 * the Software without restriction, including without limitation the rights to
 * use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of
 * the Software, and to permit persons to whom the Software is furnished to do so,
 * subject to the following conditions:

 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.

 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS
 * FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR
 * COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
 * IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
 * CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
 */

package com.mingsoft.cms.action.web;


import java.io.IOException;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.mingsoft.basic.entity.AppEntity;
import com.mingsoft.cms.util.ParserUtil;
import com.mingsoft.mdiy.biz.IPageBiz;
import com.mingsoft.mdiy.entity.PageEntity;

import cn.hutool.core.util.ObjectUtil;
import net.mingsoft.basic.util.BasicUtil;

/**
 * 动态生成页面，需要后台配置自定义页数据
 * @author 铭飞开源团队  
 * @date 2018年12月17日
 */
@Controller("dynamicPageAction")
@RequestMapping("/mcms")
public class MCmsAction extends com.mingsoft.mdiy.action.BaseAction{
	
	

	/**
	 * 自定义页面业务层
	 */
	@Autowired
	private IPageBiz pageBiz; 
	
	/**
	 * 移动端生成的目录
	 */
	public static final String MOBILE = "m";
	
	
	//如商城就为:/mall/{key}.do
	/**
	 * 前段会员中心所有页面都可以使用该方法 请求地址例如：　／{diy}.do,例如登陆界面，与注册界面都可以使用
	 * 
	 * @param key
	 */
	@RequestMapping("/{diy}.do")
	@ExceptionHandler(java.lang.NullPointerException.class) 
	public void diy(@PathVariable(value = "diy") String diy, HttpServletRequest req, HttpServletResponse resp) {
		String content="";
		AppEntity app = new AppEntity();
		boolean isMobile = false;
		PageEntity page = new PageEntity();
		page.setPageKey(diy);
		PageEntity _page = (PageEntity) pageBiz.getEntity(page);
		String templateName = _page.getPagePath();
		Map map = BasicUtil.assemblyRequestMap();
		//判断该请求是否来自手机终端
		if (isMobileDevice(req) && ObjectUtil.isNotNull(app.getAppMobileStyle())) {
			//设置手机端
			isMobile = true;
			map.put(MOBILE, app.getAppMobileStyle());
		}
		try {
			content = ParserUtil.generate(templateName, BasicUtil.assemblyRequestMap(), isMobile);
		} catch (IOException e) {
			e.printStackTrace();
		}
		this.outString(resp, content);
	}
	
	/**
	 * 动态列表页
	 */
	@GetMapping("/index.do")
	public void index() {
		
	}
		
	
	/**
	 * 动态列表页
	 */
	@GetMapping("/list.do")
	public void list() {
		
	}
	
	/**
	 * 动态详情页
	 */
	@GetMapping("/view.do")
	public void view() {
		
	}
}