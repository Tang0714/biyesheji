package com.cl.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.cl.utils.PageUtils;
import com.cl.utils.Query;


import com.cl.dao.HuiyuanzucheDao;
import com.cl.entity.HuiyuanzucheEntity;
import com.cl.service.HuiyuanzucheService;
import com.cl.entity.view.HuiyuanzucheView;

@Service("huiyuanzucheService")
public class HuiyuanzucheServiceImpl extends ServiceImpl<HuiyuanzucheDao, HuiyuanzucheEntity> implements HuiyuanzucheService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<HuiyuanzucheEntity> page = this.selectPage(
                new Query<HuiyuanzucheEntity>(params).getPage(),
                new EntityWrapper<HuiyuanzucheEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<HuiyuanzucheEntity> wrapper) {
		  Page<HuiyuanzucheView> page =new Query<HuiyuanzucheView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<HuiyuanzucheView> selectListView(Wrapper<HuiyuanzucheEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public HuiyuanzucheView selectView(Wrapper<HuiyuanzucheEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
