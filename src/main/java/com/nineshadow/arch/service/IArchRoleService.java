package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchRole;
import com.nineshadow.arch.vo.RoleListVo;

/**
 * *@Class:  IArchRoleService
 * *@author: xkn
 * *@create: 2022-07-25 12:24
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
public interface IArchRoleService extends IService<ArchRole> {
    /**
     * 分页获取角色列表
     *
     * @param page
     * @return
     */
    IPage<RoleListVo> pageList(IPage<RoleListVo> page);

    /**
     * 用户是否无权限
     *
     * @param userId
     * @return
     */
    boolean noPermission(Integer userId);


}
