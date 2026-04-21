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


import com.cl.dao.HaicheDao;
import com.cl.entity.HaicheEntity;
import com.cl.service.HaicheService;
import com.cl.entity.view.HaicheView;

@Service("haicheService")
public class HaicheServiceImpl extends ServiceImpl<HaicheDao, HaicheEntity> implements HaicheService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<HaicheEntity> page = this.selectPage(
                new Query<HaicheEntity>(params).getPage(),
                new EntityWrapper<HaicheEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<HaicheEntity> wrapper) {
		  Page<HaicheView> page =new Query<HaicheView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<HaicheView> selectListView(Wrapper<HaicheEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public HaicheView selectView(Wrapper<HaicheEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
