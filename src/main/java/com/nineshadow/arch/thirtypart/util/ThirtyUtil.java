package com.nineshadow.arch.thirtypart.util;

import com.alibaba.fastjson.JSON;
import com.nineshadow.arch.thirtypart.dto.ParamDto;
import com.nineshadow.arch.thirtypart.dto.ResultDto;
import com.nineshadow.arch.thirtypart.entity.IpPortEntity;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.converter.StringHttpMessageConverter;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

import javax.annotation.PostConstruct;
import java.nio.charset.StandardCharsets;
import java.util.Collections;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/16
 */
@Slf4j
@Component
public class ThirtyUtil {

    private final Executor executor = Executors.newFixedThreadPool(Runtime.getRuntime().availableProcessors());

    private static final RestTemplate restTemplate;

    static {
        restTemplate = new RestTemplate();
        restTemplate.getMessageConverters().add(new StringHttpMessageConverter(StandardCharsets.UTF_8));
    }
    @Value("${hardware.domain}")
    private String domain = "http://shxt.natapp4.cc";
    @Value("${hardware.callback}")
    private String callback;

    /**
     * 设置硬件回传数据地址
     *
     */
    @PostConstruct
    public void init() {
        executor.execute(() -> {
            String res = restTemplate.postForObject(domain + "/SetURL", Collections.singletonMap("url", callback), String.class);
            log.info("{},设置硬件回传数据地址:{}",domain + "/SetURL",res);
        });
    }

    public void setIpPort(IpPortEntity entity) {
        String res = restTemplate.postForObject(domain + "/SetIPPort", entity, String.class);
        log.info("setIpPort: {}", res);
    }

    public void asynExecute(ParamDto paramDto) {
        log.info("参数: {}", JSON.toJSONString(paramDto));
        executor.execute(() -> {
            ResultDto res = restTemplate.postForObject(domain + "/deviceToServer", paramDto, ResultDto.class);
//            log.info("参数: {}, 返回值: {}", JSON.toJSONString(paramDto), JSON.toJSONString(res));
        });
    }
    public void synExecute(ParamDto paramDto) {
        ResultDto res = restTemplate.postForObject(domain + "/deviceToServer", paramDto, ResultDto.class);
        log.info("参数: {}, 返回值: {}", JSON.toJSONString(paramDto), JSON.toJSONString(res));
    }
    public void postForObject(ParamDto paramDto){
        ResultDto res = restTemplate.postForObject(domain + "/deviceToServer", paramDto, ResultDto.class);
        log.info("请求参数: {}", JSON.toJSONString(paramDto), JSON.toJSONString(res));
    }
    public static void main(String[] args) {
        ThirtyUtil thirtyUtil = new ThirtyUtil();
        ParamDto paramDto = CmdEnum._0xCA.toParamDto(1)
                // .addParam("rowId", 0)
                // .addParam("sectionId", 1)
                // .addParam("layerId", 1)
                // .addParam("sectionCount", 2)
                // .addParam("layerCount", 5)
                // .addParam("index", 1)
                // .addParam("totalCount", 1)
                // .addParam("fileIndex", "20230530")
                // .addParam("filePosition", "1区1列右两节2层")
                // .addParam("fileData", "文书档案");
        ;
        thirtyUtil.asynExecute(paramDto);
    }

}

