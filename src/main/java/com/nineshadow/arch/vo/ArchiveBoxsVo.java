package com.nineshadow.arch.vo;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fasterxml.jackson.annotation.JsonIgnore;
import com.nineshadow.arch.entity.ArchFrameData;
import com.nineshadow.arch.entity.ArchTableHead;
import com.nineshadow.arch.mapper.ArchTableHeadMapper;
import com.nineshadow.arch.service.IArchFrameDataService;
import com.nineshadow.arch.utils.SpringContextUtils;
import lombok.Data;

/**
 * *@Class:  ArchiveBoxsVo 档案盒
 * *@author: xkn
 * *@create: 2023-05-22 14:24
 **/
@Data
public class ArchiveBoxsVo {
    //盒标题
    private String boxTitle;
    //盒条码
    private String boxBarcode;
    /**
     * 位置id
     */
    private Integer position;
    /**
     * 档案全路径
     */
    private String value;
    //备注
    private String remark;
    //是否在库，true为在库，false为不在库
    private Boolean state;
    //架体位置 0-左侧 1-右侧
    private Integer direction;
    //当前档案所在列的第几节
    private Integer row;
    //当前档案所在列的第几层
    private Integer layer;
    /**
     * 模板id
     */
    private Integer templateId;
    /**
     * 模板名
     */
    private String templateName;

    //上级ID
//    @JSONField(serialize = false)
//    @JsonIgnore
//    private Integer parentId;
    //节名称
//    @JSONField(serialize = false)
    @JsonIgnore
    private String name;

    public void fillTemplateField()
    {
        IArchFrameDataService frameDataService = SpringContextUtils.getBean(IArchFrameDataService.class);
        //TODO mysql修改
        ArchFrameData frameData = frameDataService.getOne(new LambdaQueryWrapper<ArchFrameData>().eq(ArchFrameData::getFrameId, this.position)
                .eq(ArchFrameData::getBoxCode,boxBarcode).last("limit 1"));
        if (frameData == null) return;
        this.templateId = frameData.getTableId();
        ArchTableHeadMapper tableHeadMapper = SpringContextUtils.getBean(ArchTableHeadMapper.class);
        ArchTableHead archTableHead = tableHeadMapper.selectByPrimaryKey(templateId);
        if (archTableHead == null) return;
        this.templateName = archTableHead.getTableName();
    }
}
