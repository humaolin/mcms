package com.mingsoft.cms.util;

import java.io.File;
import java.io.IOException;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;

import com.mingsoft.base.constant.Const;
import com.mingsoft.basic.entity.ColumnEntity;
import com.mingsoft.cms.bean.ColumnArticleIdBean;
import com.mingsoft.mdiy.biz.IContentModelBiz;
import com.mingsoft.mdiy.entity.ContentModelEntity;

import cn.hutool.core.io.FileUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.PageUtil;
import freemarker.cache.FileTemplateLoader;
import freemarker.core.ParseException;
import freemarker.template.Configuration;
import freemarker.template.MalformedTemplateNameException;
import freemarker.template.Template;
import freemarker.template.TemplateException;
import freemarker.template.TemplateNotFoundException;
import net.mingsoft.basic.util.BasicUtil;
import net.mingsoft.basic.util.SpringUtil;
import net.mingsoft.mdiy.parser.TagParser;

public class ParserUtil {

	/**
	 * 存放模版的文件夹
	 */
	public static final String TEMPLATES = "templets";
	/**
	 * 静态文件生成路径;例如：mcms/html/1
	 */
	public static final String HTML = "html";
	/**
	 * 移动端生成的目录
	 */
	public static final String MOBILE = "m";
	/**
	 * index
	 */
	public static final String INDEX = "index";
	/**
	 * 文件夹路径名;例如：1/58/71.html
	 */
	public static final String HTML_SUFFIX = ".html";
	/**
	 * 生成的静态列表页面名;例如：list-1.html
	 */
	public static final String PAGE_LIST = "list-";
	/**
	 * 模版文件后缀名;例如：index.htm
	 */
	public static final String HTM_SUFFIX = ".htm";
	/**
	 * 文章列表显示的条数;例如：size=6 
	 */
	public static final String SIZE = "size";
	/**
	 * 文章列表页的当前页数;
	 */
	public static final String PAGE_NUMBER = "pageNumber";
	/**
	 * 自定义模型表名;
	 */
	public static final String TABLE_NAME = "tableName";
	/**
	 * 基础表编号
	 */
	public static final String ID = "id";
	/**
	 * 上一篇文章编号;
	 */
	public static final String PRE_ID = "preId";
	/**
	 * 下一篇文章编号;
	 */
	public static final String NEXT_ID = "nextId";
	/**
	 * 下一篇文章编号;
	 */
	public static final String COLUMN = "column";
	public static Configuration cfg = new Configuration();

	public static FileTemplateLoader ftl = null;

	/**
	 * 指定模板，指定路径进行生成静态页面，会自定识别pc与移动端
	 * 
	 * @param templatePath
	 *            模板路径
	 * @param targetPath
	 *            生成后的路径，默认生成的html文件，所以不能带.html后缀，
	 * @throws IOException
	 */
	public static void generate(String templatePath, String targetPath) throws IOException {
		Map map = new HashMap();
		String content = ParserUtil.generate(templatePath, map, false);
		FileUtil.writeString(content, ParserUtil.buildHtmlPath(targetPath), Const.UTF8);
		// 生成移动页面
		if (ObjectUtil.isNotNull(BasicUtil.getApp().getAppMobileStyle())) {
			// 手机端m
			map.put(ParserUtil.MOBILE, BasicUtil.getApp().getAppMobileStyle());
			content = ParserUtil.generate(templatePath, map, true);
			FileUtil.writeString(content, ParserUtil.buildMobileHtmlPath(targetPath), Const.UTF8);
		}
	}

