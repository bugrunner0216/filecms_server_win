package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchComponent;
import com.nineshadow.arch.vo.MenuPageVo;

import java.util.List;

/**
 * *@Class:  IArchComponentService
 * *@author: xkn
 * *@create: 2022-07-25 20:57
 * *                    _ooOoo_
 * *                   o8888888o
 * *                  88" . "88
 * *                   (| -_- |)
 * *                    O\ = /O
 * *               ____/`---'\____
 * *              .   ' \\| |// `.
 * *               / \\||| : |||// \
 * *             / _||||| -:- |||||- \
 * *               | | \\\ - /// | |
 * *             | \_| ''\---/'' | |
 * *              \ .-\__ `-` ___/-. /
 * *           ___`. .' /--.--\ `. . __
 * *        ."" '< `.___\_<|>_/___.' >'"".
 * *       | | : `- \`.;`\ _ /`;.`/ - ` : | |
 * *         \ \ `-. \_ __\ /__ _/ .-` / /
 * * ======`-.____`-.___\_____/___.-`____.-'======
 * *                    `=---='
 * *
 * * .............................................
 * *          佛祖保佑             永无BUG
 **/
public interface IArchComponentService extends IService<ArchComponent> {
    List<ArchComponent> getRoleFrameList();

    /**
     * 获取组件
     *
     * @param parentId 上级id
     * @param menuType 菜单类型
     * @return
     */
    List<ArchComponent> getComponentsByParentIdAndMenuType(Integer parentId, Integer menuType);

    /**
     * 保存或更新组件
     *
     * @param params
     * @return
     */
    boolean saveOrUpdateComponents(List<MenuPageVo> params,Integer parentId,Integer type);

    /**
     * 根据用户id获取权限
     *
     * @param loginIdAsInt
     * @return
     */
    List<String> getUserComponents(int loginIdAsInt);

    /**
     * 添加上级id
     * @param componentIds
     * @return
     */
    List<Integer> addSuperId(List<Integer> componentIds);

    /**
     * 根据上级id查询下级
     * @param parentId
     * @return
     */
    List<Integer> listIdsByParentId(Integer parentId);
}
