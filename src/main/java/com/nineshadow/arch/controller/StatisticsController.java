package com.nineshadow.arch.controller;

import com.nineshadow.arch.domain.StatisticsDomain;
import com.nineshadow.arch.vo.Result;
import com.nineshadow.arch.vo.statistics.ArchivesDistributeVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 档案数据统计
 * @author xkn
 * @date 2023年10月17日 15:18
 */
@RestController
@RequestMapping("statistics")
public class StatisticsController {
    @Autowired
    private StatisticsDomain statisticsService;
    /**
     * 档案分布图
     * @param frameId 架体ID
     * @return
     */
    @RequestMapping("archivesDistribute")
    public Result<?> archivesDistribute(Integer frameId){
        List<ArchivesDistributeVo> list = statisticsService.archivesDistribute(frameId);
        return Result.OK(list);
    }
}