	/**
	 * 生成静态列表页
	 * 
	 * @param template
	 * @param column
	 * @param articleIdTotal
	 * @param mobile
	 * @return
	 * @throws IOException
	 * @throws ParseException
	 * @throws MalformedTemplateNameException
	 * @throws TemplateNotFoundException
	 */
	public static void generateList(ColumnEntity column, int articleIdTotal)
			throws TemplateNotFoundException, MalformedTemplateNameException, ParseException, IOException {
		// 只初始化一次cfg
		if (ftl == null) {
			ftl = new FileTemplateLoader(new File(ParserUtil.buildTempletPath()));
			cfg.setTemplateLoader(ftl);
		}
		// 移动端模板
		Template mobileTemplate = cfg.getTemplate(
				BasicUtil.getApp().getAppMobileStyle() + File.separator + column.getColumnListUrl(), Const.UTF8);
		// pc端模板
		Template template = cfg.getTemplate(File.separator + column.getColumnListUrl(), Const.UTF8);

		Map parserParams = new HashMap();
		StringWriter writer = new StringWriter();
		try {
			// 为了分页添加column,判断栏目是否为父栏目
			parserParams.put(COLUMN, column);
			template.process(null, writer);

			TagParser tag = new TagParser(writer.toString());

			int totalPageSize = PageUtil.totalPage(articleIdTotal, tag.getPageSize());
			parserParams.put(SIZE, tag.getPageSize());

			String columnListPath;
			String mobilePath;

			// 遍历分页
			for (int i = 0; i < totalPageSize; i++) {
				if (i == 0) {
					// 数据库中第一页是从开始0*size
					// 首页路径index.html
					mobilePath = ParserUtil
							.buildMobileHtmlPath(column.getColumnPath() + File.separator + ParserUtil.INDEX);
					columnListPath = ParserUtil
							.buildHtmlPath(column.getColumnPath() + File.separator + ParserUtil.INDEX);
				} else {
					// 其他路径list-2.html
					mobilePath = ParserUtil.buildMobileHtmlPath(
							column.getColumnPath() + File.separator + ParserUtil.PAGE_LIST + (i + 1));
					columnListPath = ParserUtil
							.buildHtmlPath(column.getColumnPath() + File.separator + ParserUtil.PAGE_LIST + (i + 1));
				}
				// 设置分页的起始位置
				parserParams.put(PAGE_NUMBER, i);

				// 读取列表模版地址
				String content = tag.rendering(parserParams);

				FileUtil.writeString(content, columnListPath, Const.UTF8);

				// 判断是手机端生成还是pc端,防止重复生成
				if (ObjectUtil.isNotNull(BasicUtil.getApp().getAppMobileStyle())) {
					mobileTemplate.process(null, writer);
					tag = new TagParser(writer.toString());
					// 将tag.getContent()写入路径
					FileUtil.writeString(content, mobilePath, Const.UTF8);
				}

			}

		} catch (TemplateException e) {
			e.printStackTrace();
		}
	}

	/**
	 * 生成内容
	 * 
	 * @param articleIdList
	 *            文章集合
	 * @return
	 * @throws IOException
	 * @throws ParseException
	 * @throws MalformedTemplateNameException
	 * @throws TemplateNotFoundException
	 */
	public static void generateBasic(List<ColumnArticleIdBean> articleIdList)
			throws TemplateNotFoundException, MalformedTemplateNameException, ParseException, IOException {

		Map<Object, Object> contentModelMap = new HashMap<Object, Object>();
		ContentModelEntity contentModel = null;
		String writePath = null;
		// 记录已经生成了文章编号
		List<Integer> generateIds = new ArrayList<>();
		// 生成文档
		for (int ai = 0; ai < articleIdList.size();) {
			// 文章编号
			int articleId = articleIdList.get(ai).getArticleId();
			// 文章的栏目路径
			String articleColumnPath = articleIdList.get(ai).getColumnPath();
			// 文章的模板路径
			String columnUrl = articleIdList.get(ai).getColumnUrl();
			// 文章的栏目模型编号
			int columnContentModelId = articleIdList.get(ai).getColumnContentModelId();
			// 文章是否已经生成了，生成了就跳过
			if (generateIds.contains(articleId)) {
				ai++;
				continue;
			}

			// 判断文件是否存在，若不存在弹出返回信息
			if (!FileUtil.exist(ParserUtil.buildTempletPath(columnUrl))) {
				ai++;
				continue;
			}
			// 将
			generateIds.add(articleId);
			// 组合文章路径如:html/站点id/栏目id/文章id.html
			writePath = ParserUtil.buildHtmlPath(articleColumnPath + File.separator + articleId);
			Map<String, Object> parserParams = new HashMap<String, Object>();
			// 判断当前栏目是否有自定义模型
			if (columnContentModelId > 0) {
				// 通过当前栏目的模型编号获取，自定义模型表名
				if (contentModelMap.containsKey(columnContentModelId)) {
					parserParams.put(TABLE_NAME, contentModel.getCmTableName());
				} else {
					// 通过栏目模型编号获取自定义模型实体
					contentModel = (ContentModelEntity) SpringUtil.getBean(IContentModelBiz.class)
							.getEntity(columnContentModelId);
					// 将自定义模型编号设置为key值
					contentModelMap.put(columnContentModelId, contentModel.getCmTableName());
					parserParams.put(TABLE_NAME, contentModel.getCmTableName());
				}
			}

			parserParams.put(ID, articleId);
			// 第一篇文章没有上一篇
			if (ai > 0) {
				parserParams.put(PRE_ID, articleIdList.get(ai - 1).getArticleId());
			}
			// 最后一篇文章没有下一篇
			if (ai + 1 < articleIdList.size()) {
				parserParams.put(NEXT_ID, articleIdList.get(ai + 1).getArticleId());
			}

			String content = ParserUtil.generate(articleIdList.get(ai).getColumnUrl(), parserParams, false);
			FileUtil.writeString(content, writePath, Const.UTF8);

			// 手机端
			if (StringUtils.isNotEmpty(BasicUtil.getApp().getAppMobileStyle())) {
				writePath = ParserUtil.buildMobileHtmlPath(articleColumnPath + File.separator + articleId);
				// 判断文件是否存在，若不存在弹出返回信息
				if (!FileUtil.exist(ParserUtil.buildTempletPath(MOBILE + File.separator + columnUrl))) {
					ai++;
					continue;
				}
				parserParams.put(MOBILE, BasicUtil.getApp().getAppMobileStyle());
				content = ParserUtil.generate(articleIdList.get(ai).getColumnUrl(), parserParams, true);
				FileUtil.writeString(content, writePath, Const.UTF8);
			}
			ai++;
		}
	}

