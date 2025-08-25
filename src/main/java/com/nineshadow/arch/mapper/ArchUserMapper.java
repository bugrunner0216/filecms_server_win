package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.nineshadow.arch.entity.ArchUser;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ArchUserMapper extends BaseMapper<ArchUser> {
    IPage<ArchUser> pageList(IPage<ArchUser> page);

    List<String> getRoleByUserId(@Param("loginId") Object loginId);

    List<String> getRoleList();

    boolean isAdmin(@Param("loginId") Object loginId);

    List<ArchUser> getReturnUser(@Param("roleIds") List<Integer> roleIds);
}
