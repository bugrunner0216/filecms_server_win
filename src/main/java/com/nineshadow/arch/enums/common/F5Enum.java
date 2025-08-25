package com.nineshadow.arch.enums.common;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * @author xkn
 * @date 2023年09月26日 14:17
 */
@Getter
@AllArgsConstructor
public enum F5Enum {
    /**
     * 左侧该格位所有存放档案
     */
    TYPE_0(0,0,0,"左侧该格位所有存放档案"),
    /**
     * 左侧该格位所有在库档案
     */
    TYPE_1(1,1,0,"左侧该格位所有在库档案."),
    /**
     * 左侧该格位所有借出档案
     */
    TYPE_2(2,2,0,"左侧该格位所有借出档案."),
    /**
     * 右侧该格位所有存放档案
     */
    TYPE_3(3,0,1,"右侧该格位所有存放档案"),
    /**
     * 右侧该格位所有在库档案
     */
    TYPE_4(4,1,1,"右侧该格位所有在库档案"),
    /**
     * 右侧该格位所有借出档案
     */
    TYPE_5(5,2,1,"右侧该格位所有借出档案"),
    ;
    /**
     * 查询类型
     * 0 左侧该格位所有存放档案。
     * 1 左侧该格位所有在库档案.
     * 2 左侧该格位所有借出档案.
     * 3 右侧该格位所有存放档案.
     * 4 右侧该格位所有在库档案.
     * 5 右侧该格位所有借出档案.
     *
     */
    private int queryType;

    /**
     * 查询类型 0-存放档案 1-在库档案 2-借出档案
     */
    private int type;
    /**
     * 位置 0-左 1-右
     */
    private int position;
    /**
     * 备注
     */
    private String msg;

    public static F5Enum getByQueryType(int queryType){
        for(F5Enum f5Enum:values()){
            if (f5Enum.getQueryType() == queryType){
                return f5Enum;
            }
        }
        throw new RuntimeException("类型不存在");
    }
}
