package com.cl.entity.view;

import com.cl.entity.QuchedidianEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.cl.utils.EncryptUtil;
 

/**
 * 取车地点
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-03-17 21:59:17
 */
@TableName("quchedidian")
public class QuchedidianView  extends QuchedidianEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public QuchedidianView(){
	}
 
 	public QuchedidianView(QuchedidianEntity quchedidianEntity){
 	try {
			BeanUtils.copyProperties(this, quchedidianEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
