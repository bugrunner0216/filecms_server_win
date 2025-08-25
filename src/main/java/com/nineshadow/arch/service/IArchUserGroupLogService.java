package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchUserGroupLog;
import com.nineshadow.arch.vo.GroupRoleLogVo;
import com.nineshadow.arch.vo.SaveGroup;
import com.nineshadow.arch.vo.SaveGroupOrRole;
import com.nineshadow.arch.vo.UserGroupLogVo;

import java.util.List;

/**
 * *@Class:  IArchUserGroupLogService
 * *@author: xkn
 * *@create: 2022-07-27 14:19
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
public interface IArchUserGroupLogService extends IService<ArchUserGroupLog> {
    /**
     * 分页获取所有用户以及是否拥有组权限
     *
     * @param page
     * @param groupId 组id
     * @return
     */
    IPage<UserGroupLogVo> pageUserListByRoleId(IPage<UserGroupLogVo> page, Integer groupId);

    /**
     * 根据小组id和用户id保存记录
     *
     * @param groupId
     * @param users
     * @return
     */
    boolean saveGroupUser(Integer groupId, List<Integer> users);

    /**
     * 根据小组id和用户id删除记录
     *
     * @param groupId
     * @param users
     * @return
     */
    boolean removeGroupUser(Integer groupId, List<Integer> users);

    /**
     * 根据小组id和用户id删除和保存记录
     *
     * @param saveGroup
     * @return
     */
    boolean saveUserGroupLog(SaveGroup saveGroup);

    /**
     * 根据用户id获取小组名称
     *
     * @param userId
     * @return
     */
    String getGroupNameByUserId(Integer userId);

    /**
     * 根据用户id获取小组列表
     *
     * @param userId
     * @return
     */
    IPage<UserGroupLogVo> pageGroupListByUserId(IPage<UserGroupLogVo> page, Integer userId);

    /**
     * 保存和删除用户小组记录
     *
     * @param vo
     */
    void saveGroup(List<UserGroupLogVo> vo);

    /**
     * 保存和删除小组记录
     *
     * @param vo
     */
    void saveOrDeleteUserGroupLog(List<GroupRoleLogVo> vo);
}
