package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchComponent;
import com.nineshadow.arch.enums.ComponentEnum;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchComponentMapper;
import com.nineshadow.arch.service.IArchComponentService;
import com.nineshadow.arch.service.IArchUserService;
import com.nineshadow.arch.vo.Button;
import com.nineshadow.arch.vo.MenuPageVo;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Objects;

/**
 * *@Class:  ArchComponentServiceImpl
 * *@author: xkn
 * *@create: 2022-07-25 20:57
 * *                                                 __----~~~~~~~~~~~------___
 * *                                   .  .   ~~//====......          __--~ ~~
 * *                   -.            \_|//     |||\\  ~~~~~~::::... /~
 * *                ___-==_       _-~o~  \/    |||  \\            _/~~-
 * *        __---~~~.==~||\=_    -_--~/_-~|-   |\\   \\        _/~
 * *    _-~~     .=~    |  \\-_    '-~7  /-   /  ||    \      /
 * *  .~       .~       |   \\ -_    /  /-   /   ||      \   /
 * * /  ____  /         |     \\ ~-_/  /|- _/   .||       \ /
 * * |~~    ~~|--~~~~--_ \     ~==-/   | \~--===~~        .\
 * *          '         ~-|      /|    |-~\~~       __--~~
 * *                      |-~~-_/ |    |   ~\_   _-~            /\
 * *                           /  \     \__   \/~                \__
 * *                       _--~ _/ | .-~~____--~-/                  ~~==.
 * *                      ((->/~   '.|||' -_|    ~~-/ ,              . _||
 * *                                 -_     ~\      ~~---l__i__i__i--~~_/
 * *                                 _-~-__   ~)  \--______________--~~
 * *                               //.-~~~-~_--~- |-------~~~~~~~~
 * *                                      //.-~~~--\
 * *                               神兽保佑
 * *                              代码无BUG!
 **/
@Slf4j
@Service
public class ArchComponentServiceImpl extends ServiceImpl<ArchComponentMapper, ArchComponent> implements IArchComponentService {

    @Autowired
    private IArchUserService userService;

    @Override
    public List<ArchComponent> getRoleFrameList() {
        List<ArchComponent> list = list(new LambdaQueryWrapper<ArchComponent>().select(ArchComponent::getId,ArchComponent::getComponentName,ArchComponent::getComponent,ArchComponent::getMenuType).eq(ArchComponent::getMenuType, ComponentEnum.FIRST_LEVEL_MENU.getKey()));
        list.stream().parallel().forEach(this::querySubordinateComponents);
        return list;
    }

    @Override
    public List<ArchComponent> getComponentsByParentIdAndMenuType(Integer parentId, Integer menuType) {
        LambdaQueryWrapper<ArchComponent> query = new LambdaQueryWrapper<ArchComponent>().eq(ArchComponent::getMenuType, menuType);
        if (Objects.nonNull(parentId)) {
            query.eq(ArchComponent::getParentId, parentId);
        }
        List<ArchComponent> list = list(query);
        list.stream().parallel().forEach(this::querySubordinateComponents);
        return list;
    }

    @Override
    public boolean saveOrUpdateComponents(List<MenuPageVo> params,Integer parentId,Integer type) {
        if (Objects.isNull(params)){
            return true;
        }
        params.stream().forEach(i->{
            ArchComponent component = saveComponent(i,parentId,type);
            if (Objects.nonNull(component)){
                //TODO 保存下级
                saveOrUpdateComponents(i.getChildren(),component.getId(),type+1);
                //TODO 保存按钮
                saveOrUpdateButton(i.getMenu(),component.getId());
                //TODO 保存接口
            }
        });
        return true;
    }

    /**
     * 保存按钮
     * @param list
     * @param parentId
     */
    public void saveOrUpdateButton(List<Button> list,Integer parentId){
        if (Objects.isNull(list)){
            return;
        }
        list.stream().parallel().forEach(i->{
            ArchComponent component = baseMapper.getByComponent(i.getName());
            if (Objects.isNull(component)){
                component = new ArchComponent();
                component.setComponent(i.getName());
            }
            component.setParentId(parentId);
            component.setMenuType(ComponentEnum.BUTTON_PERMISSIONS.getKey().byteValue());
            component.setComponentName(i.getTitle());
            saveOrUpdate(component);
            //TODO 保存接口
            if (Objects.nonNull(i.getPath())) {
                HallServer.componentUrlService.saveOrUpdatePathVo(i.getPath(), component);
            }
        });
    }

