package com.nineshadow.arch.service.impl;

import cn.dev33.satoken.stp.StpUtil;
import cn.dev33.satoken.util.SaResult;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.constant.CommonConstant;
import com.nineshadow.arch.entity.ArchUser;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchUserMapper;
import com.nineshadow.arch.service.IArchUserService;
import com.nineshadow.arch.vo.Result;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Objects;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
@Slf4j
@Service
public class ArchUserServiceImpl extends ServiceImpl<ArchUserMapper, ArchUser> implements IArchUserService {

    @Override
    public Result<?> login(ArchUser user) {
        ArchUser archUser = this.baseMapper.selectOne(new LambdaQueryWrapper<ArchUser>().eq(ArchUser::getNumber, user.getNumber()).eq(ArchUser::getPassword, user.getPassword()));
        if (Objects.isNull(archUser)){
            return Result.error(CommonConstant.AUTH_FAIL_MSG);
        }
        StpUtil.login(archUser.getId());
        return Result.ok("登录成功");
    }

    @Override
    public IPage<ArchUser> pageList(IPage<ArchUser> page) {
        return baseMapper.pageList(page);
    }

    @Override
    public List<String> getRoleByUserId(Object loginId) {
        return baseMapper.getRoleByUserId(loginId);
    }

    @Override
    public List<String> getRoleList() {
        return baseMapper.getRoleList();
    }

    @Override
    public boolean isAdmin(Object loginId) {
        return baseMapper.isAdmin(loginId);
    }

    @Override
    public List<ArchUser> getReturnUser(int componentId) {
        return baseMapper.getReturnUser(HallServer.roleFunPermissionService.getRoleIdByComponentId(componentId));
    }
}
