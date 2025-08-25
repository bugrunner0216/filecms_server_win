package com.nineshadow.arch.utils;

import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;
import java.util.Arrays;
import java.util.List;

/**
 * gbk编码转换工具
 * @author xkn
 * @date 2023年10月09日 10:17
 */
public class GBKUtils {
    /**
     * 转GBK字节数据
     * @param value
     * @return
     */
    public static Integer[] toByteArray(String value){
        try {
            byte[] bytes = value.getBytes("GBK");
            // 创建整数数组来存储字节数组中每个字节的值
            Integer[] intArray = new Integer[bytes.length];
            // 将每个字节的值存储到整数数组中
            for (int i = 0; i < bytes.length; i++) {
                intArray[i] = bytes[i] & 0xFF; // 使用位掩码操作将字节转换为无符号整数
            }
            return intArray;
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException(e);
        }
    }
    public static List<Integer> toByteList(String value){
        return Arrays.asList(toByteArray(value));
    }
    /**
     * 将字节数组转换为中文字符串
     * @param gbk
     * @return
     */
    public static String toValueByByteArray(Integer[] gbk){
        byte[] bytes = new byte[gbk.length];
        for (int i = 0; i < gbk.length; i++) {
            bytes[i] = gbk[i].byteValue();
        }
//        // 将 byte 数组转换为中文字符串
        return new String(bytes, Charset.forName("GBK"));
    }

    public static String toValueByByteList(List<Integer> queryData) {
        Integer[] gbk = new Integer[queryData.size()];
        return toValueByByteArray(queryData.toArray(gbk));
    }
}
