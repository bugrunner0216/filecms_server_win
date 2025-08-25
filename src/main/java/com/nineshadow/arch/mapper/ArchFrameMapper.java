package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.vo.*;
import com.nineshadow.arch.vo.frame.NameNumberVo;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface ArchFrameMapper extends BaseMapper<ArchFrame> {
    ArchFrame getByName(@Param("name") String name, @Param("type") Integer type);

    List<ArchFrame> groupNameByParentId(@Param("parentId") Integer parentId);

    List<ArchFrame> groupTierByParentId(@Param("parentId") Integer parentId);

    Long sumCapacity();

    /**
     * 获取用户拥有权限的档案库
     *
     * @param userId
     * @param type
     * @return
     */
    List<Integer> getIdsByUserId(@Param("loginId") Integer userId, @Param("type") Integer type);

    List<Integer> getIdsByUserIdAndParentId(@Param("userId") Integer userId,@Param("parentId") Integer parentId);

    List<Integer> getrootIdsByUserId(@Param("userId") Integer userId,@Param("type") Integer type);

    void updateOpenFlagByParent(@Param("parentId") Integer parentId,@Param("openFlag") int openFlag);

    /**
     * 统计架体类型数量
     * @param type 架体类型 0库 1组 2区 3列 4节层
     * @return
     */
    Integer countByType(@Param("type") Integer type);

    /**
     * 统计总容量
     * @return
     */
    @Select("SELECT sum(num) FROM arch_frame")
    Integer sumByNum();

    List<WarehouseVo> getRoomData(@Param("libraryId") String libraryId);

    List<FrameControlVo> getAreasVoByIdAndType(@Param("parentId") Integer parentId, @Param("type")Integer type);

    List<ColumnsVo> getIdsByParentId(@Param("parentId") Integer parentId);

    /**
     * 查询层节id
     * @param roomId 根节点id
     * @param type   架体类型 0库 1组 2区 3列 4节层
     * @param value  节点全名称
     * @return
     */
    List<Integer> getIdsByRoomIdAndTypeAndValue(@Param("roomId") Integer roomId, @Param("type") Integer type, @Param("value") String value);

    /**
     * 统计所有层数
     * @param roomId    根节点id
     * @param type      架体类型 0库 1组 2区 3列 4节层
     * @param value     节点全名称
     * @return
     */
    List<Integer> countLayerByRoomIdAndTypeAndValue(@Param("roomId") Integer roomId,@Param("type") Integer type,@Param("value")  String value);

    /**
     * 根据根节点id和全节点名称查询层节数量
     * @param rootId
     * @param value
     * @return
     */
    LayerNode getLayerNodeByRootIdAndValue(@Param("rootId") Integer rootId,@Param("value") String value,@Param("position") Integer position);

    /**
     * 获取上级id
     * @param id
     * @return
     */
    Integer getParentIdById(@Param("id") Integer id);

    /**
     * 获取下级id
     * @param parentId
     * @return
     */
    List<Integer> listIdsByParentId(@Param("parentId") Integer parentId);

    /**
     * 根据id和类型获取数据
     * @param id 架体id
     * @param type 架体类型 0库 1组 2区 3列 4节层
     * @return
     */
    ArchFrame getByIdAndType(@Param("id") Integer id,@Param("type") Integer type);

    List<ArchFrame> getByParentId(@Param("parentId") Integer parentId);
    @Select("SELECT id,name,face_type,inside_column_number as columnNumber  FROM arch_frame WHERE parent_id = #{parentId} AND fixed_column = 0 order by inside_column_number,name")
    List<ColumnConfigVo> listNotFixedColumnByParentId(@Param("parentId") Integer parentId);
    /**
     * 统计层数量根据上级id和方向
     * @param parentId 上级id
     * @param position 架体位置 0-左侧 1-右侧 2-中间
     * @return
     */
    Integer countLayerByParentId(@Param("parentId") Integer parentId,@Param("position") Integer position);
    /**
     * 统计节数量根据上级id和方向
     * @param parentId 上级id
     * @param position 架体位置 0-左侧 1-右侧 2-中间
     * @return
     */
    Integer countSectionByParentId(@Param("parentId") Integer parentId,@Param("position") Integer position);

    /**
     * 根据上级id和方向--获取层
     * @param parentId
     * @param position
     * @return
     */
    List<NameNumberVo> getTiersByParentId(@Param("parentId") Integer parentId,@Param("position") Integer position,@Param("num") Integer num);
    /**
     * 根据上级id和方向--获取节
     * @param parentId
     * @param position
     * @return
     */
    List<NameNumberVo> getNamesByParentId(@Param("parentId") Integer parentId, @Param("position") Integer position, @Param("num") Integer num);

    /**
     * 获取最新记录
     * @param parentId
     * @param name
     * @param tier
     * @param position
     * @return
     */
    ArchFrame getTheLatestData(@Param("parentId") Integer parentId,@Param("name") String name,@Param("tier") String tier,@Param("position") Integer position,@Param("orderName") Boolean orderName);

    /**
     * 获取方向相反的节名称
     * @param parentId
     * @param position
     * @param limit
     * @return
     */
    List<String> getNamesByParentIdAndNePosition(@Param("parentId") Integer parentId,@Param("position") int position,@Param("limit") int limit);

    ArchFrame getByInsideColumnNumber(@Param("insideColumnNumber") Integer insideColumnNumber,@Param("type") Integer type);

    Integer getInsideColumnNumberByType(@Param("type") Integer type);
    /**
     * 根据上级id和方向--统计节名称和层数量
     * @param parentId
     * @param position
     * @return
     */
    List<LayerNode> getLayerNodesByParentId(@Param("parentId") Integer parentId,@Param("position") Integer position);

    /**
     * 查看当前档案在第几层
     * @param parentId 列iD
     * @return
     */
    Integer whichLayer(@Param("parentId") Integer parentId, @Param("position") Integer position, @Param("name") String name, @Param("id") Integer id);

    /**
     * 根据方向获取下架数据
     * @param parentId 上级ID
     * @param position 方向
     * @return
     */
    List<String> getLayersByParentIdAndPosition(@Param("parentId") Integer parentId, @Param("position") Integer position);

    List<Integer> listIdByParentIdAndPosition(@Param("parentId") Integer parentId, @Param("position") Integer position);

    void test(@Param("frame") ArchFrame frame);

    List<ArchFrame> firstTheSectionAndThenTheLayer(@Param("parentId") Integer parentId, @Param("name") String name, @Param("position") Integer position);

    ArchFrame getFixedColumn(@Param("value") String value);

    ArchFrame getByNameNumberAndType(@Param("nameNumber") Integer nameNumber, @Param("type") Integer type);

    /**
     * 获取层序号
     * @param tier     层名称
     * @param parentId 上级ID
     * @return
     */
    Integer getTierNumberByTierAndParentId(@Param("tier") String tier, @Param("parentId") Integer parentId);

    Integer getNameNumberByNameAndParentId(@Param("name") String name, @Param("parentId") Integer parentId);
}
