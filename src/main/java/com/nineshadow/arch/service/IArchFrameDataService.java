package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchFrameData;
import com.nineshadow.arch.vo.ArchiveBoxsVo;

import java.util.List;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/20
 */
public interface IArchFrameDataService extends IService<ArchFrameData> {
    /**
     * 查询总量
     * @param frameIds
     * @return
     */
    Long countByFrameIds(List<Integer> frameIds);
    Long countByFrameId(Integer frameId);

    /**
     * 根据档案id获取档案盒数据
     * @param frameIds
     * @return
     */
    List<ArchiveBoxsVo> getArchiveBoxs(List<Integer> frameIds);

    /**
     * 删除数据
     * @param tableId 表id
     * @param dataId  记录id
     */
    void removeByTableIdAndDataId(Integer tableId, Integer dataId);

    /**
     * 获取数据
     * @param tableId
     * @param dataId
     * @return
     */
    ArchFrameData getTableIdAndDataId(Integer tableId, Integer dataId);
}
