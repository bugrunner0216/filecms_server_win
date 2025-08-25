package com.nineshadow.arch.service;

import cn.dev33.satoken.util.SaResult;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchUser;
import com.nineshadow.arch.vo.Result;

import java.util.List;
import java.util.Map;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
public interface IArchUserService extends IService<ArchUser> {
    Result login(ArchUser user);

    /**
     * 查询用户
     *
     * @param page
     * @return
     */
    IPage<ArchUser> pageList(IPage<ArchUser> page);

    /**
     * 获取用户权限
     *
     * @param loginId
     * @return
     */
    List<String> getRoleByUserId(Object loginId);

    /**
     * 获取所有权限
     *
     * @return
     */
    List<String> getRoleList();

    /**
     * @return
     */
    boolean isAdmin(Object loginId);

    /**
     * 根据组件id获取拥有权限的用户
     * @param componentId 组件id
     * @return
     */
    List<ArchUser> getReturnUser(int componentId);
}
