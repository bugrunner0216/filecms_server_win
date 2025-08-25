package com.nineshadow.arch.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.entity.ArchUserGroup;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.service.*;
import com.nineshadow.arch.vo.*;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.CollectionUtils;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * *@Class:  ArchUserGroupController
 * *@author: xkn
 * *@create: 2022-07-26 18:27
 * *                                                 __----~~~~~~~~~~~------___
 * *                                   .  .   ~~//====......          __--~ ~~
 * *                   -.            \_|//     |||\\  ~~~~~~::::... /~
 * *                ___-==_       _-~o~  \/    |||  \\            _/~~-
 * *        __---~~~.==~||\=_    -_--~/_-~|-   |\\   \\        _/~
 * *    _-~~     .=~    |  \\-_    '-~7  /-   /  ||    \      /
 * *  .~       .~       |   \\ -_    /  /-   /   ||      \   /
 * * /  ____  /         |     \\ ~-_/  /|- _/   .||       \ /
 * * |~~    ~~|--~~~~--_ \     ~==-/   | \~--===~~        .\
 * *          '         ~-|      /|    |-~\~~       __--~~
 * *                      |-~~-_/ |    |   ~\_   _-~            /\
 * *                           /  \     \__   \/~                \__
 * *                       _--~ _/ | .-~~____--~-/                  ~~==.
 * *                      ((->/~   '.|||' -_|    ~~-/ ,              . _||
 * *                                 -_     ~\      ~~---l__i__i__i--~~_/
 * *                                 _-~-__   ~)  \--______________--~~
 * *                               //.-~~~-~_--~- |-------~~~~~~~~
 * *                                      //.-~~~--\
 * *                               神兽保佑
 * *                              代码无BUG!
 **/
@Slf4j
@RestController
@RequestMapping("system/userGroup")
public class ArchUserGroupController {
    @Autowired
    private IArchUserGroupServer userGroupServer;
    @Autowired
    private IArchUserGroupLogService userGroupLogService;
    @Autowired
    private IArchGroupRoleService groupRoleService;

    /**
     * 获取用户组
     *
     * @param pageNo
     * @param pageSize
     * @return
     */
    @GetMapping("list")
    public Result<?> list(@RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                          @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<ArchUserGroup> page = new Page<>(pageNo, pageSize);
        LambdaQueryWrapper<ArchUserGroup> queryWrapper = new LambdaQueryWrapper();
        queryWrapper.orderByDesc(ArchUserGroup::getCreateTime);
        return Result.OK("获取用户组成功", userGroupServer.page(page,queryWrapper));
    }

    /**
     * 添加用户组
     *
     * @param userGroup
     * @return
     */
    @PostMapping("add")
    public Result<?> add(@Validated(Group1.class) @RequestBody ArchUserGroup userGroup) {
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"添加用户组","用户组："+userGroup.getName());
        return Result.OK("添加用户组成功", userGroupServer.save(userGroup));
    }

    /**
     * 删除用户组
     *
     * @param id
     * @return
     */
    @DeleteMapping("delete")
    public Result<?> delete(@RequestParam Integer id) {
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"删除用户组","组ID:"+id);
        return Result.OK("删除用户组成功", userGroupServer.removeById(id));
    }

    /**
     * 修改用户组
     *
     * @param userGroup
     * @return
     */
    @PostMapping("update")
    public Result<?> update(@Validated(Group2.class) @RequestBody ArchUserGroup userGroup) {
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"修改用户组","用户组ID:"+userGroup.getId()+",用户组名称:"+userGroup.getName());
        return Result.OK("修改用户组成功", userGroupServer.updateById(userGroup));
    }

    /**
     * 获取用户列表
     *
     * @param groupId
     * @param pageNo
     * @param pageSize
     * @return
     */
    @GetMapping("getUserList")
    public Result<?> getUserList(@RequestParam Integer groupId,
                                 @RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                                 @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<UserGroupLogVo> page = new Page<>(pageNo, pageSize);
        return Result.OK("获取用户列表成功", userGroupLogService.pageUserListByRoleId(page, groupId));
    }

    /**
     * 获取角色列表
     */
    @GetMapping("getRoleList")
    public Result<?> getRoleList(@RequestParam Integer groupId,
                                 @RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                                 @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<GroupRoleLogVo> page = new Page<>(pageNo, pageSize);
        return Result.OK("获取角色列表成功", groupRoleService.pageRoleListByGroupId(page, groupId));
    }

    /**
     * 保存小组角色
     *
     * @return
     */
    @PostMapping("saveGroupRole")
    public Result<?> saveGroupRole(@RequestBody List<GroupRoleLogVo> vo) {
        groupRoleService.saveOrDeleteGroupRole(vo);
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"保存小组角色","小组ID:"+vo.get(0).getGroupId());
        return Result.OK("保存小组角色成功");
    }

    /**
     * 保存小组用户
     *
     * @param vo
     * @return
     */
    @PostMapping("saveGroupUser")
    public Result<?> saveGroupUser(@RequestBody List<GroupRoleLogVo> vo) {
        if (!CollectionUtils.isEmpty(vo) && vo.size() > 0) {
            userGroupLogService.saveOrDeleteUserGroupLog(vo);
            HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(), "保存小组用户", "小组ID:" + vo.get(0).getGroupId());
        }
        return Result.OK("保存小组用户");
    }
}
