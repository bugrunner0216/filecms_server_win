package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchComponent;
import com.nineshadow.arch.entity.ArchRoleFunPermission;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ArchRoleFunPermissionMapper extends BaseMapper<ArchRoleFunPermission> {
    int deleteByPrimaryKey(Integer id);

    ArchRoleFunPermission selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchRoleFunPermission record);

    int updateByPrimaryKey(ArchRoleFunPermission record);

    List<ArchComponent> getComponentByRoleId(@Param("roleId") Integer roleId, @Param("menuType") Integer menuType,@Param("parentId") Integer parentId);

    ArchRoleFunPermission getByRoleIdAndComponentId(@Param("roleId") Integer roleId, @Param("componentId") Integer componentId);

    boolean removeBatchByComponentId(@Param("roleId") Integer roleId, @Param("componentIds") List<Integer> componentIds);

    List<Integer> getRoleIdByComponentId(@Param("componentId") int componentId);

    long countByRoleId(@Param("roleId") Integer roleId);

    List<Integer> listComponentIdByRoleId(@Param("roleId") Integer roleId);
}
