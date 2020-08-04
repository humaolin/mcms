package cn.com.dfpv.dealer.action.people;

import java.util.List;
import java.io.File;
import java.util.ArrayList;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import cn.hutool.core.util.ObjectUtil;
import java.util.*;

import com.alibaba.fastjson.JSON;
import net.mingsoft.base.entity.ResultData;
import org.apache.commons.lang3.StringUtils;
import org.springframework.validation.BindingResult;
import org.apache.shiro.authz.annotation.RequiresPermissions;
import org.springframework.ui.ModelMap;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import org.springframework.web.bind.annotation.*;
import cn.com.dfpv.dealer.biz.IDealerBiz;
import cn.com.dfpv.dealer.entity.DealerEntity;
import net.mingsoft.base.util.JSONObject;
import net.mingsoft.base.entity.BaseEntity;
import net.mingsoft.basic.util.BasicUtil;
import net.mingsoft.basic.util.StringUtil;
import net.mingsoft.base.filter.DateValueFilter;
import net.mingsoft.base.filter.DoubleValueFilter;
import net.mingsoft.basic.bean.EUListBean;
import net.mingsoft.basic.annotation.LogAnn;
	import net.mingsoft.basic.constant.e.OperatorTypeEnum;

import io.swagger.annotations.Api;
import io.swagger.annotations.ApiImplicitParam;
import io.swagger.annotations.ApiImplicitParams;
import io.swagger.annotations.ApiOperation;
import springfox.documentation.annotations.ApiIgnore;
/**
 * 经销商管理控制层
 * @author 你呀
 * 创建日期：2020-8-4 11:08:37<br/>
 * 历史修订：<br/>
 */
@Api(value = "经销商接口")
@Controller("PeopledealerDealerAction")
@RequestMapping("/people/dealer/dealer")
public class DealerAction extends net.mingsoft.people.action.BaseAction{


	/**
	 * 注入经销商业务层
	 */
	@Autowired
	private IDealerBiz dealerBiz;


	/**
	 * 查询经销商列表
	 * @param dealer 经销商实体
	 */
	@ApiOperation(value = "查询经销商列表接口")
	@ApiImplicitParams({
    	@ApiImplicitParam(name = "dealerName", value = "经销商名称", required =false,paramType="query"),
    	@ApiImplicitParam(name = "dealerCode", value = "经销商编码", required =false,paramType="query"),
    	@ApiImplicitParam(name = "carModel", value = "在售车型", required =false,paramType="query"),
    	@ApiImplicitParam(name = "dealerType", value = "经销商类型", required =false,paramType="query"),
    	@ApiImplicitParam(name = "dealerLevel", value = "经销商级别", required =false,paramType="query"),
    	@ApiImplicitParam(name = "dealerPhone", value = "联系电话", required =false,paramType="query"),
    	@ApiImplicitParam(name = "servicePhone", value = "服务热线", required =false,paramType="query"),
    	@ApiImplicitParam(name = "provinceId", value = "省份", required =false,paramType="query"),
    	@ApiImplicitParam(name = "cityId", value = "城市", required =false,paramType="query"),
    	@ApiImplicitParam(name = "dealerAddress", value = "地址", required =false,paramType="query"),
    	@ApiImplicitParam(name = "dealerLocation", value = "坐标", required =false,paramType="query"),
    	@ApiImplicitParam(name = "status", value = "状态", required =false,paramType="query"),
    	@ApiImplicitParam(name = "createBy", value = "创建人", required =false,paramType="query"),
    	@ApiImplicitParam(name = "createDate", value = "创建时间", required =false,paramType="query"),
    	@ApiImplicitParam(name = "updateBy", value = "修改人", required =false,paramType="query"),
    	@ApiImplicitParam(name = "updateDate", value = "修改时间", required =false,paramType="query"),
    	@ApiImplicitParam(name = "del", value = "删除标记", required =false,paramType="query"),
    	@ApiImplicitParam(name = "id", value = "编号", required =false,paramType="query"),
    })
	@RequestMapping(value ="/list",method = {RequestMethod.GET,RequestMethod.POST})
	@ResponseBody
	public ResultData list(@ModelAttribute @ApiIgnore DealerEntity dealer,HttpServletResponse response, HttpServletRequest request,@ApiIgnore ModelMap model,BindingResult result) {
		BasicUtil.startPage();
		List dealerList = dealerBiz.query(dealer);
		return ResultData.build().success(new EUListBean(dealerList,(int)BasicUtil.endPage(dealerList).getTotal()));
	}

