package com.nineshadow.arch.entity;

import cn.hutool.core.lang.Assert;
import com.nineshadow.arch.utils.CommonUtils;
import lombok.Data;

import java.util.HashMap;

/**
 * // cyh-01组-02区-1673882550808列-1673882551168节-2层
 *
 * @author 888
 * @since 2023/8/21
 */
@Data
public class PositionAllNodeStr {
    /**
     * 库
     */
    private String frame;
    /**
     * 组 (新需求，去掉了)
     */
//    private String group;
    /**
     * 区
     */
    private String area;
    /**
     * 列
     */
    private String column;
    /**
     * 节
     */
    private String section;
    /**
     * 层
     */
    private String layer;
    public PositionAllNodeStr addframeValue(String columnData) {
        HashMap<Integer, String> map = splitToMap(columnData);
        frame = map.getOrDefault(0, "");
//        group = map.getOrDefault(1, "0");
        area = map.getOrDefault(1, "0");
        column = map.getOrDefault(2, "0");
        section = map.getOrDefault(3, "0");
        layer = map.getOrDefault(4, "0");
//        if (!map.getOrDefault(3,"0").contains("层")){
//        } else {
//            layer= map.getOrDefault(3, "0");
//            section = map.getOrDefault(4, "0");
//        }
        return this;
    }

    /**
     * 转MAP
     * @param frameValue
     * @return
     */
    public HashMap<Integer, String> splitToMap(String frameValue){
        String[] strs = frameValue.split("-");
        Assert.isTrue(strs.length == 5,"存放位置处数据有问题");
        HashMap<Integer, String> map = new HashMap<>();
        for (int i = 0; i < strs.length; i++) {
            map.put(i, strs[i]);
        }
        return map;
    }

    /**
     * 转位置信息
     * @return
     */
    public String toFrameStr() {
        //+"-"+group
        return frame+"-"+area+"-"+column+"-"+section+"-"+layer;
    }
}
