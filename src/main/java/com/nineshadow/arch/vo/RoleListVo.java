package com.nineshadow.arch.vo;

import com.nineshadow.arch.entity.ArchRole;
import lombok.Data;

/**
 * *@Class:  RoleListVo
 * *@author: xkn
 * *@create: 2022-07-25 15:32
 * 获取角色列表
 **/
@Data
public class RoleListVo extends ArchRole {
    //档案库权限
    private String archivePermissions;
    //功能权限
    private String functionPermission;
    //库id
    private String libName;
}
