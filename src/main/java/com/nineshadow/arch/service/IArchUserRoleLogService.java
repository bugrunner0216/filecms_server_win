package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchUserRoleLog;
import com.nineshadow.arch.vo.SaveGroupOrRole;
import com.nineshadow.arch.vo.UserGroupLogVo;
import com.nineshadow.arch.vo.UserRoleLogVo;

import java.util.List;

/**
 * *@Class:  ArchUserRoleLogService
 * *@author: xkn
 * *@create: 2022-07-27 10:25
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
public interface IArchUserRoleLogService extends IService<ArchUserRoleLog> {
    /**
     * 通过用户id获取角色列表
     *
     * @param page
     * @param userId
     * @return
     */
    IPage<UserRoleLogVo> pageRoleListByUserId(IPage<UserRoleLogVo> page, Integer userId);

    /**
     * 保存和删除用户角色
     *
     * @param vo
     */
    void saveRole(List<UserRoleLogVo> vo);
}
