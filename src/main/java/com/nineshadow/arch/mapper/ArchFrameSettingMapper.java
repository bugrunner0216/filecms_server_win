package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchFrameSetting;
import org.apache.ibatis.annotations.Param;

public interface ArchFrameSettingMapper extends BaseMapper<ArchFrameSetting> {
    int deleteByPrimaryKey(Integer id);

    ArchFrameSetting selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchFrameSetting record);

    int updateByPrimaryKey(ArchFrameSetting record);

    Integer getIdByUserId(@Param("userId") Integer userId);

    ArchFrameSetting getByUserId(@Param("userId") Integer userId);
}
