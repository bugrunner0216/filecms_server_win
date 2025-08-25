package com.nineshadow.arch;

import cn.hutool.core.date.DateUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.nineshadow.arch.entity.ArchTableField;
import com.nineshadow.arch.mapper.ArchTableFieldMapper;
import com.nineshadow.arch.mapper.ArchTableHeadMapper;
import com.nineshadow.arch.mapper.TemplateMapper;
import com.nineshadow.arch.service.IArchTemplateService;
import com.nineshadow.arch.utils.CommonUtils;
import com.nineshadow.arch.utils.SpringContextUtils;
import com.nineshadow.arch.vo.Result;
import org.junit.jupiter.api.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit4.SpringRunner;
import org.springframework.web.client.RestTemplate;

import javax.annotation.Resource;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.*;

@RunWith(SpringRunner.class)
@SpringBootTest(classes = {ArchApplication.class})
class ArchApplicationTests {

    @Resource
    ArchTableHeadMapper archTableHeadMapper;
    @Resource
    ArchTableFieldMapper archTableFieldMapper;
    @Resource
    TemplateMapper templateMapper;
    @Autowired
    private IArchTemplateService archTemplateService;

    @Test
    void testExport(){
        List<Integer> ids = Collections.singletonList(Integer.parseInt("1"));
//        String tableName = CommonUtils.getTableNameById(2);
        List<Map<String, Object>> datas  = templateMapper.listByIds("cai_wu_dang_an_mo_ban_1", ids);
        datas.parallelStream().forEach(map -> {
            for (String key : map.keySet()) {
                if (key.toUpperCase().contains("TIME")) {
                    map.put(key, DateUtil.formatLocalDateTime((LocalDateTime) map.get(key)));
                }
            }
        });
        System.out.println(datas);
    }



    @Test
    public void xknTest(){
        Map<String,Object> map = new HashMap<>();
        Map<String,Object> map1 = new HashMap<>();
        map1.put("position",165310);
        map.put("__is3d_data",map1);
        Result test = archTemplateService.listTemplateData(402, map);
        System.out.println();
    }
}
