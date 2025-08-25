package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.nineshadow.arch.entity.ArchRole;
import com.nineshadow.arch.vo.RoleListVo;
import org.apache.ibatis.annotations.Param;

public interface ArchRoleMapper extends BaseMapper<ArchRole> {

    int deleteByPrimaryKey(Integer id);

    ArchRole selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchRole record);

    int updateByPrimaryKey(ArchRole record);

    IPage<RoleListVo> pageList(IPage<RoleListVo> page);

    boolean noPermission(@Param("userId") Integer userId);
}
