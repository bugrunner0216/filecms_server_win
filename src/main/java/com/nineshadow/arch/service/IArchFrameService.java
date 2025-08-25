package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchFrameRoomSetting;
import com.nineshadow.arch.entity.ArchFrameSetting;
import com.nineshadow.arch.enums.ColumnTypeEnum;
import com.nineshadow.arch.enums.PositionEnum;
import com.nineshadow.arch.vo.*;
import com.nineshadow.arch.vo.frame.NameNumberVo;

import java.util.List;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
public interface IArchFrameService extends IService<ArchFrame> {
    /**
     * 新增库 {@link IArchFrameService#addLibrary(String)}
     *
     * @param archFrame
     * @return
     */
    @Deprecated
    Integer addLib(ArchFrame archFrame);

    /**
     * 通过父节点获取其下所有子节点
     *
     * @param parentType 父节点类型
     * @param parentId   父节点id
     * @param userId     父节点id
     * @return
     */
    List<ArchFrame> listByParentId(int parentType, Integer parentId, Integer userId, Integer sortType,Boolean setting);

    /**
     * 通过父节点查子节点
     * @param parentId 父节点ID
     * @return
     */
    List<ArchFrame> listByParentId(Integer parentId);

    /**
     * 通过根节点获取指定类型下的所有节点
     *
     * @param frameType
     * @param rootId
     * @param userId
     * @return
     */
    List<ArchFrame> listByRootId(int frameType, Integer rootId, Integer userId);

    /**
     * 根据上级id和架体类型获取数据
     *
     * @param parentId 父节点id
     * @param type     架体类型
     * @return
     */
    List<ArchFrame> listByParentIdAndType(Integer parentId, Integer type);

    /**
     * 根据用户名称获取架体
     *
     * @param name 架体名称
     * @param type 架体类型
     * @return
     */
    ArchFrame getByName(String name, Integer type);

    /**
     * 添加库
     *
     * @param name 库名
     */
    ArchFrame addLibrary(String name);

    /**
     * 添加架体记录
     *
     * @param frame    上级id
     * @param type     架体类型
     * @param framType 层级顺序
     * @param archFrameSetting 自由配置
     * @param setting 库房配置
     * @param columnReorder 是否重写排序
     */
    void addFrame(ArchFrame frame, Integer type, Integer framType, String name, ArchFrameSetting archFrameSetting, Integer position, ArchFrameRoomSetting setting,Boolean columnReorder);

    /**
     * 添加架体记录
     *
     * @param frame    上级id
     * @param type     架体类型
     * @param framType 层级顺序
     * @param archFrameSetting 库房配置
     */
    void addFrameTransactional(ArchFrame frame, Integer type, Integer framType, String name,ArchFrameSetting archFrameSetting,Integer position);

    /**
     * 删除架体记录
     * @param frame 删除的架体
     * @param deleteOneself 是否删除
     */
    void removeByFrame(ArchFrame frame,Boolean deleteOneself);

    /**
     * 更新架体记录
     *
     * @param list
     * @return
     */
    void updateJsonArray(List<ArchFrame> list);

    /**
     * 根据用户id和档案库id获取有权限的组区列
     * @param userId
     * @param parentId
     * @return
     */
    List<Integer> getIdsByUserIdAndParentId(Integer userId,Integer parentId);
    /**
     * 设置权限-获取档案库列表
     *
     * @return
     */
    List<ArchFrame> getRoleFrameList();

    /**
     * 获取下级档案
     * @param parentId 上级id
     * @param superType 上级类型
     * @param endType 结束查询类型
     * @return
     */
    List<ArchFrame> getRoleFrame(Integer parentId,Integer superType,Integer endType);

    /**
     * 获取用户的档案库
     *
     * @param userId
     * @param type   档案库操作权限 RoleEnum
     * @return
     */
    List<Integer> getIdsByUserId(Integer userId, Integer type);

    /**
     * 获取用户有权限的下级
     * @param userId
     * @param fromeId 档案库id
     * @param type   档案库操作权限 RoleEnum
     * @return
     */
    List<Integer> listIdByUserIdAndFromeId(Integer userId,Integer fromeId,Integer type);

    /**
     * 获取下级架体
     * @param parentId
     * @param userId
     * @return
     */
    List<ArchFrame> getSubordinateByParentId(Integer parentId, Integer userId);

