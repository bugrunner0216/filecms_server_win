package com.nineshadow.arch.utils;

import com.alibaba.fastjson.JSONObject;
import com.nineshadow.arch.param.print.PrintParam;
import com.nineshadow.arch.vo.print.PrintResult;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

import java.util.List;

/**
 * 打印
 */
@Slf4j
@Component
public class PrintService {
    @Value("${printUrl}")
    public String url ;//= "http://127.0.0.1:3000/api/printTask";

    @Autowired
    private RestTemplate restTemplate;
    /**
     * 打印
     * @return
     */
    public PrintResult print(List<PrintParam> params){
        try {
            String responseBody = "";
            for (PrintParam printParam:params) {
                HttpHeaders headers = new HttpHeaders();
                headers.setContentType(MediaType.APPLICATION_JSON);
                // 构建请求实体
                HttpEntity<PrintParam> requestEntity = new HttpEntity<>(printParam, headers);
                ResponseEntity<String> responseEntity = restTemplate.postForEntity(url, requestEntity, String.class);
                responseBody  = responseEntity.getBody();
                log.info("返回内容：{}",responseBody);
            }
            return JSONObject.parseObject(responseBody,PrintResult.class);
        }catch (Exception e){
            e.printStackTrace();
            log.error(e.getMessage());
        }
        PrintResult result = new PrintResult();
        result.setStatus("err");
        result.setDesc("请求硬件打印接口失败");
        return result;
    }
}
