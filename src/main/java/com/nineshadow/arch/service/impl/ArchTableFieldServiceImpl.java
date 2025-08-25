package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchTableField;
import com.nineshadow.arch.mapper.ArchTableFieldMapper;
import com.nineshadow.arch.service.IArchTableFieldService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
@Slf4j
@Service
public class ArchTableFieldServiceImpl extends ServiceImpl<ArchTableFieldMapper, ArchTableField> implements IArchTableFieldService {

    @Override
    public Long countByDictId(Integer dictId) {
        LambdaQueryWrapper<ArchTableField> query = new LambdaQueryWrapper<>();
        query.eq(ArchTableField::getDictId, dictId);
        return count(query);
    }

    @Override
    public List<ArchTableField> getByTableId(Integer tableId) {
        return list(new LambdaQueryWrapper<ArchTableField>().eq(ArchTableField::getTableId,tableId));
    }
}
