package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchBrowser;
import org.apache.ibatis.annotations.Param;

public interface ArchBrowserMapper extends BaseMapper<ArchBrowser> {
    int deleteByPrimaryKey(Integer id);

    ArchBrowser selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchBrowser record);

    int updateByPrimaryKey(ArchBrowser record);

    ArchBrowser getByNum(@Param("num") String num);
}
