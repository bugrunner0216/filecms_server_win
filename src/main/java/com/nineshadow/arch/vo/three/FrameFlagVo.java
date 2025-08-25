package com.nineshadow.arch.vo.three;

import lombok.Builder;
import lombok.Data;
import org.apache.commons.math3.genetics.Fitness;

/**
 * 开架闭架状态
 * @author xkn
 * @date 2023年09月21日 16:24
 */
@Data
@Builder
public class FrameFlagVo {
    /**
     * 是否开架 0_否 1_是
     */
    private Integer openFlag;
    /**
     * 是否锁架 0_未锁架 1_锁架
     */
    private Integer lockFlag;
    /**
     * 是否通风 0-否 1-是
     */
    private Integer ventilateFlag;
}
