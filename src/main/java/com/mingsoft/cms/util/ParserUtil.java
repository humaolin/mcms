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
import com.mingsoft.basic.entity.AppEntity;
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
	 * 生成的静态列表页面名;例如：list1.html
	 */
	public static final String PAGE_LIST = "list-";
	/**
	 * 模版文件后缀名;例如：index.html
	 */
	public static final String HTM_SUFFIX = ".htm";

	public static Configuration cfg = new Configuration();

	public static FileTemplateLoader ftl = null;

	/**
	 * 根据模板生成内容，主要提供给动态解析模板内容
	 * @param templatePath 模板路径
	 * @param map 自定义变量，可以再整个标签内部使用
	 * @return
	 * @throws IOException
	 */
	public static String generate(String templatePath,Map map) throws IOException {
		// 只初始化一次cfg
		if (ftl == null) {
			ftl = new FileTemplateLoader(new File(ParserUtil.buildTempletPath()));
			cfg.setTemplateLoader(ftl);
		}
		// 端模板
		Template template = cfg.getTemplate(File.separator + templatePath, Const.UTF8);
		
		// pc端内容
		StringWriter writer = new StringWriter();
		try {
			//生成pc页面
			template.process(null, writer);
			TagParser tag = new TagParser(writer.toString());
			String content = tag.rendering(map);
			return content;
			
		} catch (TemplateException e) {
			e.printStackTrace();
		}
		return null;
	}
	
	/**
	 * 指定模板，指定路径进行生成静态页面，会自定识别pc与移动端
	 * @param templatePath 模板路径
	 * @param targetPath 生成后的路径，默认生成的html文件，所以不能带.html后缀，
	 * @throws IOException
	 */
	public static void generate(String templatePath, String targetPath) throws IOException {
		// 只初始化一次cfg
		if (ftl == null) {
			ftl = new FileTemplateLoader(new File(ParserUtil.buildTempletPath()));
			cfg.setTemplateLoader(ftl);
		}
		// pc端模板
		Template template = cfg.getTemplate(File.separator + templatePath, Const.UTF8);
		
		Map map = new HashMap();
		// 2、读取模板文件
		// pc端内容
		StringWriter writer = new StringWriter();
		try {
			//生成pc页面
			template.process(null, writer);
			TagParser tag = new TagParser(writer.toString());
			String content = tag.rendering(map);
			FileUtil.writeString(content, ParserUtil.buildHtmlPath(targetPath), Const.UTF8);
			
			//生成移动页面
			if (ObjectUtil.isNotNull(BasicUtil.getApp().getAppMobileStyle())) {
				// 手机端m
				writer = new StringWriter();
				template = cfg.getTemplate(BasicUtil.getApp().getAppMobileStyle() + File.separator + templatePath,
						Const.UTF8);
				template.process(null, writer);
				map.put(ParserUtil.MOBILE, BasicUtil.getApp().getAppMobileStyle());
				tag = new TagParser(writer.toString());
				content = tag.rendering(map);
				FileUtil.writeString(content, ParserUtil.buildMobileHtmlPath(targetPath), Const.UTF8);
			}
		} catch (TemplateException e) {
			e.printStackTrace();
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
			parserParams.put("column", column);
			template.process(null, writer);

			TagParser tag = new TagParser(writer.toString());

			int totalPageSize = PageUtil.totalPage(articleIdTotal, tag.getPageSize());
			parserParams.put("size", tag.getPageSize());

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
				parserParams.put("pageNumber", i);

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
		if (ftl == null) {
			ftl = new FileTemplateLoader(new File(ParserUtil.buildTempletPath()));
			cfg.setTemplateLoader(ftl);
		}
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
			if (!FileUtil.exist(ParserUtil.buildTempletPath(columnUrl) )) {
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
					parserParams.put("tableName", contentModel.getCmTableName());
				} else {
					// 通过栏目模型编号获取自定义模型实体
					contentModel = (ContentModelEntity) SpringUtil.getBean(IContentModelBiz.class)
							.getEntity(columnContentModelId);
					// 将自定义模型编号设置为key值
					contentModelMap.put(columnContentModelId, contentModel.getCmTableName());
					parserParams.put("tableName", contentModel.getCmTableName());
				}
			}
			parserParams.put("id", articleId);
			// 2、读取模板文件
			Template template = cfg.getTemplate(columnUrl, Const.UTF8);
			// pc端内容
			StringWriter writer = new StringWriter();
			TagParser tag = null;
			String content = null;
			try {
				template.process(null, writer);
				// 第一篇文章没有上一篇
				if (ai > 0) {
					parserParams.put("preId", articleIdList.get(ai - 1).getArticleId());
				}
				// 最后一篇文章没有下一篇
				if (ai + 1 < articleIdList.size()) {
					parserParams.put("nextId", articleIdList.get(ai + 1).getArticleId());
				}
				tag = new TagParser(writer.toString(), parserParams);
				content = tag.rendering();
				// 3、将pcTag.getContent()写入路径
				FileUtil.writeString(content, writePath, Const.UTF8);
			} catch (TemplateException e) {
				e.printStackTrace();
			}
			// 手机端
			if (StringUtils.isNotEmpty(BasicUtil.getApp().getAppMobileStyle())) {
				writePath = ParserUtil.buildMobileHtmlPath(articleColumnPath + File.separator + articleId);
				writer = new StringWriter();
				// 判断文件是否存在，若不存在弹出返回信息
				if (!FileUtil.exist(ParserUtil.buildTempletPath(MOBILE + File.separator + columnUrl))) {
					ai++;
					continue;
				}
				template = cfg.getTemplate(BasicUtil.getApp().getAppMobileStyle() + File.separator + columnUrl,
						Const.UTF8);
				parserParams.put(MOBILE, BasicUtil.getApp().getAppMobileStyle());
				try {
					template.process(null, writer);
					tag = new TagParser(writer.toString(), parserParams);
					content = tag.rendering();
					FileUtil.writeString(content, writePath, Const.UTF8);
				} catch (TemplateException e) {
					e.printStackTrace();
				}
			}
			ai++;
		}
	}
	
	public static String buildTempletPath() {
		return ParserUtil.buildTempletPath(null);
	}
	/**
	 * 拼接文章或列表页生成路径
	 * 
	 * @return
	 */
	public static String buildTempletPath(String path) {
		return BasicUtil.getRealPath(TEMPLATES) + File.separator + BasicUtil.getAppId() + File.separator
				+ BasicUtil.getApp().getAppStyle()+ (path!=null?(File.separator + path):"");
	}

	/**
	 * 拼接文章或列表页生成路径
	 * 
	 * @return
	 */
	public static String buildMobileHtmlPath(String path) {
		return BasicUtil.getRealPath(HTML) + File.separator + BasicUtil.getAppId() + File.separator + MOBILE
				+ File.separator + path + HTML_SUFFIX;
	}

	/**
	 * 拼接生成
	 * 
	 * @return
	 */
	public static String buildHtmlPath(String path) {
		return BasicUtil.getRealPath(HTML) + File.separator + BasicUtil.getAppId() + File.separator + path
				+ HTML_SUFFIX;
	}
}
