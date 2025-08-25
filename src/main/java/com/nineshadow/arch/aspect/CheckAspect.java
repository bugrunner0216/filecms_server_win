package com.nineshadow.arch.aspect;

import com.alibaba.fastjson.JSONObject;
import com.nineshadow.arch.annotation.FieldCheck;
import com.nineshadow.arch.annotation.FieldsCheck;
import com.nineshadow.arch.annotation.SqlInjectCheck;
import com.nineshadow.arch.entity.ArchTableField;
import com.nineshadow.arch.enums.SqlCheckEnum;
import com.nineshadow.arch.utils.CommonUtils;
import com.nineshadow.arch.utils.SqlInjectUtils;
import org.apache.commons.lang3.StringUtils;
import org.apache.commons.lang3.tuple.Triple;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.aspectj.lang.annotation.Pointcut;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.util.Assert;

import java.lang.reflect.Method;
import java.lang.reflect.Parameter;
import java.util.*;

/**
 * 校验切面
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/8/1
 */
@Order(Ordered.LOWEST_PRECEDENCE - 1)
@Aspect
@Component
public class CheckAspect {

    @Pointcut("@annotation(com.nineshadow.arch.annotation.SqlInjectCheck) "
            + "|| @annotation(com.nineshadow.arch.annotation.FieldsCheck)")
    public void pointcut() {
    }

    @SuppressWarnings({"unchecked", "rawtypes"})
    @Before("pointcut()")
    public void check(JoinPoint joinPoint) throws Exception {
        MethodSignature signature = (MethodSignature) joinPoint.getSignature();
        Method method = signature.getMethod();
        Object[] args = joinPoint.getArgs();
        Parameter[] parameters = method.getParameters();
        for (int i = 0; i < parameters.length; i++) {
            if (method.isAnnotationPresent(FieldsCheck.class)
                    && parameters[i].isAnnotationPresent(FieldsCheck.class)) {
                FieldsCheck fieldsCheck = parameters[i].getAnnotation(FieldsCheck.class);
                FieldCheck[] fieldChecks = fieldsCheck.value();
                List<Object> arg;
                if (args[i] instanceof Map) {
                    arg = Collections.singletonList(args[i]);
                } else {
                    arg = (List<Object>) args[i];
                }
                // 校验属性是否可以为空 自动填充属性值
                HashMap<String, Triple<Boolean, Class, String>> fieldCheckMap = new HashMap<>(fieldChecks.length);
                for (FieldCheck fieldCheck : fieldChecks) {
                    fieldCheckMap.put(fieldCheck.fieldName(), Triple.of(fieldCheck.check(), fieldCheck.fillClass(), fieldCheck.fillMethod()));
                }
                for (Object o : arg) {
                    if (o instanceof Map) {
                        Map map = (Map) o;
                        for (String s : fieldCheckMap.keySet()) {
                            Assert.isTrue(map.containsKey(s), "缺少必要属性:" + s);
                        }
                        Iterator iterator = map.entrySet().iterator();
                        while (iterator.hasNext()) {
                            Map.Entry entry = (Map.Entry) iterator.next();
                            Object key = entry.getKey();
                            Object value = entry.getValue();
                            if (fieldCheckMap.containsKey(key)) {
                                Triple<Boolean, Class, String> triple = fieldCheckMap.get(key);
                                if (triple.getLeft()) {
                                    Assert.isTrue(Objects.nonNull(value) && StringUtils.isNotBlank(value.toString()), key + "不能为空");
                                }
                                if (!Objects.equals(triple.getMiddle(), Void.class)
                                        && Objects.nonNull(value)
                                        && StringUtils.isBlank(value.toString())) {
                                    Method method1 = triple.getMiddle().getMethod(triple.getRight());
                                    value = method1.invoke(null);
                                    entry.setValue(value);
                                }
                            }
                            if (Objects.isNull(value) || StringUtils.isBlank(value.toString())) {
                                iterator.remove();
                            }
                        }
                    }
                }
            }
            if (method.isAnnotationPresent(SqlInjectCheck.class)
                    && parameters[i].isAnnotationPresent(SqlInjectCheck.class)) {
                SqlInjectCheck annotation = parameters[i].getAnnotation(SqlInjectCheck.class);
                SqlCheckEnum value = annotation.value();
                List<Object> arg;
                if (args[i] instanceof Map) {
                    arg = Collections.singletonList(args[i]);
                } else {
                    arg = (List<Object>) args[i];
                }
                for (Object o : arg) {
                    if (o instanceof ArchTableField) {
                        ArchTableField field = (ArchTableField) o;
                        if (field.getFieldName().toUpperCase().endsWith("TIME")
                                && !field.getFieldType().equals("datetime")) {
                            throw new RuntimeException("模板属性设置不规范: time结尾列名需要date数据类型");
                        }
                    }
                    Map map;
                    if (o instanceof Map) {
                        map = (Map) o;
                    } else {
                        map = CommonUtils.toMap(o);
                    }
                    switch (value) {
                        case KEY:
                            SqlInjectUtils.filterContent(JSONObject.toJSONString(map.keySet()));
                            break;
                        case VALUE:
                            SqlInjectUtils.filterContent(JSONObject.toJSONString(map.values()));
                            break;
                    }
                }
            }
        }
    }
}
