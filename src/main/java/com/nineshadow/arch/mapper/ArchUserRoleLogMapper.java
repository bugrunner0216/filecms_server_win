package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.nineshadow.arch.entity.ArchUserRoleLog;
import com.nineshadow.arch.vo.UserGroupLogVo;
import com.nineshadow.arch.vo.UserRoleLogVo;
import org.apache.ibatis.annotations.Param;

/**
 * *@Class:  ArchUserRoleLogMapper
 * *@author: xkn
 * *@create: 2022-07-27 10:17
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
public interface ArchUserRoleLogMapper extends BaseMapper<ArchUserRoleLog> {
    IPage<UserRoleLogVo> pageRoleListByUserId(IPage<UserRoleLogVo> page, @Param("userId") Integer userId);

    ArchUserRoleLog getByRoleIdAndUserId(@Param("roleId") Integer roleId, @Param("userId") Integer userId);
}
