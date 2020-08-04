package cn.com.dfpv.dealer.entity;

import com.alibaba.fastjson.annotation.JSONField;
import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import net.mingsoft.base.entity.BaseEntity;
import java.util.Date;
/**
* 经销商实体
* @author 你呀
* 创建日期：2020-8-4 11:08:37<br/>
* 历史修订：<br/>
*/
public class DealerEntity extends BaseEntity {

private static final long serialVersionUID = 1596510517179L;

	/**
	* 经销商名称
	*/
	private String dealerName;
	/**
	* 经销商编码
	*/
	private String dealerCode;
	/**
	* 在售车型
	*/
	private String carModel;
	/**
	* 经销商类型
	*/
	private String dealerType;
	/**
	* 经销商级别
	*/
	private Integer dealerLevel;
	/**
	* 联系电话
	*/
	private String dealerPhone;
	/**
	* 服务热线
	*/
	private String servicePhone;
	/**
	* 省份
	*/
	private String provinceId;
	/**
	* 城市
	*/
	private String cityId;
	/**
	* 地址
	*/
	private String dealerAddress;
	/**
	* 坐标
	*/
	private String dealerLocation;
	/**
	* 状态
	*/
	private Integer status;


	/**
	* 设置经销商名称
	*/
	public void setDealerName(String dealerName) {
	this.dealerName = dealerName;
	}

	/**
	* 获取经销商名称
	*/
	public String getDealerName() {
	return this.dealerName;
	}
	/**
	* 设置经销商编码
	*/
	public void setDealerCode(String dealerCode) {
	this.dealerCode = dealerCode;
	}

	/**
	* 获取经销商编码
	*/
	public String getDealerCode() {
	return this.dealerCode;
	}
	/**
	* 设置在售车型
	*/
	public void setCarModel(String carModel) {
	this.carModel = carModel;
	}

	/**
	* 获取在售车型
	*/
	public String getCarModel() {
	return this.carModel;
	}
	/**
	* 设置经销商类型
	*/
	public void setDealerType(String dealerType) {
	this.dealerType = dealerType;
	}

	/**
	* 获取经销商类型
	*/
	public String getDealerType() {
	return this.dealerType;
	}
	/**
	* 设置经销商级别
	*/
	public void setDealerLevel(Integer dealerLevel) {
	this.dealerLevel = dealerLevel;
	}

	/**
	* 获取经销商级别
	*/
	public Integer getDealerLevel() {
	return this.dealerLevel;
	}
	/**
	* 设置联系电话
	*/
	public void setDealerPhone(String dealerPhone) {
	this.dealerPhone = dealerPhone;
	}

	/**
	* 获取联系电话
	*/
	public String getDealerPhone() {
	return this.dealerPhone;
	}
	/**
	* 设置服务热线
	*/
	public void setServicePhone(String servicePhone) {
	this.servicePhone = servicePhone;
	}

	/**
	* 获取服务热线
	*/
	public String getServicePhone() {
	return this.servicePhone;
	}
	/**
	* 设置省份
	*/
	public void setProvinceId(String provinceId) {
	this.provinceId = provinceId;
	}

	/**
	* 获取省份
	*/
	public String getProvinceId() {
	return this.provinceId;
	}
	/**
	* 设置城市
	*/
	public void setCityId(String cityId) {
	this.cityId = cityId;
	}

	/**
	* 获取城市
	*/
	public String getCityId() {
	return this.cityId;
	}
	/**
	* 设置地址
	*/
	public void setDealerAddress(String dealerAddress) {
	this.dealerAddress = dealerAddress;
	}

	/**
	* 获取地址
	*/
	public String getDealerAddress() {
	return this.dealerAddress;
	}
	/**
	* 设置坐标
	*/
	public void setDealerLocation(String dealerLocation) {
	this.dealerLocation = dealerLocation;
	}

	/**
	* 获取坐标
	*/
	public String getDealerLocation() {
	return this.dealerLocation;
	}
	/**
	* 设置状态
	*/
	public void setStatus(Integer status) {
	this.status = status;
	}

	/**
	* 获取状态
	*/
	public Integer getStatus() {
	return this.status;
	}
}