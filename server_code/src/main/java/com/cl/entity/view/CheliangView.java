package com.cl.entity.view;

import com.cl.entity.CheliangEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.cl.utils.EncryptUtil;
 

/**
 * 车辆
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-03-17 21:59:17
 */
@TableName("cheliang")
public class CheliangView  extends CheliangEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public CheliangView(){
	}
 
 	public CheliangView(CheliangEntity cheliangEntity){
 	try {
			BeanUtils.copyProperties(this, cheliangEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
