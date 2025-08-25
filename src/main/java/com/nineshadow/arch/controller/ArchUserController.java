package com.nineshadow.arch.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.entity.ArchUser;
import com.nineshadow.arch.enums.ComponentEnum;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.service.Group2;
import com.nineshadow.arch.service.IArchUserGroupLogService;
import com.nineshadow.arch.service.IArchUserRoleLogService;
import com.nineshadow.arch.service.IArchUserService;
import com.nineshadow.arch.vo.Result;
import com.nineshadow.arch.vo.SaveGroupOrRole;
import com.nineshadow.arch.vo.UserGroupLogVo;
import com.nineshadow.arch.vo.UserRoleLogVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.awt.*;
import java.util.List;
import java.util.Objects;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
@RestController
@RequestMapping("system/user")
public class ArchUserController {
    @Autowired
    private IArchUserService userService;
    @Autowired
    private IArchUserGroupLogService userGroupLogService;
    @Autowired
    private IArchUserRoleLogService userRoleLogService;

    /**
     * 查询用户列表
     *
     * @param pageNo
     * @param pageSize
     * @return
     */
    @GetMapping("list")
    public Result<?> list(@RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                          @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<ArchUser> page = new Page<>(pageNo, pageSize);
        IPage<ArchUser> pageList = userService.pageList(page);
        pageList.getRecords().forEach(i -> {
            i.setGroupName(userGroupLogService.getGroupNameByUserId(i.getId()));
        });
        return Result.OK("查询用户成功", pageList);
    }

    /**
     * 获取归还权限的用户
     * @return
     */
    @GetMapping("getReturnUser")
    public Result<?> getReturnUser(){
        return Result.OK("获取归还用户成功",userService.getReturnUser(ComponentEnum.RETURN.getKey()));
    }

    /**
     * 删除用户
     *
     * @param id
     * @return
     */
    @DeleteMapping("remove")
    public Result<?> remove(@RequestParam Integer id) {
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"删除用户","用户ID:"+id);
        return Result.OK("删除用户", userService.removeById(id));
    }

    /**
     * 获取用户信息
     *
     * @param id
     * @return
     */
    @GetMapping("getById")
    public Result<?> getById(@RequestParam Integer id) {
        return Result.OK("查询用户成功", userService.getById(id));
    }

    /**
     * 添加用户信息
     *
     * @param user
     * @return
     */
    @PostMapping("add")
    public Result<?> add(@Validated @RequestBody ArchUser user) {
        if (Objects.nonNull(userService.getOne(new LambdaQueryWrapper<ArchUser>().eq(ArchUser::getNumber, user.getNumber())))) {
            return Result.error("账户已存在");
        }
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"添加用户","账号"+user.getNumber());
        return Result.OK("添加用户信息成功", userService.save(user));
    }

    /**
     * 修改用户信息
     *
     * @param user
     * @return
     */
    @PostMapping("update")
    public Result<?> update(@Validated(Group2.class) @RequestBody ArchUser user) {
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"修改用户信息","用户ID:"+user.getId()+",账号"+user.getNumber());
        return Result.OK("修改用户信息成功", userService.updateById(user));
    }

    /**
     * 获取用户组
     *
     * @param pageNo
     * @param pageSize
     * @return
     */
    @GetMapping("getGroupList")
    public Result<?> getGroupList(@RequestParam Integer userId,
                                  @RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                                  @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<UserGroupLogVo> page = new Page<>(pageNo, pageSize);
        return Result.OK("获取用户组成功", userGroupLogService.pageGroupListByUserId(page, userId));
    }

    /**
     * 获取角色列表
     *
     * @param pageNo
     * @param pageSize
     * @return
     */
    @GetMapping("getRoleList")
    public Result<?> getRoleList(@RequestParam Integer userId,
                                 @RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                                 @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<UserRoleLogVo> page = new Page<>(pageNo, pageSize);
        return Result.OK("获取用户组成功", userRoleLogService.pageRoleListByUserId(page, userId));
    }

    /**
     * 保存用户组
     *
     * @param vo
     * @return
     */
    @PostMapping("saveGroup")
    public Result<?> saveGroup(@RequestBody List<UserGroupLogVo> vo) {
        userGroupLogService.saveGroup(vo);
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"保存用户组",null);
        return Result.OK("保存用户组成功");
    }

    /**
     * 保存用户角色
     *
     * @param vo
     * @return
     */
    @PostMapping("saveRole")
    public Result<?> saveRole(@RequestBody List<UserRoleLogVo> vo) {
        userRoleLogService.saveRole(vo);
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"保存用户角色",null);
        return Result.OK("保存角色成功");
    }


}
