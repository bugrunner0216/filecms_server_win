package com.nineshadow.arch.thirtypart.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.apache.commons.lang3.StringUtils;

/**
 * 语音配置
 * {@link com.nineshadow.arch.thirtypart.enums.CmdEnum#_0xBC}
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/18
 */
@AllArgsConstructor
@NoArgsConstructor
@Data
public class SoundSettingEntity {
    /**
     * 架体称呼
     */
    private String frameName = StringUtils.EMPTY;
    /**
     * 存放物品称呼
     */
    private String itemName = StringUtils.EMPTY;
    /**
     * 本地打开描述
     */
    private String localOpenName = StringUtils.EMPTY;
    /**
     * 远程打开描述
     */
    private String remoteOpenName = StringUtils.EMPTY;
    /**
     * 本地关闭描述
     */
    private String localCloseName = StringUtils.EMPTY;
    /**
     * 远程关闭描述
     */
    private String remoteCloseName = StringUtils.EMPTY;

}
