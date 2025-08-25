package com.nineshadow.arch.vo.jt;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * @author xkn
 * @date 2023年10月10日 15:58
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class X63Vo {
    /**
     * 内部列号
     */
    private Integer rowId;
    /**
     * 0、1、2、3： 左侧存放分布、右侧存放分布、左侧借出分布、右侧借出分布
     */
    private Integer fileDataType;
    /**
     * 总量
     */
    private Long count;
    /**
     * 层数
     */
    private Integer layerCount;
    /**
     * 节数
     */
    private Integer sectionCount;
    /**
     * 各层节数据
     */
    private List<Long> layerDetail;
}
