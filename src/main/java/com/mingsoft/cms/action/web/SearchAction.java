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
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Map.Entry;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import com.mingsoft.base.constant.Const;
import com.mingsoft.basic.action.BaseAction;
import com.mingsoft.basic.biz.IColumnBiz;
import com.mingsoft.basic.entity.ColumnEntity;
import com.mingsoft.cms.biz.IArticleBiz;
import com.mingsoft.cms.util.CmsParserUtil;
import com.mingsoft.mdiy.biz.IContentModelBiz;
import com.mingsoft.mdiy.biz.IContentModelFieldBiz;
import com.mingsoft.mdiy.biz.ISearchBiz;
import com.mingsoft.mdiy.entity.ContentModelFieldEntity;
import com.mingsoft.mdiy.entity.SearchEntity;
import org.apache.commons.lang3.StringUtils;

import cn.hutool.core.text.UnicodeUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.PageUtil;
import freemarker.core.ParseException;
import freemarker.template.MalformedTemplateNameException;
import freemarker.template.TemplateNotFoundException;
import net.mingsoft.basic.util.BasicUtil;
import net.mingsoft.mdiy.util.ParserUtil;

/**
 * 根据搜索结果动态解析模版内容
 * @author 铭飞开源团队-Administrator  
 * @date 2018年12月18日
 */
@Controller(value = "webSearchAction")
@RequestMapping("/cms")
public class SearchAction extends BaseAction {

	/**
	 * 栏目编号;
	 */
	public static final String SEARCH = "search";
	
	/**
	 * 栏目编号;
	 */
	public static final String BASIC_TITLE = "basic_title";
	
	/**
	 * 注入文章业务层
	 */
	@Autowired
	private IArticleBiz articleBiz;

	/**
	 * 注入搜索业务层
	 */
	@Autowired
	private ISearchBiz searchBiz;

