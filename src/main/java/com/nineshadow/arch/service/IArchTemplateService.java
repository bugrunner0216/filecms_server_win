package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.dto.TemplateDto;
import com.nineshadow.arch.dto.vo.UnifyQueryVo;
import com.nineshadow.arch.entity.*;
import com.nineshadow.arch.vo.ArchiveBoxsVo;
import com.nineshadow.arch.vo.LendNotReturnMsg;
import com.nineshadow.arch.vo.Result;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
public interface IArchTemplateService {
    /**
     * 生成模板
     *
     * @param tableId
     * @param tableFields
     */
    void generateTemplate(Integer tableId, List<ArchTableField> tableFields);

    /**
     * 修改模板属性
     *
     * @param tableName
     * @param fieldName
     * @param archTableField
     */
    void changeField(String tableName, String fieldName, ArchTableField archTableField);

    /**
     * 删除模板属性
     *
     * @param tableName
     * @param fieldName
     */
    void deleteField(String tableName, String fieldName);

    /**
     * 添加模板属性
     *
     * @param tableName
     * @param archTableField
     */
    void addField(String tableName, ArchTableField archTableField);

    /**
     * 添加模板数据
     *
     * @param tableName
     * @param data
     */
    void addData(String tableName, Map<String, Object> data);

    /**
     * 编辑模板数据
     *
     * @param tableName
     * @param data
     */
    void editData(String tableName, Map<String, Object> data);

    /**
     * 分页查询模板数据
     *
     * @param page
     * @param tableName
     * @param orderBy
     * @param orderDirect
     * @param map
     * @param saveFlag
     */
    void page(Page<HashMap<String, Object>> page, String tableName, String orderBy, String orderDirect, Map<String, Object> map, Integer saveFlag);

    /**
     * 删除模板
     *
     * @param tableName
     */
    void deleteTemplate(String tableName);

    /**
     * 导入模板数据
     *
     * @param tableId
     * @param multipartFile
     * @param response
     * @throws IOException
     */
    void importData(Integer tableId, MultipartFile multipartFile, HttpServletResponse response) throws IOException;

    /**
     * 保存数据到指定架体
     *
     * @param frameId
     * @param tableId
     * @param datas
     * @return
     */
    Boolean saveToFrame(Integer frameId, Integer tableId, List<Map<String, Object>> datas);

    /**
     * 修改档案状态状态
     *
     * @param tableName
     * @param status
     * @param ids
     */
    void updateStatus(String tableName, List<String> ids, Integer status);

    List<UnifyQueryVo> listUnifyQueryVo(List<String> tables, String name, String sn);

    /**
     * 导出模板数据
     *
     * @param tableId
     * @param ids
     * @param response
     * @throws IOException
     */
    void exportData(Integer tableId, List<Integer> ids, HttpServletResponse response) throws IOException;

    /**
     * 销毁模板数据
     *
     * @param tableId
     * @param datas
     */
    void destroyData(Integer tableId, List<Map<String, Object>> datas);

    /**
     * 统计外借数据
     *
     * @param tableName
     * @return
     */
    Map<String, Integer> statisticLendMsg(String tableName);

    /**
     * 恢复回收站数据
     *
     * @param archRecycles
     */
    void recoverRecycleData(List<ArchRecycle> archRecycles);

    /**
     * 彻底删除数据
     *
     * @param archRecycles
     */
    void completeDeleteData(List<ArchRecycle> archRecycles);

    /**
     * 移动数据到指定架体
     *
     * @param frameId
     * @param tableId
     * @param boxCode
     * @param boxTitle
     * @param datas
     */
    void moveDataToFrame(Integer frameId, Integer tableId, String boxCode, String boxTitle, List<Map<String, Object>> datas);

    /**
     * 统计数据
     *
     * @return
     */
    Map<String, Object> statisticData();

    /**
     * 外借未归还信息列表
     *
     * @param page
     * @param lendName
     * @param lendNum
     * @param lendId
     */
    Page<LendNotReturnMsg> listLendNotReturnMsg(Page<ArchLendRecord> page, String lendName, String lendNum, String lendId, String name, String sn);

    /**
     * 遗失
     *
     * @param msgs
     */
    void loseData(List<LendNotReturnMsg> msgs);

    /**
     * 归还
     *
     * @param name
     * @param msgs
     */
    void returnData(String name, List<LendNotReturnMsg> msgs);

