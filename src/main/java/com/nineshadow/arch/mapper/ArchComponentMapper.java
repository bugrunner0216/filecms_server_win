package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchComponent;
import io.lettuce.core.dynamic.annotation.Param;

import java.util.List;

public interface ArchComponentMapper extends BaseMapper<ArchComponent> {
    int deleteByPrimaryKey(Integer id);

    ArchComponent selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchComponent record);

    int updateByPrimaryKey(ArchComponent record);

    List<Integer> getUserComponentIds(@Param("loginId") int loginId);

    List<String> listUrl();

    List<String> listUrlByUserId(int loginId);

    ArchComponent getByComponent(@Param("name") String name);

    /**
     * 获取上级id
     * @param id
     * @return
     */
    Integer getParentIdById(@Param("id") Integer id);

    List<Integer> listIdsByParentId(@Param("parentId") Integer parentId);
}