	/**
	 * 根据模板路径，参数生成，主要提供给动态解析模板内容
	 * 
	 * @param templatePath
	 *            模板路径
	 * @param params
	 *            参数
	 * @param isMobile
	 *            是否是移动端
	 * @return
	 * @throws TemplateNotFoundException
	 * @throws MalformedTemplateNameException
	 * @throws ParseException
	 * @throws IOException
	 */
	public static String generate(String templatePath, Map params, boolean isMobile)
			throws TemplateNotFoundException, MalformedTemplateNameException, ParseException, IOException {
		if (ftl == null) {
			ftl = new FileTemplateLoader(new File(ParserUtil.buildTempletPath()));
			cfg.setTemplateLoader(ftl);
		}
		// 读取模板文件
		Template template = cfg.getTemplate(
				isMobile ? (BasicUtil.getApp().getAppMobileStyle() + File.separator + templatePath) : "" + templatePath, Const.UTF8);
		// pc端内容
		StringWriter writer = new StringWriter();
		TagParser tag = null;
		String content = null;
		try {
			template.process(null, writer);
			tag = new TagParser(writer.toString(), params);
			content = tag.rendering();
			return content;
		} catch (TemplateException e) {
			e.printStackTrace();
		}
		return null;
	}

	/**
	 * 拼接模板文件路径
	 * 
	 * @return
	 */
	public static String buildTempletPath() {
		return ParserUtil.buildTempletPath(null);
	}

	/**
	 * 拼接模板文件路径
	 * 
	 * @return
	 */
	public static String buildTempletPath(String path) {
		return BasicUtil.getRealPath(TEMPLATES) + File.separator + BasicUtil.getAppId() + File.separator
				+ BasicUtil.getApp().getAppStyle() + (path != null ? (File.separator + path) : "");
	}

	/**
	 * 拼接移动端生成后的地址
	 * 
	 * @return
	 */
	public static String buildMobileHtmlPath(String path) {
		return BasicUtil.getRealPath(HTML) + File.separator + BasicUtil.getAppId() + File.separator + MOBILE
				+ File.separator + path + HTML_SUFFIX;
	}

	/**
	 * 拼接生成后的路径地址
	 * 
	 * @return
	 */
	public static String buildHtmlPath(String path) {
		return BasicUtil.getRealPath(HTML) + File.separator + BasicUtil.getAppId() + File.separator + path
				+ HTML_SUFFIX;
	}
}
