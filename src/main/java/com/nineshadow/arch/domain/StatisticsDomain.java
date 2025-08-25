package com.nineshadow.arch.domain;

import cn.hutool.core.stream.CollectorUtil;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.enums.FrameEnum;
import com.nineshadow.arch.enums.template.ArchivesDistributeEnum;
import com.nineshadow.arch.enums.template.TemplateStatusEnum;
import com.nineshadow.arch.mapper.ArchFrameMapper;
import com.nineshadow.arch.service.IArchFrameDataService;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.service.IArchTemplateService;
import com.nineshadow.arch.vo.statistics.ArchivesDistributeVo;
import com.nineshadow.arch.vo.statistics.TemplateCountVo;
import net.sf.jsqlparser.expression.DateValue;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 数据统计Domain
 * @author xkn
 * @date 2023年10月17日 15:46
 */
@Service
public class StatisticsDomain {
    @Autowired
    private IArchTemplateService templateService;
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private IArchFrameDataService frameDataService;
    @Autowired
    private ArchFrameMapper archFrameMapper;
    /**
     * 统计档案分布状况
     * @param frameId
     * @return
     */
    public List<ArchivesDistributeVo> archivesDistribute(Integer frameId) {
//        ArchFrame framee = new ArchFrame();
//        framee.setId(frameId);
//        framee.setValue("arch_frame");
//        archFrameMapper.test(framee);
        List<ArchivesDistributeVo> list = new ArrayList<ArchivesDistributeVo>();
        List<TemplateCountVo> templateCountVos = new ArrayList<>();
        //查组数据
        List<String> tabels = templateService.listTableNameByFrameId(frameId);
        //查团体
        List<ArchFrame> frames = frameService.getByParentId(frameId);
        List<Integer> ids;
        Long inTheLibrary;
        Long lend;
        Long loss;
        for (ArchFrame frame:frames) {
            ids = frameService.listIdByParentAndType(frame,FrameEnum.NODAL_LAYER.getKey());
            if (!CollectionUtils.isEmpty(ids)){
                //查在库量
                inTheLibrary = templateService.countByTableNamesAndPositionsAndStatus(tabels,ids,TemplateStatusEnum.IN_STOCK.getKey());;
                //查借出量
                lend = templateService.countByTableNamesAndPositionsAndStatus(tabels,ids,TemplateStatusEnum.ON_LOAN.getKey());
                //查遗失量
                loss = templateService.countByTableNamesAndPositionsAndStatus(tabels,ids,TemplateStatusEnum.LOSS.getKey());
            } else {
                inTheLibrary = 0L;
                lend = 0L;
                loss = 0L;
            }
            templateCountVos.add(TemplateCountVo.builder().name(frame.getName()).inTheLibrary(inTheLibrary).lend(lend).loss(loss).build());
        }
        for (ArchivesDistributeEnum archivesDistributeEnum:ArchivesDistributeEnum.values()) {
            ArchivesDistributeVo vo = new ArchivesDistributeVo();
            vo.setTitle(archivesDistributeEnum.getValue());
            vo.setName(templateCountVos.stream().map(TemplateCountVo::getName).collect(Collectors.toList()));
            switch (archivesDistributeEnum){
                case IN_STOCK:
                    vo.setValue(templateCountVos.stream().map(TemplateCountVo::getInTheLibrary).collect(Collectors.toList()));
                    vo.setDataValue(templateCountVos.stream().map(i->i.getDataValue(i.getInTheLibrary())).collect(Collectors.toList()));
                    break;
                case LOSS:
                    vo.setValue(templateCountVos.stream().map(TemplateCountVo::getLoss).collect(Collectors.toList()));
                    vo.setDataValue(templateCountVos.stream().map(i->i.getDataValue(i.getLoss())).collect(Collectors.toList()));
                    break;
                case ON_LOAN:
                    vo.setValue(templateCountVos.stream().map(TemplateCountVo::getLend).collect(Collectors.toList()));
                    vo.setDataValue(templateCountVos.stream().map(i->i.getDataValue(i.getLend())).collect(Collectors.toList()));
                    break;
            }
            list.add(vo);
        }
        return list;
    }
}