    /**
     * 外借报表列表
     *
     * @param page
     * @param begin
     * @param end
     * @param status
     * @param reason
     * @return
     */
    Page<Map<String, Object>> listLendMsg(Page<ArchLendRecord> page, Integer tableId, String begin, String end, Integer status, String reason);

    /**
     * 导出外借数据
     *
     * @param datas
     */
    void exportLendMsg(List<List<String>> datas, HttpServletResponse response) throws IOException;

    /**
     * 统计模板数据
     *
     * @param tableId
     * @return
     */
    Map<String, Integer> statisticByTableId(Integer tableId);

    /**
     * 导入模板
     *
     * @param frameId
     * @param multipartFile
     */
    Integer  importTemplate(Integer frameId, String templateName, Integer type, MultipartFile multipartFile) throws IOException;

    List<Map<String, Object>> listLendMsgByIds(List<String> ids);

    List<LendNotReturnMsg> listLendNotReturnMsgByIds(List<String> strings);

    List<Map<String,Object>> listMergeData(IPage page, String tableName, String boxCode, String boxTitle);

    Result addTemplateData(Integer tableId, List<Map<String, Object>> datas);

    Result listTemplateData(Integer tableId, Map<String, Object> map);

    Result addTemplateField(Integer tableId, List<ArchTableField> archTableFields);

    void deleteTemplateField(Integer tableId, List<ArchTableField> archTableFields);

    Result changeTemplateField(Integer tableId, List<ArchTableField> archTableFields);

    void deleteTemplate(Integer tableId);

    Object addTemplate(ArchTableHead tableHead);

    Result listLibWithTemplate();

    void lendToUser(ArchLendRecord archLendRecord);

    /**
     * 开架
     * @param index 序号
     * @param position 位置
     * @param name 档案名
     * @param sn 序列号
     * @param id 档案id
     * @param tableId 表id
     */
    void open(int index, String position, String name, String sn, Integer id, Integer tableId);

    /**
     * 查询档案盒
     * @param parentId 列ID
     * @param ids 架体记录ID
     * @param leftIds 左测ID
     * @param rightIds 右测ID
     * @param tableNames 模板表名
     * @return
     */
    List<ArchiveBoxsVo> listArchiveBoxs(Integer parentId,List<Integer> ids,List<String> leftIds,List<String> rightIds, List<String> tableNames);

    /**
     * 查询档案
     * @param tableNames 表名
     * @param position   位置id
     * @param f5Type     查询类型
     * @return
     */
    List<TemplateDto> listByTableNamesAndPosition(List<String> tableNames, Integer position, int f5Type,int limit);

    /**
     * 根据
     * @param tables 表名
     * @param name 档案名称
     * @param sn 档案条码
     * @return
     */
    List<Map<String, Object>> listByTableNamesAndSnAndName(List<String> tables, String name, String sn);

    /**
     * 开架
     * @param index
     * @param frame
     * @param name
     * @param sn
     */
    void open(int index, ArchFrame frame, String name, String sn);

    /**
     * 统计档案数据
     * @param tableNames
     * @param position
     * @param status 在库状态 0待上架 1在库 2外借中 3外借超时 4遗失
     * @return
     */
    Long countByTableNamesAndPositionAndStatus(List<String> tableNames, Integer position, int status);

    /***
     * 查询所有档案条码
     * @return
     */
    List<String> listAllSns();

    /**
     * 通过架体ID获取模板表名
     * @param frameId 架体ID
     * @return
     */
    List<String> listTableNameByFrameId(Integer frameId);

    Long countByTableNamesAndPositionsAndStatus(List<String> tabels, List<Integer> positions, Integer status);

    /**
     * 更新全部档案上下架状态
     * @param tableName 表名
     * @param status    上下级 0-上架 1-下架
     */
    Boolean updateAllStatus(String tableName, Integer status);

    Map<String, Object> getBySn(String tableName, String sn);

    /**
     * 修改状态
     * @param tableName
     * @param status
     * @param sn
     */
    void updateStatusBySn(String tableName,Integer status, String sn);

    void removeTemplateAndSn(String tableName, String sn);

    /**
     * 修改逻辑删除
     * @param tableName  表名
     * @param sn         档案条码
     * @param deleteFlag 逻辑删除 0否 1是
     */
    void updateDeletedFlag(String tableName, String sn,Integer deleteFlag);

    /**
     * 更新数据
     * @param tableName 表ID
     * @param dataInfo  数据内容
     */
    void editDataById(String tableName, Map<String, Object> dataInfo);
}
