package com.cl.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 会员租车
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-03-17 21:59:17
 */
@TableName("huiyuanzuche")
public class HuiyuanzucheEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public HuiyuanzucheEntity() {
		
	}
	
	public HuiyuanzucheEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	/**
	 * 主键id
	 */
	@TableId
	private Long id;
	/**
	 * 车辆名称
	 */
					
	private String cheliangmingcheng;
	
	/**
	 * 类型
	 */
					
	private String leixing;
	
	/**
	 * 规格
	 */
					
	private String guige;
	
	/**
	 * 价格
	 */
					
	private Double jiage;
	
	/**
	 * 取车地点
	 */
					
	private String quchedidian;
	
	/**
	 * 租车开始时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date zuchekaishishijian;
	
	/**
	 * 租车结束时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date zuchejieshushijian;
	
	/**
	 * 租车天数
	 */
					
	private String zuchetianshu;
	
	/**
	 * 总价
	 */
					
	private Double zongjia;
	
	/**
	 * 车辆图片
	 */
					
	private String cheliangtupian;
	
	/**
	 * 是否支付
	 */
					
	private String ispay;
	
	/**
	 * 状态
	 */
					
	private String zhuangtai;
	
	/**
	 * 会员账号
	 */
					
	private String huiyuanzhanghao;
	
	/**
	 * 会员姓名
	 */
					
	private String huiyuanxingming;
	
	/**
	 * 会员身份证
	 */
					
	private String huiyuanshenfenzheng;
	
	/**
	 * 会员手机
	 */
					
	private String huiyuanshouji;
	
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：车辆名称
	 */
	public void setCheliangmingcheng(String cheliangmingcheng) {
		this.cheliangmingcheng = cheliangmingcheng;
	}
	/**
	 * 获取：车辆名称
	 */
	public String getCheliangmingcheng() {
		return cheliangmingcheng;
	}
	/**
	 * 设置：类型
	 */
	public void setLeixing(String leixing) {
		this.leixing = leixing;
	}
	/**
	 * 获取：类型
	 */
	public String getLeixing() {
		return leixing;
	}
	/**
	 * 设置：规格
	 */
	public void setGuige(String guige) {
		this.guige = guige;
	}
	/**
	 * 获取：规格
	 */
	public String getGuige() {
		return guige;
	}
	/**
	 * 设置：价格
	 */
	public void setJiage(Double jiage) {
		this.jiage = jiage;
	}
	/**
	 * 获取：价格
	 */
	public Double getJiage() {
		return jiage;
	}
	/**
	 * 设置：取车地点
	 */
	public void setQuchedidian(String quchedidian) {
		this.quchedidian = quchedidian;
	}
	/**
	 * 获取：取车地点
	 */
	public String getQuchedidian() {
		return quchedidian;
	}
	/**
	 * 设置：租车开始时间
	 */
	public void setZuchekaishishijian(Date zuchekaishishijian) {
		this.zuchekaishishijian = zuchekaishishijian;
	}
	/**
	 * 获取：租车开始时间
	 */
	public Date getZuchekaishishijian() {
		return zuchekaishishijian;
	}
	/**
	 * 设置：租车结束时间
	 */
	public void setZuchejieshushijian(Date zuchejieshushijian) {
		this.zuchejieshushijian = zuchejieshushijian;
	}
	/**
	 * 获取：租车结束时间
	 */
	public Date getZuchejieshushijian() {
		return zuchejieshushijian;
	}
	/**
	 * 设置：租车天数
	 */
	public void setZuchetianshu(String zuchetianshu) {
		this.zuchetianshu = zuchetianshu;
	}
	/**
	 * 获取：租车天数
	 */
	public String getZuchetianshu() {
		return zuchetianshu;
	}
	/**
	 * 设置：总价
	 */
	public void setZongjia(Double zongjia) {
		this.zongjia = zongjia;
	}
	/**
	 * 获取：总价
	 */
	public Double getZongjia() {
		return zongjia;
	}
	/**
	 * 设置：车辆图片
	 */
	public void setCheliangtupian(String cheliangtupian) {
		this.cheliangtupian = cheliangtupian;
	}
	/**
	 * 获取：车辆图片
	 */
	public String getCheliangtupian() {
		return cheliangtupian;
	}
	/**
	 * 设置：是否支付
	 */
	public void setIspay(String ispay) {
		this.ispay = ispay;
	}
	/**
	 * 获取：是否支付
	 */
	public String getIspay() {
		return ispay;
	}
	/**
	 * 设置：状态
	 */
	public void setZhuangtai(String zhuangtai) {
		this.zhuangtai = zhuangtai;
	}
	/**
	 * 获取：状态
	 */
	public String getZhuangtai() {
		return zhuangtai;
	}
	/**
	 * 设置：会员账号
	 */
	public void setHuiyuanzhanghao(String huiyuanzhanghao) {
		this.huiyuanzhanghao = huiyuanzhanghao;
	}
	/**
	 * 获取：会员账号
	 */
	public String getHuiyuanzhanghao() {
		return huiyuanzhanghao;
	}
	/**
	 * 设置：会员姓名
	 */
	public void setHuiyuanxingming(String huiyuanxingming) {
		this.huiyuanxingming = huiyuanxingming;
	}
	/**
	 * 获取：会员姓名
	 */
	public String getHuiyuanxingming() {
		return huiyuanxingming;
	}
	/**
	 * 设置：会员身份证
	 */
	public void setHuiyuanshenfenzheng(String huiyuanshenfenzheng) {
		this.huiyuanshenfenzheng = huiyuanshenfenzheng;
	}
	/**
	 * 获取：会员身份证
	 */
	public String getHuiyuanshenfenzheng() {
		return huiyuanshenfenzheng;
	}
	/**
	 * 设置：会员手机
	 */
	public void setHuiyuanshouji(String huiyuanshouji) {
		this.huiyuanshouji = huiyuanshouji;
	}
	/**
	 * 获取：会员手机
	 */
	public String getHuiyuanshouji() {
		return huiyuanshouji;
	}

}
