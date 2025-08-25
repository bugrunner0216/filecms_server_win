package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchOpenFrameControl;

public interface ArchOpenFrameControlMapper extends BaseMapper<ArchOpenFrameControl> {
    int deleteByPrimaryKey(Integer id);

    ArchOpenFrameControl selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchOpenFrameControl record);

    int updateByPrimaryKey(ArchOpenFrameControl record);
}