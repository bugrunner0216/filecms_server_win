package com.nineshadow.arch.coverter;

import com.nineshadow.arch.entity.ArchPersonalized;
import com.nineshadow.arch.entity.ArchTableColumns;
import com.nineshadow.arch.entity.ArchTableField;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.vo.TemplateColumn;
import org.apache.commons.lang.StringUtils;

import java.util.*;
import java.util.stream.Collectors;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/13
 */
public class TemplateColumnsConverter {

    /**
     * 根据个性化和表模板配置返回表头数据
     *
     * @param archTableFields
     * @param archPersonalizeds
     * @return
     */
    public static List<TemplateColumn> toTemplateColumns(Integer tableId, List<ArchTableField> archTableFields, List<ArchPersonalized> archPersonalizeds, Integer positionFlag) {
        ArrayList<TemplateColumn> res = new ArrayList<>();
        for (ArchTableField archTableField : archTableFields) {
            TemplateColumn templateColumn = new TemplateColumn();
            templateColumn.setTitle(archTableField.getTitle());
            templateColumn.setDataIndex(archTableField.getFieldName());
            templateColumn.setWidth(archTableField.getWidth());
            templateColumn.setType(archTableField.getFieldType());
            templateColumn.setDictId(archTableField.getDictId());
            templateColumn.setStatisticFlag(archTableField.getStatisticFlag());
            if (!archPersonalizeds.isEmpty()) {
                ArchPersonalized temp = null;
                for (ArchPersonalized archPersonalized : archPersonalizeds) {
                    if (Objects.equals(archPersonalized.getTitle(), archTableField.getTitle())) {
                        temp = archPersonalized;
                        break;
                    }
                }
                if (Objects.nonNull(temp)) {
                    if (Objects.nonNull(temp.getWidth())) {
                        templateColumn.setWidth(temp.getWidth());
                    }
                    templateColumn.setVisualFlag(temp.getVisualFlag());
                    templateColumn.setQueryFlag(temp.getQueryFlag());
                    templateColumn.setSorter(temp.getSorter());
                    if (Objects.nonNull(temp.getFixed()) && temp.getFixed() == 1) {
                        templateColumn.setFixed("left");
                    } else {
                        templateColumn.setFixed("");
                    }
                }
                archPersonalizeds.remove(temp);
            } else {
                templateColumn.setVisualFlag((byte) 1);
                templateColumn.setQueryFlag((byte) 0);
                templateColumn.setSorter((byte) 0);
                templateColumn.setFixed(null);

            }
            res.add(templateColumn);
        }
        TemplateColumn statusColumn = new TemplateColumn();
        statusColumn.setTitle("在库状态");
        statusColumn.setDataIndex("STATUS");
        statusColumn.setWidth(100);
        statusColumn.setVisualFlag(positionFlag.byteValue());
        res.add(statusColumn);
        TemplateColumn positionColumn = new TemplateColumn();
        positionColumn.setTitle("存放位置");
        positionColumn.setDataIndex("POSITION");
        positionColumn.setWidth(400);
        positionColumn.setVisualFlag(positionFlag.byteValue());
        res.add(positionColumn);
        TemplateColumn attachmentColumn = new TemplateColumn();
        attachmentColumn.setTitle("附件");
        attachmentColumn.setDataIndex("ATTACHMENT");
        attachmentColumn.setWidth(100);
        attachmentColumn.setVisualFlag(positionFlag.byteValue());
        res.add(attachmentColumn);
        ArchTableColumns archTableColumns = HallServer.archTableColumnsMapper.selectByTableId(tableId);
        if (Objects.nonNull(archTableColumns) && StringUtils.isNotBlank(archTableColumns.getColumns())) {
            Map<String, TemplateColumn> map = res.stream().collect(Collectors.toMap(TemplateColumn::getDataIndex, item -> item));
            List<String> columns = Arrays.asList(archTableColumns.getColumns().split(","));
            res = (ArrayList<TemplateColumn>) columns.stream().map(map::get).collect(Collectors.toList());
        }
        return res;
    }
}