	/**
	 * 获取经销商
	 * @param dealer 经销商实体
	 */
	@ApiOperation(value = "获取经销商列表接口")
    @ApiImplicitParam(name = "id", value = "编号", required =true,paramType="query")
	@GetMapping("/get")
	@ResponseBody
	public ResultData get(@ModelAttribute @ApiIgnore DealerEntity dealer,HttpServletResponse response, HttpServletRequest request,@ApiIgnore ModelMap model){
		if(dealer.getId()==null) {
			return ResultData.build().error();
		}
		DealerEntity _dealer = (DealerEntity)dealerBiz.getEntity(Integer.parseInt(dealer.getId()));
		return ResultData.build().success(_dealer);
	}

	@ApiOperation(value = "保存经销商列表接口")
	 @ApiImplicitParams({
    	@ApiImplicitParam(name = "dealerName", value = "经销商名称", required =true,paramType="query"),
    	@ApiImplicitParam(name = "dealerCode", value = "经销商编码", required =true,paramType="query"),
    	@ApiImplicitParam(name = "carModel", value = "在售车型", required =true,paramType="query"),
		@ApiImplicitParam(name = "dealerType", value = "经销商类型", required =false,paramType="query"),
    	@ApiImplicitParam(name = "dealerLevel", value = "经销商级别", required =true,paramType="query"),
		@ApiImplicitParam(name = "dealerPhone", value = "联系电话", required =false,paramType="query"),
		@ApiImplicitParam(name = "servicePhone", value = "服务热线", required =false,paramType="query"),
    	@ApiImplicitParam(name = "provinceId", value = "省份", required =true,paramType="query"),
    	@ApiImplicitParam(name = "cityId", value = "城市", required =true,paramType="query"),
    	@ApiImplicitParam(name = "dealerAddress", value = "地址", required =true,paramType="query"),
		@ApiImplicitParam(name = "dealerLocation", value = "坐标", required =false,paramType="query"),
		@ApiImplicitParam(name = "status", value = "状态", required =false,paramType="query"),
		@ApiImplicitParam(name = "createBy", value = "创建人", required =false,paramType="query"),
		@ApiImplicitParam(name = "createDate", value = "创建时间", required =false,paramType="query"),
		@ApiImplicitParam(name = "updateBy", value = "修改人", required =false,paramType="query"),
		@ApiImplicitParam(name = "updateDate", value = "修改时间", required =false,paramType="query"),
		@ApiImplicitParam(name = "del", value = "删除标记", required =false,paramType="query"),
		@ApiImplicitParam(name = "id", value = "编号", required =false,paramType="query"),
	})

	/**
	* 保存经销商
	* @param dealer 经销商实体
	*/
	@PostMapping("/save")
	@ResponseBody
	public ResultData save(@ModelAttribute @ApiIgnore DealerEntity dealer, HttpServletResponse response, HttpServletRequest request) {
		//验证经销商名称的值是否合法
		if(StringUtil.isBlank(dealer.getDealerName())){
			return ResultData.build().error(getResString("err.empty", this.getResString("dealer.name")));
		}
		//验证经销商编码的值是否合法
		if(StringUtil.isBlank(dealer.getDealerCode())){
			return ResultData.build().error(getResString("err.empty", this.getResString("dealer.code")));
		}
		//验证在售车型的值是否合法
		if(StringUtil.isBlank(dealer.getCarModel())){
			return ResultData.build().error(getResString("err.empty", this.getResString("car.model")));
		}
		//验证经销商级别的值是否合法
		if(StringUtil.isBlank(dealer.getDealerLevel())){
			return ResultData.build().error(getResString("err.empty", this.getResString("dealer.level")));
		}
		//验证省份的值是否合法
		if(StringUtil.isBlank(dealer.getProvinceId())){
			return ResultData.build().error(getResString("err.empty", this.getResString("province.id")));
		}
		//验证城市的值是否合法
		if(StringUtil.isBlank(dealer.getCityId())){
			return ResultData.build().error(getResString("err.empty", this.getResString("city.id")));
		}
		//验证地址的值是否合法
		if(StringUtil.isBlank(dealer.getDealerAddress())){
			return ResultData.build().error(getResString("err.empty", this.getResString("dealer.address")));
		}
		dealerBiz.saveEntity(dealer);
		return ResultData.build().success(dealer);
	}

