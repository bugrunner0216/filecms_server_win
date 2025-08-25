package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.utils.CommonUtils;
import com.nineshadow.arch.vo.LendNotReturnMsg;
import lombok.Data;

import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.util.*;

@TableName("arch_lend_record")
@Data
public class ArchLendRecord implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    @NotNull
    @TableField(exist = false)
    private List<String> datas;

    /**
     * 借阅人id
     */
    @NotNull
    private Integer browserId;

    /**
     * 档案模板id
     */
    @NotNull
    private Integer tableId;

    /**
     * 数据id
     */
    private String dataIds;

    /**
     * 档案名称
     */
    private String name;

    /**
     * 档案条码
     */
    private String sn;
    /**
     * 借阅日期
     */
    private Date browsingTime;

    /**
     * 借阅原由
     */
    private String browsingReason;

    /**
     * 归还日期
     */
    private Date returnTime;

    /**
     * 归还人
     */
    private String returnPerson;

    /**
     * 外借期限
     */
    private Integer browsingExpire;
    /**
     * 外借状态 0外借中 1已归还 2超时 3遗失
     */
    private Integer status;

    private Date createTime;

    private Date updateTime;

    private static final long serialVersionUID = 1L;
    /**
     * 外借记录 -> 外借报表数据
     *
     * @return
     */
    public Map<String, Object> toLendMsg() {
        ArchBrowser archBrowser = HallServer.archBrowserMapper.selectByPrimaryKey(this.getBrowserId());
        List<Map<String, Object>> maps = HallServer.templateMapper.listByIds(CommonUtils.getTableNameById(this.getTableId()), Collections.singletonList(Integer.parseInt(this.getDataIds())));
        Map<String, Object> map = maps.get(0);
        ArchFrameData archFrameData = HallServer.archFrameDataMapper.selectOne(new LambdaQueryWrapper<ArchFrameData>()
                .eq(ArchFrameData::getTableId, this.getTableId())
                .eq(ArchFrameData::getDataId, this.getDataIds())
                .last("limit 1")
        );
        ArchFrame archFrame = HallServer.archFrameMapper.selectById(archFrameData.getFrameId());
        if (Objects.nonNull(archFrame)) {
            map.put("POSITION", archFrame.getValue());
            map.put("ID", this.getId());
            map.put("NUMBER", archBrowser.getNum());
            map.put("USERNAME", archBrowser.getName());
            map.put("CARD_ID", archBrowser.getCardId());
            map.put("PHONE", archBrowser.getPhone());
            map.put("BROWSING_TIME", this.getBrowsingTime());
            map.put("RETURN_TIME", this.getReturnTime());
            map.put("RETURN_PERSON", this.getReturnPerson());
            map.put("BROWSING_REASON", this.getBrowsingReason());
            map.put("STATUS", this.getStatus());
            map.put("TABLE_ID", this.getTableId());
            map.put("DATA_ID", this.getDataIds());
        }
        return map;
    }
    /**
     * 外借记录 -> 外借未归还信息
     *
     * @return
     */
    public LendNotReturnMsg toLendNotReturnMsg() {
        LendNotReturnMsg res = new LendNotReturnMsg();
        res.setId(this.getId());
        res.setBrowserTime(this.getBrowsingTime());
        ArchFrameData archFrameData = HallServer.archFrameDataMapper.selectOne(new LambdaQueryWrapper<ArchFrameData>()
                .eq(ArchFrameData::getTableId, this.getTableId())
                .eq(ArchFrameData::getDataId, this.getDataIds())
                .last("limit 1")
        );
        if (Objects.nonNull(archFrameData)){
            res.setSn(this.getSn());
            res.setName(this.getName());
            res.setDataId(archFrameData.getDataId());
            res.setTableId(archFrameData.getTableId());
            String browserName = HallServer.archBrowserMapper.selectById(this.getBrowserId()).getName();
            res.setBrowserName(browserName);
            ArchFrame archFrame = HallServer.archFrameMapper.selectById(archFrameData.getFrameId());
            if (Objects.nonNull(archFrame)) {
                res.setPosition(archFrame.getValue());
                String lib = HallServer.archFrameMapper.selectById(archFrame.getRootId()).getValue();
                res.setLib(lib);
            }
        }
        return res;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getBrowserId() {
        return browserId;
    }

    public void setBrowserId(Integer browserId) {
        this.browserId = browserId;
    }

    public Integer getTableId() {
        return tableId;
    }

    public void setTableId(Integer tableId) {
        this.tableId = tableId;
    }

    public String getDataIds() {
        return dataIds;
    }

    public void setDataIds(String dataIds) {
        this.dataIds = dataIds;
    }

    public Date getBrowsingTime() {
        return browsingTime;
    }

    public void setBrowsingTime(Date browsingTime) {
        this.browsingTime = browsingTime;
    }

    public String getBrowsingReason() {
        return browsingReason;
    }

    public void setBrowsingReason(String browsingReason) {
        this.browsingReason = browsingReason;
    }

    public Date getReturnTime() {
        return returnTime;
    }

    public void setReturnTime(Date returnTime) {
        this.returnTime = returnTime;
    }

    public String getReturnPerson() {
        return returnPerson;
    }

    public void setReturnPerson(String returnPerson) {
        this.returnPerson = returnPerson;
    }

    public Integer getBrowsingExpire() {
        return browsingExpire;
    }

    public void setBrowsingExpire(Integer browsingExpire) {
        this.browsingExpire = browsingExpire;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(" [");
        sb.append("Hash = ").append(hashCode());
        sb.append(", id=").append(id);
        sb.append(", browserId=").append(browserId);
        sb.append(", tableId=").append(tableId);
        sb.append(", dataIds=").append(dataIds);
        sb.append(", browsingTime=").append(browsingTime);
        sb.append(", browsingReason=").append(browsingReason);
        sb.append(", returnTime=").append(returnTime);
        sb.append(", returnPerson=").append(returnPerson);
        sb.append(", browsingExpire=").append(browsingExpire);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}
