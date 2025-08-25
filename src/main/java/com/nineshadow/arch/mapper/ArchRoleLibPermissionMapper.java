package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchRoleLibPermission;
import com.nineshadow.arch.vo.RoleListVo;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ArchRoleLibPermissionMapper extends BaseMapper<ArchRoleLibPermission> {
    int deleteByPrimaryKey(Integer id);

    ArchRoleLibPermission selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchRoleLibPermission record);

    int updateByPrimaryKey(ArchRoleLibPermission record);

    List<RoleListVo> ListLibNameByRoleId(@Param("roleId") Integer roleId);

    ArchRoleLibPermission getByRoleIdAndLibId(@Param("roleId") Integer roleId, @Param("libId") Integer libId);

    boolean removeBatchByFrameIds(@Param("roleId") Integer roleId, @Param("frameIds") List<Integer> frameIds);

    Integer countByUserIdAndFramId(@Param("loginId") int loginId, @Param("framId") Integer framId, @Param("type") int type);

    List<Integer> listLibIdByRoleId(@Param("roleId") Integer roleId);
}
