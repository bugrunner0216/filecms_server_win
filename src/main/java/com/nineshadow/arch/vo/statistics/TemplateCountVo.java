package com.nineshadow.arch.vo.statistics;

import lombok.Builder;
import lombok.Data;

/**
 * 统计数据
 * @author xkn
 * @date 2023年10月17日 17:47
 */
@Data
@Builder
public class TemplateCountVo {
    /**
     * 团体名称
     */
    private String name;
    /**
     * 在库
     */
    private Long inTheLibrary;
    /**
     * 借出
     */
    private Long lend;
    /**
     * 遗失
     */
    private Long loss;


    public ArchivesDistributeVo.DataValue getDataValue(Long value) {
        ArchivesDistributeVo.DataValue dataValue = new ArchivesDistributeVo.DataValue();
        dataValue.setName(name);
        dataValue.setValue(value);
        return dataValue;
    }
}
