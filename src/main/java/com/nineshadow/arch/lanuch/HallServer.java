package com.nineshadow.arch.lanuch;

import com.nineshadow.arch.mapper.*;
import com.nineshadow.arch.service.*;
import com.nineshadow.arch.utils.SpringContextUtils;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.DependsOn;
import org.springframework.stereotype.Component;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/20
 */
@Slf4j
@DependsOn("springContextUtils")
@Component
public class HallServer implements ServletContextListener {
    public static IArchUserService archUserService;
    public static ArchTableHeadMapper archTableHeadMapper;
    public static ArchFrameDataMapper archFrameDataMapper;
    public static ArchBrowserMapper archBrowserMapper;
    public static TemplateMapper templateMapper;
    public static ArchFrameMapper archFrameMapper;
    public static IArchComponentUrlService componentUrlService;
    public static IArchRoleFunPermissionService roleFunPermissionService;
    public static IArchRoleService roleService;
    public static IArchComponentService componentService;
    public static ArchTableColumnsMapper archTableColumnsMapper;
    public static IArchLogService archLogService;

    public static IArchFrameService frameService;

    public static IArchFrameRoomSettingService frameRoomSettingService;
    /**
     * 区异常信息
     * area -> exceptionType
     * exceptionType 0--其它原因；1--通讯故障；2--机械锁定；3--架内有人；4---上电未做初始关闭；5--拉杆保护。
     */
    public static final Map<Integer, Integer> AREA_EXCEPTION_MAP = new ConcurrentHashMap<>();

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        log.info("HallServer init...");
        archTableHeadMapper = SpringContextUtils.getBean(ArchTableHeadMapper.class);
        archFrameDataMapper = SpringContextUtils.getBean(ArchFrameDataMapper.class);
        archBrowserMapper = SpringContextUtils.getBean(ArchBrowserMapper.class);
        templateMapper = SpringContextUtils.getBean(TemplateMapper.class);
        archFrameMapper = SpringContextUtils.getBean(ArchFrameMapper.class);
        componentUrlService = SpringContextUtils.getBean(IArchComponentUrlService.class);
        roleFunPermissionService = SpringContextUtils.getBean(IArchRoleFunPermissionService.class);
        roleService = SpringContextUtils.getBean(IArchRoleService.class);
        componentService = SpringContextUtils.getBean(IArchComponentService.class);
        archTableColumnsMapper = SpringContextUtils.getBean(ArchTableColumnsMapper.class);
        archUserService = SpringContextUtils.getBean(IArchUserService.class);
        archLogService = SpringContextUtils.getBean(IArchLogService.class);
        frameService = SpringContextUtils.getBean(IArchFrameService.class);
        frameRoomSettingService = SpringContextUtils.getBean(IArchFrameRoomSettingService.class);
    }
}
