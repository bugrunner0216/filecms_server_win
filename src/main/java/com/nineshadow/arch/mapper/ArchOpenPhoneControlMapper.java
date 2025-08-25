package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchOpenPhoneControl;

public interface ArchOpenPhoneControlMapper extends BaseMapper<ArchOpenPhoneControl> {
    int deleteByPrimaryKey(Integer id);

    ArchOpenPhoneControl selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchOpenPhoneControl record);

    int updateByPrimaryKey(ArchOpenPhoneControl record);
}