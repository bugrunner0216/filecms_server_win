package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.nineshadow.arch.entity.ArchUserGroupLog;
import com.nineshadow.arch.vo.UserGroupLogVo;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * *@Class:  ArchUserGroupLogMapper
 * *@author: xkn
 * *@create: 2022-07-27 10:36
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
public interface ArchUserGroupLogMapper extends BaseMapper<ArchUserGroupLog> {
    IPage<UserGroupLogVo> pageUserListByRoleId(IPage<UserGroupLogVo> page, @Param("groupId") Integer groupId);

    ArchUserGroupLog getByGroupIdAndUserId(@Param("groupId") Integer groupId, @Param("userId") Integer userId);

    List<String> getGroupNameByUserId(@Param("userId") Integer userId);

    IPage<UserGroupLogVo> pageGroupListByUserId(IPage<UserGroupLogVo> page, @Param("userId") Integer userId);
}
