package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchUserFrame;
import org.apache.ibatis.annotations.Param;

/**
 * *@Class:  ArchUserFrameMapper
 * *@author: xkn
 * *@create: 2022-07-19 14:15
 **/
public interface ArchUserFrameMapper extends BaseMapper<ArchUserFrame> {

    ArchUserFrame getByUserIdAndFrameId(@Param("userId") Integer userId, @Param("frameId") Integer frameId);
}
