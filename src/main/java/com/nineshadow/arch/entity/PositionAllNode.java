package com.nineshadow.arch.entity;

import cn.hutool.core.lang.Assert;
import com.nineshadow.arch.utils.CommonUtils;
import lombok.Data;

import java.util.HashMap;
import java.util.Objects;

/**
 * // cyh-01组-02区-1673882550808列-1673882551168节-2层
 *
 * @author 888
 * @since 2023/8/21
 */
@Data
public class PositionAllNode {
    /**
     * 库
     */
    private String frame;
    /**
     * 组
     */
    private Long group;
    /**
     * 区
     */
    private Long area;
    /**
     * 列
     */
    private Long column;
    /**
     * 节
     */
    private Long section;
    /**
     * 层
     */
    private Long layer;
    public PositionAllNode(){

    }
    /**
     * @param frameValue 例如: cyh-01组-02区-1673882550808列-1673882551168节-2层
     */
    public PositionAllNode(String frameValue) {
        String[] strs = frameValue.split("-");
        HashMap<Integer, String> map = new HashMap<>();
        for (int i = 0; i < strs.length; i++) {
            map.put(i, strs[i]);
        }
        frame = map.getOrDefault(0, "");
        if (Objects.equals(strs.length,5)){
            area = CommonUtils.extraNum(map.getOrDefault(1, "0"));
            column = CommonUtils.extraNum(map.getOrDefault(2, "0"));
            section = CommonUtils.extraNum(map.getOrDefault(3, "0"));
            layer = CommonUtils.extraNum(map.getOrDefault(4, "0"));
        } else {
            group = CommonUtils.extraNum(map.getOrDefault(1, "0"));
            area = CommonUtils.extraNum(map.getOrDefault(2, "0"));
            column = CommonUtils.extraNum(map.getOrDefault(3, "0"));
            section = CommonUtils.extraNum(map.getOrDefault(4, "0"));
            layer = CommonUtils.extraNum(map.getOrDefault(5, "0"));
        }
    }
//
//    public PositionAllNode addframeValue(String columnData) {
//        HashMap<Integer, String> map = splitToMap(columnData);
//        frame = map.getOrDefault(0, "");
//        group = CommonUtils.extraNum(map.getOrDefault(1, "0"));
//        area = CommonUtils.extraNum(map.getOrDefault(2, "0"));
//        column = CommonUtils.extraNum(map.getOrDefault(3, "0"));
//        if (map.getOrDefault(4,"0").contains("节")){
//            section = CommonUtils.extraNum(map.getOrDefault(4, "0"));
//            layer = CommonUtils.extraNum(map.getOrDefault(5, "0"));
//        } else {
//            layer= CommonUtils.extraNum(map.getOrDefault(4, "0"));
//            section = CommonUtils.extraNum(map.getOrDefault(5, "0"));
//        }
//        return this;
//    }

    /**
     * 转MAP
     * @param frameValue
     * @return
     */
    public HashMap<Integer, String> splitToMap(String frameValue){
        String[] strs = frameValue.split("-");
        Assert.isTrue(strs.length == 6,"存放位置处数据有问题");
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
        return frame+"-"+group+"-"+area+"-"+column+"-"+section+"-"+layer;
    }
}
