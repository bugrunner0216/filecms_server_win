package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchLendRecord;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ArchLendRecordMapper extends BaseMapper<ArchLendRecord> {

    List<ArchLendRecord> listExpireLendRecords();

    void updateStatus(List<Integer> ids, int status);

    Long countByFrameIds(@Param("frameIds") List<Integer> frameIds);
}
