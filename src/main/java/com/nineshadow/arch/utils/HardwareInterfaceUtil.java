package com.nineshadow.arch.utils;

import com.alibaba.fastjson.JSONObject;
import com.nineshadow.arch.vo.HardwareVo;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

/**
 * *@Class:  HardwareInterfaceUtil 硬件接口工具类
 * *@author: xkn
 * *@create: 2023-05-09 14:54
 **/
@Slf4j
@Component
public class HardwareInterfaceUtil {
    /**
     * 硬件接口请求URL
     */
    @Value("${hardwareInterface}")
    private String hardwareInterface;

    /**
     * 档案信息开架
     * @param requestDate
     * @return
     */
    public HardwareVo archiveInformation(JSONObject requestDate){
        try{
            // 发送 POST 请求
            String resultStr = HttpUtils.doPostJson(hardwareInterface,requestDate.toJSONString());
            HardwareVo result = JSONObject.parseObject(resultStr, HardwareVo.class);
            return result;
        } catch (Exception e){
            log.error("硬件接口请求失败",e);
        }
        return null;
    }

    public static void main(String[] args) {
        try{
            JSONObject object = new JSONObject();
            object.put("area",1);
            object.put("cmd","0xC5");
            object.put("desc","获取温湿度");
            object.put("params",null);
            // 发送 POST 请求
            String resultStr = HttpUtils.doPostJson("http://shxt.natapp4.cc/deviceToServer",object.toJSONString());
            HardwareVo result = JSONObject.parseObject(resultStr, HardwareVo.class);
            System.out.println(resultStr);
        } catch (Exception e){
            log.error("硬件接口请求失败",e);
        }
    }
}
