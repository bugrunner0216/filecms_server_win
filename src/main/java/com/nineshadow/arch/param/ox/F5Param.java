package com.nineshadow.arch.param.ox;

import lombok.Data;

import java.util.List;

/**
 * 0xF5发送数据
 * @author xkn
 * @date 2023年09月26日 14:32
 */
@Data
public class F5Param {
    /**
     * 列号
     */
    private Integer rowId;
    /**
     * 页号
     */
    private Integer pageId;
    /**
     * 目录状态 0：在库；1：借出；2：注销；3：转移；4：合并；5：其它
     */
    private List<Integer> indexState;
    /**
     * 目录描述
     */
    private List<String> indexDescription;
}
