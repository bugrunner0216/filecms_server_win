package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.nineshadow.arch.entity.ArchGroupRole;
import com.nineshadow.arch.vo.GroupRoleLogVo;
import org.apache.ibatis.annotations.Param;

/**
 * *@Class:  ArchGroupRoleMapper
 * *@author: xkn
 * *@create: 2022-07-27 17:54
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
public interface ArchGroupRoleMapper extends BaseMapper<ArchGroupRole> {

    IPage<GroupRoleLogVo> pageRoleListByGroupId(IPage<GroupRoleLogVo> page, @Param("groupId") Integer groupId);

    ArchGroupRole getByGroupIdAndRoleId(@Param("groupId") Integer groupId, @Param("roleId") Integer roleId);
}
