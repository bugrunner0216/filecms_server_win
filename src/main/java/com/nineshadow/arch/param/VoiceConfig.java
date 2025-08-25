package com.nineshadow.arch.param;

import lombok.Data;

/**
 * *@Class:  VoiceConfig 语音配置
 * *@author: xkn
 * *@create: 2023-05-09 16:44
 **/
@Data
public class VoiceConfig {
    /**
     * 架体称呼
     */
    private String frameName;
    /**
     * 存放物品称呼
     */
    private String itemName;
    /**
     * 本地打开描述
     */
    private String localOpenName;
    /**
     * 远程打开描述
     */
    private String remoteOpenName;
    /**
     * 本地关闭描述
     */
    private String localCloseName;
    /**
     * 远程关闭描述
     */
    private String remoteCloseName;
}
