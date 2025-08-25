package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchRoleLibPermission;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * *@Class:  IArchRoleLibPermissionService
 * *@author: xkn
 * *@create: 2022-07-25 16:21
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
public interface IArchRoleLibPermissionService extends IService<ArchRoleLibPermission> {
    /**
     * 根据角色获取库权限名称
     *
     * @return
     */
    String getLibNameByRoleId(Integer roleId);

    /**
     * 获取角色所有权限
     *
     * @param roleId 角色id
     * @return
     */
    List<ArchRoleLibPermission> getByRoleId(Integer roleId);

    /**
     * 保存角色权限
     *
     * @param roleId   角色id
     * @param frameIds 档案库id
     * @return
     */
    boolean saveBatchByRoleIdAndFrameId(Integer roleId, List<Integer> frameIds);

    /**
     * 删除角色权限
     *
     * @param roleId   角色id
     * @param frameIds 档案库id
     * @return
     */
    boolean removeBatchByFrameIds(Integer roleId, List<Integer> frameIds);

    /**
     * 校验用户是否有档案库编辑权限
     *
     * @param framId  架体id
     * @param loginId 用户id
     * @param type    权限类型
     */
    void verifyUserPermissions(Integer framId, int loginId, int type);

    /**
     * 根据roleId获取拥有权限的所有档案库
     * @param roleId
     * @return
     */
    List<Integer> listLibIdByRoleId(Integer roleId);

    /**
     * 统计角色下级
     * @param libs
     * @return
     */
    long countByLibs(Integer roleId,List<Integer> libs);
}
