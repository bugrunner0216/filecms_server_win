package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchRecycle;
import org.apache.ibatis.annotations.Param;

public interface ArchRecycleMapper extends BaseMapper<ArchRecycle> {
    int deleteByPrimaryKey(Integer id);

    ArchRecycle selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchRecycle record);

    int updateByPrimaryKey(ArchRecycle record);

    /**
     * 根据SN删除
     * @param sn
     */
    void deleteBySn(@Param("sn") String sn);
}
