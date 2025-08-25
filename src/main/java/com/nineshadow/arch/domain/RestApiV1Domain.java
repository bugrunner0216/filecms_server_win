package com.nineshadow.arch.domain;

import cn.hutool.extra.pinyin.PinyinUtil;
import com.alibaba.fastjson.JSONObject;
import com.nineshadow.arch.constant.CommonConstant;
import com.nineshadow.arch.entity.*;
import com.nineshadow.arch.enums.DualArchiveTypeEnum;
import com.nineshadow.arch.enums.FrameEnum;
import com.nineshadow.arch.enums.ResultStatusEnum;
import com.nineshadow.arch.enums.template.TableFieldEnum;
import com.nineshadow.arch.mapper.ArchRecycleMapper;
import com.nineshadow.arch.mapper.ArchTableHeadMapper;
import com.nineshadow.arch.param.v1.DualArchiveParam;
import com.nineshadow.arch.service.*;
import com.nineshadow.arch.utils.CommonUtils;
import lombok.Data;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.*;

/**
 * 提供第三方调用的RestApi接口
 */
@Service
public class RestApiV1Domain {
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private IArchTemplateService templateService;
    @Resource
    private ArchTableHeadMapper tableHeadMapper;
    @Resource
    private ArchRecycleMapper archRecycle;
    @Resource
    private IArchTableFieldService tableFieldService;
    @Autowired
    private IArchBrowserService browserService;
    @Autowired
    private IArchLendRecordService lendRecordService;
    @Autowired
    private RedisTemplate<String, Object> redisTemplate;
    @Autowired
    private IArchFrameDataService frameDataService;
    /**
     * 档案处理
     * @param param
     */
    @Transactional
    public Integer dualArchive(DualArchiveParam param) {
        ArchFrame library = frameService.getByName(param.getDepot(), FrameEnum.LIBRARY.getIntKey());
        ArchTableHead tableHead = tableHeadMapper.getByName(library.getId(),param.getTemplateName());
        if (Objects.isNull(tableHead)){
            return ResultStatusEnum.TEMPLATE_NAME_INVALID_ARGUMENT.getCode();
        }
        List<ArchTableField> fields = tableFieldService.getByTableId(tableHead.getId());
        String tableName = PinyinUtil.getPinyin(tableHead.getTableName(), "_").toUpperCase();
        //新增档案
        DualArchiveTypeEnum typeEnum = DualArchiveTypeEnum.getByCode(param.getType());
        Map<String,Object> dataInfo = null;
        if (!typeEnum.equals(DualArchiveTypeEnum.ADD)){
            dataInfo = templateService.getBySn(tableName,param.getSn());
            if (Objects.isNull(dataInfo) || Objects.isNull(dataInfo.get("ID"))){
                return ResultStatusEnum.FAIL.getCode();
            }
        }
        switch (typeEnum){
            case ADD:
                //查看档案编号有没有重复
                if (CommonConstant.SNS.contains(param.getSn())){
                    return ResultStatusEnum.SN_REPEAT.getCode();
                }
                HashMap<String,Object> data = new HashMap<>();
                data.put(TableFieldEnum.SN.getField(),param.getSn());
                if (StringUtils.isNotBlank(param.getDocname())) {
                    data.put(TableFieldEnum.NAME.getField(), param.getDocname());
                }
                if (StringUtils.isNotBlank(param.getBox())){
                    data.put(TableFieldEnum.BOX_CODE.getField(),param.getBox());
                }
                if (StringUtils.isNotBlank(param.getBoxname())) {
                    data.put(TableFieldEnum.BOX_TITLE.getField(), param.getBoxname());
                }
                //获取位置
                ArchFrame frame = frameService.getByValue(FrameEnum.NODAL_LAYER.getIntKey(),param.getLocation());
                if (Objects.isNull(frame)){
                    return ResultStatusEnum.LOCATION_INVALID_ARGUMENT.getCode();
                }
                data.put(TableFieldEnum.POSITION.getField(),frame.getId());
//                JSONObject info = null;//JSONObject.parseObject(param.getDocInfo());
                if (Objects.nonNull(param.getDocInfo())) {
                    for (ArchTableField field : fields) {
                        if (Objects.nonNull(param.getDocInfo().get(field.getFieldName()))) {
                            data.put(field.getFieldName(), param.getDocInfo().get(field.getFieldName()));
                        }
                    }
                }
                data.put(TableFieldEnum.STATUS.getField(), 1);
                data.put(TableFieldEnum.SAVE_FLAG.getField(), 1);
                templateService.addData(tableName,data);
                //添加记录
                dataInfo = templateService.getBySn(tableName,param.getSn());
                ArchFrameData frameData = new ArchFrameData();
                frameData.setFrameId(frame.getId());
                frameData.setBoxCode(param.getBox());
                frameData.setDataId(Integer.valueOf(String.valueOf(dataInfo.get("ID"))));
                frameData.setTableId(tableHead.getId());
                frameData.setUpdateTime(new Date());
                frameData.setCreateTime(new Date());
                frameDataService.save(frameData);
                //添加记录
                CommonConstant.SNS.add(param.getSn());
                redisTemplate.opsForSet().add(CommonConstant.ARCH_SNS,param.getSn());
                break;
            case CHECK_OUT:
//                JSONObject jsonObject = null; //JSONObject.parseObject(param.getDocInfo());
                //获取借阅人
                if (Objects.isNull(param.getDocInfo())){
                    return ResultStatusEnum.DOC_INFO.getCode();
                }
                //查看之前有没有这个借阅人
                ArchBrowser browser = browserService.getByNum(param.getDocInfo().get("num"));
                if (Objects.isNull(browser)){
                    browser = new ArchBrowser();
                    browser.setNum(param.getDocInfo().get("num"));
                    browser.setCardId(param.getDocInfo().get("cardId"));
                    browser.setName(param.getDocInfo().get("name"));
                    browser.setPhone(param.getDocInfo().get("phone"));
                    browser.setCreateTime(new Date());
                    browserService.save(browser);
                }
                ArchLendRecord record = new ArchLendRecord();
                record.setName(param.getDocname());
                record.setSn(param.getSn());
                record.setBrowserId(browser.getId());
                record.setTableId(tableHead.getId());
                record.setDataIds(String.valueOf(dataInfo.get("ID")));
                record.setBrowsingExpire(Integer.valueOf(param.getDocInfo().get("browsing_expire")));
                record.setBrowsingTime(new Date());
                record.setBrowsingReason(param.getDocInfo().get("browsing_reason"));
                record.setStatus(0);
                record.setCreateTime(new Date());
                lendRecordService.save(record);
                //档案状态设置为外借
//                templateService.updateStatusBySn(tableName,2,param.getSn());
                break;
            case RETURN:
                ArchLendRecord lendRecord = lendRecordService.getByTableIdAndDataIds(tableHead.getId(),String.valueOf(dataInfo.get("ID")));
                lendRecord.setStatus(1);
                lendRecord.setReturnTime(new Date());
                lendRecord.setReturnPerson(param.getDocInfo().get("returnPerson"));
                lendRecordService.updateById(lendRecord);
                //档案状态设置为上架
//                templateService.updateStatusBySn(tableName,1,param.getSn());
                break;
            case DESTROY:
                //保存
                ArchRecycle recycle = new ArchRecycle();
                recycle.setTableId(tableHead.getId());
                recycle.setDataId(Integer.valueOf(String.valueOf(dataInfo.get("ID"))));
                recycle.setSn(param.getSn());
                recycle.setName(param.getDocname());
                recycle.setFrameName(library.getName());
                recycle.setCreateTime(new Date());
                recycle.setUpdateTime(new Date());
                archRecycle.insert(recycle);
                templateService.updateDeletedFlag(tableName, param.getSn(),1);
                break;
            case UPDATE:
                ArchFrame location = frameService.getByValue(FrameEnum.NODAL_LAYER.getIntKey(),param.getLocation());
                if (Objects.isNull(location)){
                    return ResultStatusEnum.LOCATION_INVALID_ARGUMENT.getCode();
                }
                dataInfo.put(TableFieldEnum.POSITION.getField(),location.getId());
                ArchFrameData date= frameDataService.getTableIdAndDataId(tableHead.getId(),Integer.valueOf(String.valueOf(dataInfo.get("ID"))));
                if (Objects.nonNull(date)) {
                    date.setFrameId(location.getId());
                    frameDataService.updateById(date);
                }
                if (StringUtils.isNotBlank(param.getDocname())) {
                    dataInfo.put(TableFieldEnum.NAME.getField(), param.getDocname());
                }
                if (StringUtils.isNotBlank(param.getBox())){
                    dataInfo.put(TableFieldEnum.BOX_CODE.getField(),param.getBox());
                }
                if (StringUtils.isNotBlank(param.getBoxname())) {
                    dataInfo.put(TableFieldEnum.BOX_TITLE.getField(), param.getBoxname());
                }
//                JSONObject docInfo = null;//JSONObject.parseObject(param.getDocInfo());
                if (Objects.nonNull(param.getDocInfo())) {
                    for (ArchTableField field : fields) {
                        if (Objects.nonNull(param.getDocInfo().get(field.getFieldName()))) {
                            dataInfo.put(field.getFieldName(), param.getDocInfo().get(field.getFieldName()));
                        }
                    }
                }
                templateService.editDataById(tableName,dataInfo);
                break;
            case DELLETE:
                //删除
                archRecycle.deleteBySn(param.getSn());
                templateService.removeTemplateAndSn(tableName,param.getSn());
                frameDataService.removeByTableIdAndDataId(tableHead.getId(),Integer.valueOf(String.valueOf(dataInfo.get("ID"))));
                CommonConstant.SNS.remove(param.getSn());
                redisTemplate.opsForSet().remove(CommonConstant.ARCH_SNS, param.getSn());
                break;
//                templateService.updateDeletedStatus(tableName, dataInfo.get("ID"), 1);
            default:
                break;
        }
        return ResultStatusEnum.WIN.getCode();
    }
}
