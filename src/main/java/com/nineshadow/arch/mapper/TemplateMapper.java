package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.dto.TemplateDto;
import com.nineshadow.arch.dto.vo.UnifyQueryVo;
import com.nineshadow.arch.entity.ArchTableField;
import com.nineshadow.arch.entity.BaseTemplateData;
import com.nineshadow.arch.vo.ArchiveBoxsVo;
import org.apache.ibatis.annotations.Param;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/12
 */
public interface TemplateMapper {
    /**
     * 通过模板名和模板属性生成模板
     *
     * @param tableName
     * @param tableFields
     */
    void generateTable(@Param("tableName") String tableName, @Param("tableFields") List<ArchTableField> tableFields);

    /**
     * 删除模板
     *
     * @param tableName
     */
    void deleteTemplate(@Param("tableName") String tableName);

    /**
     * 修改模板属性
     *
     * @param tableName
     * @param fieldName
     * @param archTableField
     */
    void changeField(@Param("tableName") String tableName, @Param("fieldName") String fieldName, @Param("field") ArchTableField archTableField);

    /**
     * 删除模板属性
     *
     * @param tableName
     * @param fieldName
     */
    void deleteField(@Param("tableName") String tableName, @Param("fieldName") String fieldName);

    /**
     * 添加模板属性
     *
     * @param tableName
     * @param archTableField
     */
    void addField(@Param("tableName") String tableName, @Param("field") ArchTableField archTableField);

    /**
     * 添加模板数据
     *
     * @param tableName
     * @param data
     */
    Integer addData(@Param("tableName") String tableName, @Param("data") Map<String, Object> data);

    /**
     * 分页查询模板数据
     *
     * @param page
     * @param sql
     * @return
     */
    Page<HashMap<String, Object>> page(Page<HashMap<String, Object>> page,
                                   @Param("sql") String sql);

    /**
     * 编辑模板数据
     *
     * @param tableName
     * @param id
     * @param data
     */
    void editData(@Param("tableName") String tableName, @Param("id") Object id, @Param("data") Map<String, Object> data);

    /**
     * 统计模板字段数量
     *
     * @param tableName
     * @param fieldName
     * @return
     */
    Integer statisticNum(@Param("sql") String sql, @Param("tableName") String tableName, @Param("fieldName") String fieldName);

    /**
     * 修改数据在架状态
     *
     * @param tableName
     * @param id
     * @param status    {@link com.nineshadow.arch.constant.TemplateDataStatusConstant}
     */
    void updateStatus(@Param("tableName") String tableName, @Param("id") String id, @Param("status") Integer status);

    /**
     * 统计本库外借数量
     *
     * @param tableName
     * @return
     */
    Integer statisticLendNum(@Param("tableName") String tableName);

    /**
     * 修改数据删除状态
     *
     * @param tableName
     * @param id
     * @param status
     */
    void updateDeletedStatus(@Param("tableName") String tableName, @Param("id") Object id, Integer status);

    /**
     * 修改数据位置信息
     *
     * @param tableName
     * @param id
     * @param value
     */
    void updatePosition(@Param("tableName") String tableName, @Param("id") Object id, @Param("position") String value);

    /**
     * 通过id获取数据
     *
     * @param tableName
     * @param ids
     * @return
     */
    List<Map<String, Object>> listByIds(@Param("tableName") String tableName, @Param("ids") List<Integer> ids);

    /**
     * 获取所有序号
     *
     * @param tableName
     * @return
     */
    List<String> getAllSns(@Param("tableName") String tableName);

    List<Map<String, Object>> listBoxCodes(IPage page,
                                           @Param("tableName") String tableName,
                                           @Param("boxCode") String boxCode,
                                           @Param("boxTitle") String boxTitle);

    List<Map<String, Object>> listByBoxCode(@Param("tableName") String tableName, @Param("boxCode") Object boxCode);

    BaseTemplateData getBaseInfo(@Param("tableName") String tableName, @Param("id") String id);

    Integer selectMaxId(@Param("tableName") String tableName);

    /**
     * 修改字段属性
     *
     * @param tableName 表名
     * @param fieldName 字段名
     * @param fieldType 新属性
     */
    void modifyFieldType(@Param("tableName") String tableName,
                         @Param("fieldName") String fieldName,
                         @Param("fieldType") String fieldType);

    /**
     * 修改字段名
     *
     * @param tableName 表名
     * @param oldFieldName 旧字段名
     * @param fieldName 新字段名
     */
    void renameFieldName(@Param("tableName") String tableName,
                         @Param("oldFieldName") String oldFieldName,
                         @Param("fieldName") String fieldName);

    /**
     * 查询 档案盒
     * @param frameIds
     * @param tableNames
     * @return
     */
    List<ArchiveBoxsVo> listArchiveBoxs(@Param("frameIds") List<Integer> frameIds, @Param("tableNames") List<String> tableNames);

    /**
     * 校验表是否存在
     */
    String  checkTableExists(@Param("tableName") String tableName);

    List<TemplateDto> listByTableNamesAndPosition(@Param("tableNames") List<String> tableNames, @Param("position") Integer position, @Param("f5Type") int f5Type, @Param("limit") int limit);

    List<Map<String, Object>> listByTableNamesAndSnAndName(@Param("tables") List<String> tables, @Param("name") String name, @Param("sn") String sn);

    List<UnifyQueryVo> listUnifyQueryVo(@Param("tables") List<String> tables, @Param("name") String name, @Param("sn") String sn);

    Long countByTableNamesAndPositionAndStatus(@Param("tableNames") List<String> tableNames, @Param("position") Integer position, @Param("status") int status);

    Long countByTableNamesAndPositionsAndStatus(@Param("tableNames") List<String> tableNames, @Param("positions") List<Integer> positions, @Param("status") Integer status);

    /**
     * 复制字段内容
     * @param tableName  表名
     * @param newColumn  目标字段
     * @param oldColumn  复制字段
     */
    void copyField(@Param("tableName") String tableName, @Param("newColumn") String newColumn, @Param("oldColumn") String oldColumn);

    /**
     * 添加备注
     * @param tableName
     * @param fieldName
     * @param title
     */
    void addFieldComments(@Param("tableName") String tableName, @Param("fieldName") String fieldName,@Param("fieldType") String fieldType, @Param("comments") String comments);

    /**
     * 添加索引
     * @param tableName
     * @param name
     * @param fieldName
     */
    void addBots(@Param("tableName") String tableName, @Param("name") String name, @Param("fieldName") String fieldName);

    /**
     * 更新所有上下架状态
     * @param tableName
     * @param status
     * @return
     */
    Boolean updateAllStatus(@Param("tableName") String tableName, @Param("status") Integer status);

    Map<String, Object> getBySn(@Param("tableName") String tableName, @Param("sn") String sn);

    void updateStatusBySn(@Param("tableName") String tableName, @Param("status") Integer status, @Param("sn") String sn);

    void removeTemplateAndSn(@Param("tableName") String tableName, @Param("sn") String sn);

    void updateDeletedFlag(@Param("tableName") String tableName, @Param("sn") String sn, @Param("deleteFlag") Integer deleteFlag);

    void removeTemplateAndId(@Param("tableName") String tableName, @Param("dataId") Integer dataId);
}
