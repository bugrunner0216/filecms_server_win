package com.nineshadow.arch.constant;

import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/5
 */
public interface CommonConstant {
    /**
     * 登录用户Token令牌缓存KEY前缀
     */
    String PREFIX_USER_TOKEN = "Arch:prefix_user_token_";

    String PREFIX_USER = "Arch:user:";
    /**
     * 档案编号缓存
     */
    String ARCH_SNS = "Arch:SNS";

    String TOKEN = "token";

    /**
     * 档案唯一条码集合
     */
    public static final Set<Object> SNS = ConcurrentHashMap.newKeySet();

    String AUTH_FAIL_MSG = "登录失败,账号或密码错误";
    String INSUFFICIENT_PERMISSIONS = "用户权限不足";
}