    /**
     * 保存页面
     * @param vo
     * @param parentId
     * @param type
     * @return
     */
    public ArchComponent saveComponent(MenuPageVo vo,Integer parentId,Integer type) {
        if (Objects.isNull(vo.getMeta()) || StringUtils.isBlank(vo.getMeta().getTitle())){
            return null;
        }
        ArchComponent component = baseMapper.getByComponent(vo.getName());
        if (Objects.isNull(component)){
            component = new ArchComponent();
            component.setComponent(vo.getName());
        }
        component.setComponentName(vo.getMeta().getTitle());
        component.setUrl(vo.getPath());
        component.setParentId(parentId);
        component.setMenuType(type.byteValue());
        saveOrUpdate(component);
        return component;
    }

    @Override
    public List<String> getUserComponents(int loginId) {
        //如果用户是管理员,拥有所有权限
        if (userService.isAdmin(loginId)) {
//            return getComponentsByParentIdAndMenuType(null, ComponentEnum.FIRST_LEVEL_MENU.getKey());
              return listUrl();
        } else {
            //查询用户自己权限
            //获取用户所有菜单id
//            List<Integer> ids = baseMapper.getUserComponentIds(loginId);
//            return getComponentsByParentIdAndMenuTypeAndIds(null, ComponentEnum.FIRST_LEVEL_MENU.getKey(), ids);
            return listUrlByUserId(loginId);
        }
    }

    @Override
    public List<Integer> addSuperId(List<Integer> componentIds) {
        List<ArchComponent> list = list(new LambdaQueryWrapper<ArchComponent>().gt(ArchComponent::getMenuType,ComponentEnum.FIRST_LEVEL_MENU.getKey()).in(ArchComponent::getId,componentIds));
        list.stream().forEach(i->{
            //添加上级id
            componentIds.add(i.getParentId());
            if (i.getMenuType().equals(ComponentEnum.BUTTON_PERMISSIONS.getKey())){
                componentIds.add(baseMapper.getParentIdById(i.getParentId()));
            }
        });
        return componentIds;
    }

    @Override
    public List<Integer> listIdsByParentId(Integer parentId) {
        return baseMapper.listIdsByParentId(parentId);
    }

    public List<String> listUrlByUserId(int loginId) {
        return baseMapper.listUrlByUserId(loginId);
    }

    public List<String> listUrl() {
        return baseMapper.listUrl();
    }

    /**
     * 获取用户的菜单
     *
     * @param parentId 上级id
     * @param menuType 菜单类型
     * @param ids      菜单id
     * @return
     */
    public List<ArchComponent> getComponentsByParentIdAndMenuTypeAndIds(Integer parentId, Integer menuType, List<Integer> ids) {
        if (menuType < ComponentEnum.BUTTON_PERMISSIONS.getKey()) {
            LambdaQueryWrapper<ArchComponent> query = new LambdaQueryWrapper<ArchComponent>().in(ArchComponent::getId, ids).eq(ArchComponent::getMenuType, menuType);
            if (Objects.nonNull(parentId)) {
                query.eq(ArchComponent::getParentId, parentId);
            }
            List<ArchComponent> list = list(query);
            list.stream().parallel().forEach(i ->
                    i.setChildren(getComponentsByParentIdAndMenuTypeAndIds(i.getId(), menuType + 1, ids))
            );
            return list;
        }
        return null;
    }

    public void querySubordinateComponents(ArchComponent archComponent) {
        if (archComponent.getMenuType() < ComponentEnum.BUTTON_PERMISSIONS.getKey()) {
            List<ArchComponent> list = list(new LambdaQueryWrapper<ArchComponent>().select(ArchComponent::getId,ArchComponent::getComponentName,ArchComponent::getComponent,ArchComponent::getMenuType).eq(ArchComponent::getParentId, archComponent.getId()));
            list.stream().parallel().forEach(this::querySubordinateComponents);
            archComponent.setChildren(list);
        }
    }
}
