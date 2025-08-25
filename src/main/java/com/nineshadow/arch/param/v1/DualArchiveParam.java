package com.nineshadow.arch.param.v1;

import lombok.Data;

import java.util.Map;

/**
 * 档案处理
 */
@Data
public class DualArchiveParam {
    /**
     *地址，架体全名称()
     */
    private String location;
    /**
     * 操作类型
     * 0=新增
     * 1=外借
     * 2=归还
     * 3=销毁
     * 4=修改
     * 5=删除
     */
    private Integer type;
    /**
     * 库名
     */
    private String depot;
    /**
     * 档案模板名称
     */
    private String templateName;
    /**
     * 档案唯一编号
     */
    private String sn;
    /**
     * 档案名称
     */
    private String docname;
    /**
     * 盒编号
     */
    private String box;
    /**
     * 盒名称
     */
    private String boxname;
    /**
     * 档案其它数据（Json格式）根据模板列名传参
     */
    private Map<String,String> docInfo;
}
