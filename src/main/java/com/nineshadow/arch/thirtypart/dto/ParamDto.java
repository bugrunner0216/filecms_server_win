package com.nineshadow.arch.thirtypart.dto;

import com.nineshadow.arch.utils.CommonUtils;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/16
 */
@AllArgsConstructor
@NoArgsConstructor
@Builder
@Data
public class ParamDto {
    // 区号
    private int area;
    // 命令码
    private String cmd;
    // 描述
    private String desc;
    // 请求参数
    private Map<String,Object> params = new LinkedHashMap<>();

    public ParamDto(int area, String cmd, String desc) {
        this.area = area;
        this.cmd = cmd;
        this.desc = desc;
    }

    public ParamDto addParam(String k, Object v) {
        params.put(k, v);
        return this;
    }

    public ParamDto addParam(Object obj) {
        Map<String, Object> map = CommonUtils.toMap(obj);
        params.putAll(map);
        return this;
    }

    public ParamDto addParam(Map<String,Object> map) {
        params.putAll(map);
        return this;
    }
}