	/**
	 * @param dealer 经销商实体
	 */
	@ApiOperation(value = "批量删除经销商列表接口")
	@PostMapping("/delete")
	@ResponseBody
	public ResultData delete(@RequestBody List<DealerEntity> dealers,HttpServletResponse response, HttpServletRequest request) {
		int[] ids = new int[dealers.size()];
		for(int i = 0;i<dealers.size();i++){
			ids[i] =Integer.parseInt(dealers.get(i).getId()) ;
		}
		dealerBiz.delete(ids);
		return ResultData.build().success();
	}

	/**
	*	更新经销商列表
	* @param dealer 经销商实体
	*/
	 @ApiOperation(value = "更新经销商列表接口")
	 @ApiImplicitParams({
	    @ApiImplicitParam(name = "id", value = "编号", required =true,paramType="query"),
    	@ApiImplicitParam(name = "dealerName", value = "经销商名称", required =true,paramType="query"),
    	@ApiImplicitParam(name = "dealerCode", value = "经销商编码", required =true,paramType="query"),
    	@ApiImplicitParam(name = "carModel", value = "在售车型", required =true,paramType="query"),
		@ApiImplicitParam(name = "dealerType", value = "经销商类型", required =false,paramType="query"),
    	@ApiImplicitParam(name = "dealerLevel", value = "经销商级别", required =true,paramType="query"),
		@ApiImplicitParam(name = "dealerPhone", value = "联系电话", required =false,paramType="query"),
		@ApiImplicitParam(name = "servicePhone", value = "服务热线", required =false,paramType="query"),
    	@ApiImplicitParam(name = "provinceId", value = "省份", required =true,paramType="query"),
    	@ApiImplicitParam(name = "cityId", value = "城市", required =true,paramType="query"),
    	@ApiImplicitParam(name = "dealerAddress", value = "地址", required =true,paramType="query"),
		@ApiImplicitParam(name = "dealerLocation", value = "坐标", required =false,paramType="query"),
		@ApiImplicitParam(name = "status", value = "状态", required =false,paramType="query"),
		@ApiImplicitParam(name = "createBy", value = "创建人", required =false,paramType="query"),
		@ApiImplicitParam(name = "createDate", value = "创建时间", required =false,paramType="query"),
		@ApiImplicitParam(name = "updateBy", value = "修改人", required =false,paramType="query"),
		@ApiImplicitParam(name = "updateDate", value = "修改时间", required =false,paramType="query"),
		@ApiImplicitParam(name = "del", value = "删除标记", required =false,paramType="query"),
		@ApiImplicitParam(name = "id", value = "编号", required =false,paramType="query"),
	})
	@PostMapping("/update")
	@ResponseBody
	public ResultData update(@ModelAttribute @ApiIgnore DealerEntity dealer, HttpServletResponse response,
			HttpServletRequest request) {
		//验证经销商名称的值是否合法
		if(StringUtil.isBlank(dealer.getDealerName())){
			return ResultData.build().error(getResString("err.empty", this.getResString("dealer.name")));
		}
		//验证经销商编码的值是否合法
		if(StringUtil.isBlank(dealer.getDealerCode())){
			return ResultData.build().error(getResString("err.empty", this.getResString("dealer.code")));
		}
		//验证在售车型的值是否合法
		if(StringUtil.isBlank(dealer.getCarModel())){
			return ResultData.build().error(getResString("err.empty", this.getResString("car.model")));
		}
		//验证经销商级别的值是否合法
		if(StringUtil.isBlank(dealer.getDealerLevel())){
			return ResultData.build().error(getResString("err.empty", this.getResString("dealer.level")));
		}
		//验证省份的值是否合法
		if(StringUtil.isBlank(dealer.getProvinceId())){
			return ResultData.build().error(getResString("err.empty", this.getResString("province.id")));
		}
		//验证城市的值是否合法
		if(StringUtil.isBlank(dealer.getCityId())){
			return ResultData.build().error(getResString("err.empty", this.getResString("city.id")));
		}
		//验证地址的值是否合法
		if(StringUtil.isBlank(dealer.getDealerAddress())){
			return ResultData.build().error(getResString("err.empty", this.getResString("dealer.address")));
		}
		dealerBiz.updateEntity(dealer);
		return ResultData.build().success(dealer);
	}

}