    void saveFrameSetting(ArchFrameSetting archFrameSetting);

    /**
     * 获取有权限的根节点id
     * @param userId
     * @param key
     * @return
     */
    List<Integer> getrootIdsByUserId(Integer userId, Integer key);

    /**
     * 统计时间
     * @param type 架体类型 0库 1组 2区 3列 4节层
     * @return
     */
    Integer countByType(Integer type);

    /**
     * 统计总容量
     * @return
     */
    Integer sumByNum();

    /**
     * 获取库房相关信息
     * @return
     */
    List<WarehouseVo> getRoomData(String libraryId);

    /**
     *区域数组，包含当前库下所有区域
     * @param parentId 父id
     * @param type 架体类型 0库 1组 2区 3列 4节层
     * @return
     */
    List<FrameControlVo> getAreasVoByIdAndType(Integer parentId,Integer type);

    /**
     * 查询下级id
     * @param parentId 上级id
     * @return
     */
    List<ColumnsVo> getIdsByParentId(Integer parentId);

    /**
     * 查询层节id
     * @param roomId 根节点id
     * @param type   架体类型 0库 1组 2区 3列 4节层
     * @param value  节点全名称
     * @return
     */
    List<Integer> getIdsByRoomIdAndTypeAndValue(Integer roomId, Integer type, String value);

    /**
     * 统计列的所有层数
     * @param roomId    根节点id
     * @param type      架体类型 0库 1组 2区 3列 4节层
     * @param value     节点全名称
     * @return
     */
    Integer countLayerByRoomIdAndTypeAndValue(Integer roomId, Integer type, String value);

    /**
     * 通过上级id和类型统计下面的层节数
     * @param id   架体id
     * @param type 架体类型
     * @param position 架体位置 0-左侧 1-右侧 2-中间
     * @return
     */
    LayerNode getLayerNodeByIdAndType(Integer id,Integer type,Integer position);
    /**
     * 通过架体id和架体全称统计下面的层节数
     * @param rootId   架体id
     * @param value    架体全称
     * @return
     */
    LayerNode getLayerNodeByRootIdAndValue(Integer rootId, String value);

    /**
     * 添加上级id
     * @param frameIds
     * @return
     */
    List<Integer> addSupperId(List<Integer> frameIds);

    /**
     * 获取上级id
     * @param id
     * @return
     */
    Integer getParentIdById(Integer id);

    /**
     * 统计下级个数
     * @param id
     * @return
     */
    long countByParentId(Integer id, PositionEnum positionEnum);

    /**
     * 获取下级id
     * @param parentId
     */
    List<Integer> listIdsByParentId(Integer parentId);

    /**
     * 通过id和类型获取数据
     * @param id 架体id
     * @param type 架体类型 0库 1组 2区 3列 4节层
     * @return
     */
    ArchFrame getByIdAndType(Integer id,Integer type);

    /**
     * 获取下级数据
     * @param parentId
     * @return
     */
    List<ArchFrame> getByParentId(Integer parentId);

    /**
     * 根据上级id获取非固定列
     * @param id
     * @return
     */
    List<ColumnConfigVo> listNotFixedColumnByParentId(Integer parentId);

    /**
     * 自由配置数据整理
     * @param list
     */
    void columnConfigVo(List<ColumnConfigVo> list, ColumnTypeEnum typeEnum);
    /**
     * 自由配置数据整理
     * @param vo
     */
    void columnConfigVo(ColumnConfigVo vo);

    /**
     * 统计层数量根据上级id和方向
     * @param parentId 上级id
     * @param position 架体位置 0-左侧 1-右侧 2-中间
     * @return
     */
    Integer countLayerByParentId(Integer parentId,Integer position);
    /**
     * 统计节数量根据上级id和方向
     * @param parentId 上级id
     * @param position 架体位置 0-左侧 1-右侧 2-中间
     * @return
     */
    Integer countSectionByParentId(Integer parentId,Integer position);

    /**
     * 修改自由配置信息
     * @param configVos
     */
    void updateFrameConfig(Integer groupId,List<ColumnConfigVo> configVos);

    /**
     * 移动架体
     * @param frame 目标架体
     * @param ids 需要移动的架体id
     * @param notInTheMiddle 是否是共享固定列
     */
    void mobileFrame(ArchFrame frame,List<ColumnConfigVo> ids,Boolean notInTheMiddle);