	/**
	 * 注入栏目业务层
	 */
	@Autowired
	private IColumnBiz columnBiz;
	/**
	 * 实现前端页面的文章搜索
	 * 
	 * @param request
	 * @param searchId
	 *            搜索id
	 * @param response
	 */
	@RequestMapping(value = "/{searchId}/search")
	@ResponseBody
	public void search(HttpServletRequest request, @PathVariable int searchId, HttpServletResponse response) {
		SearchEntity _search = new SearchEntity();
		_search.setAppId(BasicUtil.getAppId());
		_search.setSearchId(searchId);
		// 获取对应搜索模型
		SearchEntity search = (SearchEntity) searchBiz.getEntity(_search); 
		//判断当前搜索是否有模板文件
		if (ObjectUtil.isNull(search)) {
			this.outJson(response, false);
		}
		Map map = BasicUtil.assemblyRequestMap();
		// 读取请求字段
		Map<String, String[]> field =  request.getParameterMap(); 
		Map<String, String> basicField = getMapByProperties(com.mingsoft.mdiy.constant.Const.BASIC_FIELD);
		// 文章字段集合
		Map<String, Object> articleFieldName = new HashMap<String, Object>();
		// 遍历取字段集合
		if (field != null) {
			for (Entry<String, String[]> entry : field.entrySet()) {
				if (entry != null) {
					String value = entry.getValue()[0]; // 处理由get方法请求中文乱码问题
					if (ObjectUtil.isNull(value)) {
						continue;
					}
					if (request.getMethod().equals(RequestMethod.GET)) { // 如果是get方法需要将请求地址参数转吗
						try {
							value = new String(value.getBytes("ISO-8859-1"),Const.UTF8);
						} catch (UnsupportedEncodingException e) {
							// TODO Auto-generated catch block
							e.printStackTrace();
						}
					}
					// 若为文章字段，则保存至文章字段集合；否则保存至自定义字段集合
					if (ObjectUtil.isNotNull(basicField.get(entry.getKey())) && ObjectUtil.isNotNull(value)) {
						articleFieldName.put(entry.getKey(), value);
					} 
				}
			}
		}
		Map whereMap = this.searchMap(articleFieldName, null, null);
		// 获取符合条件的文章总数
		int count = articleBiz.getSearchCount(null, whereMap, BasicUtil.getAppId(), null);
		int typeId = BasicUtil.getInt("categoryId",0);
		//根据栏目确定模版
		if(typeId>0){
			ColumnEntity column = (ColumnEntity) columnBiz.getEntity(Integer.parseInt(map.get("typeid")+""));
			map.put(ParserUtil.COLUMN, column);
			//设置栏目编号
			map.put(ParserUtil.TYPE_ID, typeId);
		}
		int size = BasicUtil.getInt(ParserUtil.SIZE,10);
		//获取总数
		map.put("total", PageUtil.totalPage(count, size));
		map.put("rcount", size);
		//设置列表当前页
		map.put(ParserUtil.PAGE_NO, BasicUtil.getInt(ParserUtil.PAGE_NO,1));
		
		map.put(ParserUtil.URL, BasicUtil.getUrl());
		Map searchMap = new HashMap<>();
		searchMap.put(BASIC_TITLE, BasicUtil.getString(BASIC_TITLE));
		map.put(SEARCH, searchMap);
		//动态解析
		map.put(ParserUtil.IS_DO,true);
		//解析后的内容
		String content = "";
		try {
			//根据模板路径，参数生成
			content = CmsParserUtil.generate(search.getSearchTemplets(),map, isMobileDevice(request));
		} catch (TemplateNotFoundException e) {
			e.printStackTrace();
		} catch (MalformedTemplateNameException e) {
			e.printStackTrace();
		} catch (ParseException e) {
			e.printStackTrace();
		} catch (IOException e) {
			e.printStackTrace();
		}
		this.outString(response, content);
	}
	/**
	 * 实现前端页面的文章搜索
	 * 
	 * @param request
	 * @param searchId
	 *            搜索id
	 * @param response
	 */
//	@RequestMapping(value = "/{searchId}/search1")
//	@ResponseBody
//	public void search(HttpServletRequest request, @PathVariable int searchId, HttpServletResponse response,String str) {
//
//		Map<String, String> basicField = getMapByProperties(com.mingsoft.mdiy.constant.Const.BASIC_FIELD);
//		Map<String, String[]> field = new HashMap<String, String[]>();
//		AppEntity app = BasicUtil.getApp();
//		SearchEntity _search = new SearchEntity();
//		_search.setAppId(app.getAppId());
//		_search.setSearchId(searchId);
//		SearchEntity search = (SearchEntity) searchBiz.getEntity(_search); // 获取对应搜索模型
//		if (search==null) {
//			this.outJson(response, false);
//		}
//		// 站点生成后保存的html地址
//		String webSiteTmpPath = getRealPath(request, "html") + File.separator + app.getAppId() + File.separator;
//		// 获取系统模版存放物理路径
//		String tmpPath = getRealPath(request, ParserUtil.TEMPLATES) + File.separator + app.getAppId() + File.separator + app.getAppStyle();
//		// 排序参数格式 字段名称-方式
//		String sort = request.getParameter("sort");
//		Map<String, String> sortMap = null;
//		if (!StringUtils.isBlank(sort) && sort.indexOf("-") > 0) {
//			sortMap = new HashMap();
//			String[] tmp = sort.split("-");
//			sortMap.put("order", tmp[0]);
//			sortMap.put("by", tmp[1]);
//		}
//		field = request.getParameterMap(); // 读取请求字段
//		// 获取当前页码
//		Integer pageNo = this.getPageNo(request);
//		// 获取栏目ID
//		int categoryId = BasicUtil.getInt("categoryId");
//		ColumnEntity column = null; // 当前栏目
//		ContentModelEntity contentModel = null; // 栏目对应模型
//		List fieldList = null; // 栏目对应字段
//		// 若栏目ID不为空，则选择了栏目
//		column = (ColumnEntity) columnBiz.getEntity(categoryId);
//		// 获取表单类型的id
//		if (column != null) {
//			contentModel = (ContentModelEntity) contentModelBiz.getEntity(column.getColumnContentModelId());
//			if (contentModel != null) {
//				fieldList = fieldBiz.queryListByCmid(contentModel.getCmId());
//			}
//		}
//		String templateName = "";
//		if (isMobileDevice(request) && !StringUtils.isBlank(app.getAppMobileStyle())) {
//			// 根据站点id组装站点信息路径 格式：templets／站点ID/模版风格
//			webSiteTmpPath += app.getAppMobileStyle() + File.separator + "search.html";
//			templateName = app.getAppMobileStyle() + File.separator + "search.htm";
//		} else {
//			webSiteTmpPath += "search.html";
//			templateName = "search.htm";
//		}
//		// 文章字段集合
//		Map<String, Object> articleFieldName = new HashMap<String, Object>();
//		// 自定义字段集合
//		Map<String, String> diyFieldName = new HashMap<String, String>();
//		// 遍历取字段集合
//		String value = null;
//		if (field != null) {
//			for (Entry<String, String[]> entry : field.entrySet()) {
//				if (entry != null) {
//					value = entry.getValue()[0]; // 处理由get方法请求中文乱码问题
//					if (StringUtils.isBlank(value)) {
//						continue;
//					}
//					if (request.getMethod().equals(RequestMethod.GET)) { // 如果是get方法需要将请求地址参数转吗
//						value = StringUtil.isoToUTF8(value);
//					}
//					// 若为文章字段，则保存至文章字段集合；否则保存至自定义字段集合
//					if (!StringUtils.isBlank(basicField.get(entry.getKey())) && !StringUtils.isBlank(value)) {
//						articleFieldName.put(entry.getKey(), value);
//					} else {
//						if (!StringUtils.isBlank(value)) {
//							diyFieldName.put(entry.getKey(), value);
//						}
//					}
//				}
//			}
//		}
//		ArticleEntity article = new ArticleEntity();
//		article.setBasicTitle(value);
//		int[] basicCategoryIds = null;
//		if(categoryId > 0){
//			 basicCategoryIds = columnBiz.queryChildrenCategoryIds(categoryId, BasicUtil.getAppId(),BasicUtil.getModelCodeId(ModelCode.CMS_COLUMN));
//		}
//		//获取搜索的总数
//		List<ArticleEntity> articleList = null;articleList = articleBiz.query(app.getAppId(), basicCategoryIds, null, null, null, true, null,null, article);
//		//1、设置模板文件夹路径
//		FileTemplateLoader ft;
//		StringWriter writer = new StringWriter();
//		TagParser tag = null;
//		String content = null;
//		try {
//			ft = new FileTemplateLoader(new File(tmpPath));
//			Configuration cfg = new Configuration();
//			cfg.setTemplateLoader(ft);
//			//2、读取模板文件
//			Template template = cfg.getTemplate(templateName, Const.UTF8);
//			Map<String,Object> parserParams = new HashMap<String,Object>();
//			//设置搜索的标签
//			Map<String,Object> searchParams = new HashMap<String,Object>();
//			searchParams.put("basic_title", value);
//			parserParams.put("title", value);
//			parserParams.put("pageNumber", pageNo);
//			parserParams.put("search", searchParams);
//			parserParams.put("column", column);
//			try {
//				template.process(null, writer);
//				tag = new TagParser(writer.toString(),parserParams);
//				parserParams.put("size", tag.getPageSize());
//				//设置分页的起始位置
//				tag = new TagParser(writer.toString(),parserParams);
//				// 读取列表模版地址
//				 content = tag.rendering(parserParams);
//				 this.outString(response, content);
//			} catch (TemplateException e) {
//				e.printStackTrace();
//			}
//		} catch (IOException e) {
//			e.printStackTrace();
//			this.outJson(response, false);
//		}
//	}

