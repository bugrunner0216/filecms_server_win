package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchRoleFunPermission;

import java.util.List;

/**
 * *@Class:  IArchRoleFunPermissionService
 * *@author: xkn
 * *@create: 2022-07-25 16:23
 * *                    _ooOoo_
 * *                   o8888888o
 * *                  88" . "88
 * *                   (| -_- |)
 * *                    O\ = /O
 * *               ____/`---'\____
 * *              .   ' \\| |// `.
 * *               / \\||| : |||// \
 * *             / _||||| -:- |||||- \
 * *               | | \\\ - /// | |
 * *             | \_| ''\---/'' | |
 * *              \ .-\__ `-` ___/-. /
 * *           ___`. .' /--.--\ `. . __
 * *        ."" '< `.___\_<|>_/___.' >'"".
 * *       | | : `- \`.;`\ _ /`;.`/ - ` : | |
 * *         \ \ `-. \_ __\ /__ _/ .-` / /
 * * ======`-.____`-.___\_____/___.-`____.-'======
 * *                    `=---='
 * *
 * * .............................................
 * *          佛祖保佑             永无BUG
 **/
public interface IArchRoleFunPermissionService extends IService<ArchRoleFunPermission> {
    /**
     * 根据角色id获取角色权限
     *
     * @param id
     * @return
     */
    String getComponentNameByRoleId(Integer id);

    List<ArchRoleFunPermission> getByRoleId(Integer roleId);

    /**
     * 保存角色功能权限
     */
    boolean saveBatchByRoleIdAndComponentId(Integer roleId, List<Integer> componentIds);

    /**
     * 删除角色权限
     *
     * @param roleId
     * @param componentIds
     * @return
     */
    boolean removeBatchByComponentId(Integer roleId, List<Integer> componentIds);

    /**
     * 根据组件id获取角色
     * @param componentId
     * @return
     */
    List<Integer> getRoleIdByComponentId(int componentId);

    /**
     * 根据角色id获取组件id
     * @param roleId
     * @return
     */
    List<Integer> listComponentIdByRoleId(Integer roleId);
}
