package com.nineshadow.arch.vo;

import com.nineshadow.arch.service.Group1;
import com.nineshadow.arch.service.Group2;
import lombok.Data;

import javax.validation.constraints.NotNull;
import java.util.List;

/**
 * *@Class:  SaveRoleVo
 * *@author: xkn
 * *@create: 2022-07-26 14:39
 **/
@Data
public class SaveRoleVo {
    /**
     * 角色id
     */
    @NotNull(message = "角色ID不能为空", groups = {Group1.class, Group2.class})
    private Integer id;
    /**
     * 档案库权限(0-无权限 1-只读 2-所有权限)
     */
    @NotNull(message = "档案库权限不能为空", groups = {Group1.class})
    private Integer type;
    /**
     * 档案库id
     */
    private List<Integer> frameIds;
    /**
     * 功能权限id
     */
    private List<Integer> componentIds;
}
