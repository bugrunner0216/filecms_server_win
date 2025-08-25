package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchUserGroup;

public interface ArchUserGroupMapper extends BaseMapper<ArchUserGroup> {
    int deleteByPrimaryKey(Integer id);

    ArchUserGroup selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchUserGroup record);

    int updateByPrimaryKey(ArchUserGroup record);
}
