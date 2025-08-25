package com.nineshadow.arch.param;

import lombok.Builder;
import lombok.Data;

/**
 * *@Class:  RecordsDisposition 档案处理
 * *@author: xkn
 * *@create: 2023-05-09 16:06
 **/
@Data
@Builder
public class RecordsDisposition {
    /**
     * 列号
     */
    private Integer rowId;
    /**
     * 节号
     */
    private Integer sectionId;
    /**
     * 层号
     */
    private Integer layerId;
    /**
     * 侧总节数
     */
    private Integer sectionCount;
    /**
     * 侧总层数
     */
    private Integer layerCount;
    /**
     * 序号
     */
    private Integer index;
    /**
     * 总数量
     */
    private Integer totalCount;
    /**
     * 档案编号信息
     */
    private String fileIndex;
    /**
     * 档案位置信息
     */
    private String filePosition;
    /**
     * 档案文本数据
     */
    private String fileData;
}
