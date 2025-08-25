package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchGroupRole;
import com.nineshadow.arch.vo.GroupRoleLogVo;
import com.nineshadow.arch.vo.SaveGroup;
import com.nineshadow.arch.vo.UserRoleLogVo;

import java.util.List;

/**
 * *@Class:  IArchGroupRoleService
 * *@author: xkn
 * *@create: 2022-07-27 18:05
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
public interface IArchGroupRoleService extends IService<ArchGroupRole> {

    IPage<GroupRoleLogVo> pageRoleListByGroupId(IPage<GroupRoleLogVo> page, Integer groupId);

    /**
     * 根据小组id和角色id保存
     *
     * @param saveGroup
     * @return
     */
    boolean saveGroupRole(SaveGroup saveGroup);

    /**
     * 根据小组id和角色删除
     */
    boolean removeGroupRole(SaveGroup saveGroup);

    /**
     * 保存或删除小组权限
     *
     * @param vo
     * @return
     */
    boolean saveOrDeleteGroupRole(List<GroupRoleLogVo> vo);
}
