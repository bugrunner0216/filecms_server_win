package com.nineshadow.arch.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.entity.ArchRole;
import com.nineshadow.arch.enums.RoleEnum;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.service.*;
import com.nineshadow.arch.service.Group1;
import com.nineshadow.arch.service.Group2;
import com.nineshadow.arch.vo.Result;
import com.nineshadow.arch.vo.RoleListVo;
import com.nineshadow.arch.vo.SaveRoleVo;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * *@Class:  ArchRoleController
 * *@author: xkn
 * *@create: 2022-07-25 14:22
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
@RequestMapping("system/role")
public class ArchRoleController {
    @Autowired
    private IArchRoleService roleService;
    @Autowired
    private IArchRoleLibPermissionService roleLibPermissionService;
    @Autowired
    private IArchRoleFunPermissionService roleFunPermissionService;
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private IArchComponentService componentService;

    /**
     * 获取角色列表
     *
     * @param pageNo
     * @param pageSize
     * @return
     */
    @GetMapping("list")
    public Result<?> list(@RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                          @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<RoleListVo> page = new Page<>(pageNo, pageSize);
        IPage<RoleListVo> pagelist = roleService.pageList(page);
        //todo 查询权限
        pagelist.getRecords().stream().parallel().forEach(i -> {
            if (i.getType().equals(RoleEnum.JURISDICTION.getKey())){
                i.setArchivePermissions(RoleEnum.getByKey(i.getType()).getValue());
            } else {
                i.setArchivePermissions(RoleEnum.getByKey(i.getType()).getValue()+roleLibPermissionService.getLibNameByRoleId(i.getId()));
            }
            i.setFunctionPermission(roleFunPermissionService.getComponentNameByRoleId(i.getId()));
        });
        return Result.OK("获取角色列表成功", pagelist);
    }

    /**
     * 添加角色
     *
     * @param archRole
     * @return
     */
    @PostMapping("addRole")
    public Result<?> addRole(@RequestBody ArchRole archRole) {
        archRole.setType(RoleEnum.JURISDICTION.getKey());
        //用户权限的角色名需要唯一性
        long num = roleService.count(new LambdaQueryWrapper<ArchRole>().eq(ArchRole::getName, archRole.getName()));
        if (num > 0) {
            return Result.error("添加角色失败，角色已存在。");
        }
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"添加角色","角色名称:"+archRole.getName());
        return Result.OK("添加角色成功", roleService.save(archRole));
    }

    /**
     * 删除角色
     *
     * @param id
     * @return
     */
    @DeleteMapping("removeRole")
    public Result<?> removeRole(@RequestParam Integer id) {
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"删除角色","角色ID:"+id);
        return Result.OK("删除角色成功", roleService.removeById(id));
    }

    /**
     * 修改角色
     *
     * @param archRole
     * @return
     */
    @PostMapping("updateRole")
    public Result<?> updateRole(@RequestBody ArchRole archRole) {
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"修改角色","角色ID:"+archRole+",角色名称:"+archRole.getName());
        return Result.OK("修改角色成功", roleService.updateById(archRole));
    }

    /**
     * 设置权限-获取档案权限列表和功能列表
     */
    @GetMapping("getFrameAndComponent")
    public Result<?> getFrameAndComponent() {
        Map<String, Object> map = new HashMap<>();
        map.put("frame", frameService.getRoleFrameList());
        map.put("component", componentService.getRoleFrameList());
        return Result.OK("获取档案权限列表成功", map);
    }

    /**
     * 设置权限-获取角色权限
     *
     * @param id
     * @return
     */
    @GetMapping("getRoleById")
    public Result<?> getRoleById(@RequestParam Integer id) {
        Map<String, Object> map = new HashMap<>();
        ArchRole role = roleService.getById(id);
        map.put("authority",role.getType());
        map.put("frame", roleLibPermissionService.listLibIdByRoleId(id));
        map.put("component", roleFunPermissionService.listComponentIdByRoleId(id));
        return Result.OK("获取角色权限成功", map);
    }

    /**
     * 设置权限-角色权限保存
     */
    @PostMapping("saveRole")
    public Result<?> saveRole(@Validated(Group1.class) @RequestBody SaveRoleVo vo) {
        roleService.update(new LambdaUpdateWrapper<ArchRole>().set(ArchRole::getType, vo.getType()).eq(ArchRole::getId, vo.getId()));
        roleLibPermissionService.saveBatchByRoleIdAndFrameId(vo.getId(), vo.getFrameIds());
        roleFunPermissionService.saveBatchByRoleIdAndComponentId(vo.getId(), vo.getComponentIds());
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"设置权限-角色权限保存","角色ID:"+vo.getId());
        return Result.OK("角色权限保存成功");
    }

    /**
     * 设置权限-删除角色权限
     *
     * @return
     */
    @PostMapping("deleteRole")
    public Result<?> deleteRole(@Validated(Group2.class) @RequestBody SaveRoleVo vo) {
        roleLibPermissionService.removeBatchByFrameIds(vo.getId(), vo.getFrameIds());
        roleFunPermissionService.removeBatchByComponentId(vo.getId(), vo.getComponentIds());
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"删除角色权限","角色ID:"+vo.getId());
        return Result.OK("删除角色权限成功");
    }
}
