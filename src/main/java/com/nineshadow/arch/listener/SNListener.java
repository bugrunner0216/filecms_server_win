package com.nineshadow.arch.listener;

import com.nineshadow.arch.constant.CommonConstant;
import com.nineshadow.arch.service.IArchTemplateService;
import com.nineshadow.arch.utils.RedisUtils;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.DependsOn;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Component;
import org.springframework.util.CollectionUtils;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import java.util.Collection;
import java.util.List;
import java.util.Objects;

/**
 * 档案条码
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/15
 */
@Slf4j
@Component
@DependsOn("redisTemplate")
public class SNListener implements ServletContextListener {

	@Autowired
	private RedisTemplate<String, Object> redisTemplate;
	@Autowired
	private IArchTemplateService templateService;
	@Override
	public void contextInitialized(ServletContextEvent sce) {
		log.info("Arch:SNS初始化...");
//		if (redisTemplate.hasKey("Arch:SNS")) {
//			CommonConstant.SNS.addAll(Objects.requireNonNull(redisTemplate.opsForSet().members("Arch:SNS")));
//		} else {
			//查询所有表
			List<String> snsList = templateService.listAllSns();
			CommonConstant.SNS.addAll(snsList);
			if (!CollectionUtils.isEmpty(snsList)) {
				redisTemplate.opsForSet().add(CommonConstant.ARCH_SNS, snsList.toArray());
			}
//		}
	}
}
