package com.nineshadow.arch.thirtypart.dto;

import com.nineshadow.arch.thirtypart.entity.ReturnParamEntity;
import lombok.Data;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/16
 */
@Data
public class ResultDto {
    // 命令
    private String cmd;
    // 0成功，1失败
    private int state;
    // 返回结果
    private ReturnData data;

    @lombok.Data
    public static class ReturnData {
        // 区号
        private int area;
        // 命令
        private String cmd;
        // 描述
        private String desc;
        // 返回参数
        private ReturnParamEntity params;
    }

}