    /**
     * 修改下级value
     * @param superFrame 上级
     */
    void updateSubordinateValue(ArchFrame superFrame);

    /**
     * 添加组
     * @param frame
     */
    ArchFrame addGroup(ArchFrame frame,ArchFrameSetting archFrameSetting);

    /**
     * 添加层
     * @param columnId
     */
    void addLayer(Integer columnId);

    ArchFrame getByValue(Integer type, String value);

    /**
     * 获取最新的一个层
     * @param parentId 上级id
     * @param name 同级名称
     * @param tier 层名称
     * @param position 方向
     * @param orderName 是否根据名称排序
     * @return
     */
    Long getTheLatestData(Integer parentId, String name,String tier, Integer position,Boolean orderName);

    /**
     * 设置内部列号
     * @param groupId 分组id
     */
    void setInternalColumnNumber(Integer groupId);

    /**
     * 根据列号获取数据
     * @param insideColumnNumber 列号
     * @param type 类型
     * @return
     */
    ArchFrame getByInsideColumnNumber(Integer insideColumnNumber, Integer type);
    /**
     * 根据上级id和方向--获取节
     * @param parentId
     * @param position
     * @return
     */
    List<NameNumberVo> getNamesByParentId(Integer parentId, Integer position, Integer num);
    /**
     * 根据上级id和方向--统计节名称和层数量
     * @param parentId
     * @param position
     * @return
     */
    List<LayerNode> getLayerNodesByParentId(Integer parentId,Integer position);

    /**
     * 获取组ID
     * @param frameId 架体Id
     * @return
     */
    Integer getGroupIdByFrameId(Integer frameId);

    /**
     * 根据方向获取下架数据
     * @param parentId 上级ID
     * @param position 方向
     * @return
     */
    List<String> getLayersByParentIdAndPosition(Integer parentId, Integer position);

    /**
     * 查询具体位置
     * @param parentId 上级id
     * @param position 方向
     * @param nameNumber     节名
     * @param tierNumber     层名
     * @return
     */
    ArchFrame getByParentIdAndPositionAndNameAndTier(Integer parentId, Integer position, Integer nameNumber, Integer tierNumber);

    /**
     * 根据方向获取下级
     *
     * @param id
     * @param position
     * @return
     */
    List<Integer> listIdByParentIdAndPosition(Integer parentId, Integer position);

    /**
     * 根据内部列号获取列表
     *
     * @param rowId
     * @return
     */
    List<ArchFrame> listByInsideColumnNumber(Integer rowId);

    ArchFrame getByParentIdOrderByInsideColumnNumber(Integer parentId);

    /**
     * 查询列
     * @param parentId 上级id
     * @param superParentId 上级的上级id
     * @param rowId    列号
     * @return
     */
    ArchFrame queryFixedColumn(Integer parentId,Integer superParentId, int rowId);

    /**
     * 需要查的类型
     * @param parent 上级
     * @param type     查询类型
     * @return
     */
    List<Integer> listIdByParentAndType(ArchFrame parent, Byte type);

    /**
     * 获取固定列
     * @param value 位置
     * @return
     */
    ArchFrame getFixedColumn(String value);

    /**
     * 获取新增左边还是右边
     * @param framId   上级ID
     * @return
     */
    Integer getAddLeftAndRight(Integer framId);

    /**
     * 根据 编号和类型获取数据
     * @param nameNumber 名称编号
     * @param type       类型
     * @return
     */
    ArchFrame getByNameNumberAndType(Integer nameNumber, Integer type);
    /**
     * 根据规则对名称进行重新排序
     * @param frame         列内容
     * @param frameSetting  团体设置
     * @param roomSetting   库房设置
     */
    public void columnReorder(ArchFrame frame,ArchFrameSetting frameSetting,ArchFrameRoomSetting roomSetting);

    /**
     * 获取名称编号
     * @param name 名称
     * @param parentId 上级Id
     * @return
     */
    Integer getNameNumberByNameAndParentId(String name, Integer parentId);

    /**
     * 根据组ID获取固定列
     * @param parentId
     * @return
     */
    ArchFrame getFixedColumnByGroupId(Integer parentId);

    ArchFrame getByValueNumber(Integer type, String valueNumber);
}