	/**
	 * 动态组织查询where条件 获取查询条件的Map key:字段名 value:List 字段的各种判断值 list[0]:是否为自定义字段
	 * list[1]:是否为整形 list[2]:是否是等值查询 list[3]:字段的值
	 * 
	 * @param articleField
	 *            文章字段
	 * @param diyFieldName
	 *            动态字段
	 * @param fields
	 *            模型对应的字段类型
	 * @return
	 */
	@SuppressWarnings({ "rawtypes", "unchecked" })
	private Map<String, List> searchMap(Map<String, Object> articleField, Map<String, String> diyFieldName,
			List fields) {
		Map<String, List> map = new HashMap<String, List>();

		// 遍历文章中的字段
		for (Iterator iter = articleField.keySet().iterator(); iter.hasNext();) {
			String key = iter.next().toString();
			String fieldValue = articleField.get(key).toString();
			List list = new ArrayList();
			List listValue = new ArrayList();
			// 是否为自定义字段
			list.add(false);

			// 是否是数字类型，true:不是
			list.add(true);
			// 是否是模糊查询3
			list.add(true);
			// 字段值
			listValue.add(articleField.get(key));
			list.add(listValue);
			map.put(key, list);
		}

		// 遍历字段自定义字段
//		for (Iterator iter = diyFieldName.keySet().iterator(); iter.hasNext();) {
//			String key = iter.next().toString();
//			String fieldValue = diyFieldName.get(key);
//			// 获取字段实体
//			ContentModelFieldEntity field = this.get(key, fields);
//			if (field != null) {
//				List list = new ArrayList();
//				// 是否为自定义字段0
//				list.add(0, true);
//				List listValue = new ArrayList();
//				// 字段的值
//				if (field.getFieldType() == IContentModelFieldBiz.INT || field.getFieldType() == IContentModelFieldBiz.FLOAT) {
//					// 判断是否为区间查询
//
//					if (diyFieldName.get(key).toString().indexOf("-") > 0) {
//						String[] values = fieldValue.toString().split("-");
//						// 是否是数字类型，false:是
//						list.add(false);
//						// 是否是区间比较 false:是
//						list.add(false);
//						// 字段值1
//						listValue.add(values[0]);
//						listValue.add(values[1]);
//					} else {
//						// 是否是数字类型，false:是2
//						list.add(false);
//						// 是否是区间比较 true:不是3
//						list.add(true);
//						// 字段值 1
//						listValue.add(fieldValue);
//					}
//				} else {
//					// 是否是数字类型，true:不是2
//					list.add(true);
//					list.add(false);
//					// 字段值 1
//					listValue.add(fieldValue);
//				}
//				list.add(listValue);
//				map.put(key, list);
//			}
//		}
		return map;
	}

	/**
	 * 根据字段名称获取字段类型
	 * 
	 * @param columnName
	 *            字段名称
	 * @return 字段实体
	 */
	private ContentModelFieldEntity get(String columnName, List<ContentModelFieldEntity> fields) {
		if (fields == null) {
			return null;
		}
		for (ContentModelFieldEntity field : fields) {
			if (field.getFieldFieldName().equals(columnName)) {
				return field;
			}
		}
		return null;
	}

}