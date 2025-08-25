package com.nineshadow.arch.vo.statistics;

import lombok.Data;

import java.util.List;

/**
 * 档案分布情况
 * @author xkn
 * @date 2023年10月17日 15:39
 */
@Data
public class ArchivesDistributeVo {
    /**
     * 标题
     */
    private String title;
    /**
     * 组名称
     */
    private List<String> name;
    /**
     * 统计数据
     */
    private List<Long> value;

    private List<DataValue> dataValue;

    @Data
    public static class DataValue{

        private String name;

        private Long value;

    }
}
