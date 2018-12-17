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


import java.io.File;
import java.io.IOException;
import java.io.StringWriter;
import java.util.HashMap;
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
import com.mingsoft.util.StringUtil;

import cn.hutool.core.io.FileUtil;
import cn.hutool.core.util.ObjectUtil;
import freemarker.cache.FileTemplateLoader;
import freemarker.template.Configuration;
import freemarker.template.Template;
import freemarker.template.TemplateException;
import net.mingsoft.basic.util.BasicUtil;
import net.mingsoft.mdiy.parser.TagParser;

/**
 * 
 * 
 * 
 * <p>
 * <b>铭飞科技</b>
 * </p>
 * 
 * <p>
 * Copyright: Copyright (c) 2014 - 2015
 * </p>
 * 
 * @author killfen
 * 
 * <p>
 * Comments:该类作废，自定义页面请调用对应模块下面的DynamicPageAction
 * </p>
 * 
 * <p>
 * Create Date:2015-4-20
 * </p>
 * 
 * <p>
 * Modification history:动态生成页面，需要后台配置自定义页数据
 * </p>
 */
@Controller("dynamicPageAction")
@RequestMapping("/mcms")
public class MCmsAction extends com.mingsoft.mdiy.action.BaseAction{
	
	
	/**
	 * 替换时间的字符
	 */
	private String date = "{date/}";
	/**
	 * 替换主机地址
	 */
	private String host = "{host/}"; 
	
	
	//该类作废，自定义页面路径请填写对应模块下面的DynamicPageAction的路径
	//如商城就为:/mall/{key}.do
	/**
	 * 前段会员中心所有页面都可以使用该方法 请求地址例如：　／{diy}.do,例如登陆界面，与注册界面都可以使用
	 * 
	 * @param key
	 */
	@RequestMapping("/{diy}.do")
	@ExceptionHandler(java.lang.NullPointerException.class) 
	public void diy(@PathVariable(value = "diy") String diy, HttpServletRequest req, HttpServletResponse resp) {
		String people = "people";
		AppEntity app = BasicUtil.getApp();
		Map<String,Object> map = new HashMap<String,Object>();
		String templetsPath = BasicUtil.getRealPath("templets") + File.separator + app.getAppId() + File.separator + app.getAppStyle()+File.separator;
		//设置当前模板路径templets/1/**/login.htm
		String templetNamePath; 
		//设置当前模板名login.htm
		String templetName;
		// 移动端与pc端分离
		if (isMobileDevice(req) && !StringUtil.isBlank(app.getAppMobileStyle())) {
			// 对模板内容进行解析m
			map.put("m", app.getAppMobileStyle());
			templetNamePath = templetsPath + app.getAppMobileStyle() + File.separator + people + diy+".htm";
			templetName = app.getAppMobileStyle() + File.separator + people + File.separator + diy+".htm";
		}else{
			templetNamePath = templetsPath + people + File.separator + diy + ".htm";
			templetName = people + File.separator + diy+".htm";
		}
		//判断模板是否存在
		File file = new File(templetNamePath);
		if(!file.exists()){
			this.outString(resp, this.getResString("err.not.exist","mcms/"+diy));
			return;
		} 
		try {
			FileTemplateLoader ft = new FileTemplateLoader(new File(templetsPath));
			Configuration cfg = new Configuration();
			cfg.setTemplateLoader(ft);
			try {
				Template template = cfg.getTemplate(templetName,"UTF-8");
				StringWriter writer = new StringWriter();
				try {
					template.process(null, writer);
					TagParser tag = new TagParser(writer.toString());
					String content = tag.rendering(map);
					this.outString(resp, content);
				} catch (TemplateException e) {
					e.printStackTrace();
				}
			} catch (IOException e) {
				e.printStackTrace();
			}
		} catch (IOException e) {
			e.printStackTrace();
		}
		//增加时间
//		content =  content.replace(date, StringUtil.getDateSimpleStr());
//		content =  content.replace(host, this.getApp(req).getAppHostUrl());
//		this.outString(resp, content);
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