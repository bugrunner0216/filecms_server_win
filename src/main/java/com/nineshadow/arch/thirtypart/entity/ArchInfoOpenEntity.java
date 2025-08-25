package com.nineshadow.arch.thirtypart.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.apache.commons.lang3.StringUtils;

/**
 * 档案信息开架
 * {@link com.nineshadow.arch.thirtypart.enums.CmdEnum#_0x64}
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/17
 */
@AllArgsConstructor
@NoArgsConstructor
@Builder
@Data
public class ArchInfoOpenEntity {
    /**
     * 列号
     */
    private long rowId;
    /**
     * 节号
     */
    private long sectionId;
    /**
     * 层号
     */
    private long layerId;
    /**
     * 侧总节数
     */
    private long sectionCount;
    /**
     * 侧总层数
     */
    private long layerCount;
    /**
     * 序号
     */
    private long index;
    /**
     * 总数量
     */
    private long totalCount;
    /**
     * 档案编号信息
     */
    private String fileIndex = StringUtils.EMPTY;
    /**
     * 档案位置信息
     */
    private String filePosition = StringUtils.EMPTY;
    /**
     * 档案文本数据
     */
    private String fileData = StringUtils.EMPTY;

}
