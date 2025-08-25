package com.nineshadow.arch.thirtypart.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/7/7
 */
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Data
public class IpPortEntity {

    private String name;

    private String ip;

    private String port;

}
