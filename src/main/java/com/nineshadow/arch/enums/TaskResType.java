package com.nineshadow.arch.enums;

/**
 * 上传批量任务相关请求,反馈类型码枚举
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/6/15
 */
public interface TaskResType {
    /**
     * 请求任务刷新（前端再次发送批量任务
     */
    int FLUSH = 0;
    /**
     * 打开number任务编号的档案
     */
    int OPEN = 1;
    /**
     * 对任务标号number进行 标记已执行操作
     */
    int MARK = 2;
    /**
     * 对任务编号number进行载入操作
     */
    int LOAD = 3;
    /**
     * 对任务进行全部删除操作
     */
    int DELETE = 4;

}
