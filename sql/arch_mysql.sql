/*
 Navicat Premium Data Transfer

 Source Server         : 公司RDS
 Source Server Type    : MySQL
 Source Server Version : 80036 (8.0.36)
 Source Host           : rm-uf63otolm85fppz716o.mysql.rds.aliyuncs.com:3306
 Source Schema         : arch_mysql_new

 Target Server Type    : MySQL
 Target Server Version : 80036 (8.0.36)
 File Encoding         : 65001

 Date: 16/12/2024 16:48:26
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for arch_browser
-- ----------------------------
DROP TABLE IF EXISTS `arch_browser`;
CREATE TABLE `arch_browser`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NUM` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NAME` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CARD_ID` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PHONE` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784691464727600`(`ID` ASC) USING BTREE,
  UNIQUE INDEX `NUM`(`NUM` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '外借人员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_browser
-- ----------------------------
INSERT INTO `arch_browser` VALUES (45, '2', '2', '2', '2', '2024-12-13 17:13:52', '2024-12-13 17:13:52');
INSERT INTO `arch_browser` VALUES (46, '1', '肖康您', '430124199803121218', '18773143494', '2024-12-13 17:52:34', '2024-12-13 17:52:34');

-- ----------------------------
-- Table structure for arch_code_rule
-- ----------------------------
DROP TABLE IF EXISTS `arch_code_rule`;
CREATE TABLE `arch_code_rule`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `BOX_CODE_FIRST` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `BOX_CODE_LENGTH` int NULL DEFAULT NULL,
  `ARCH_CODE_FIRST` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ARCH_CODE_LENGTH` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784691409850900`(`ID` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '条码规则' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_code_rule
-- ----------------------------

-- ----------------------------
-- Table structure for arch_component
-- ----------------------------
DROP TABLE IF EXISTS `arch_component`;
CREATE TABLE `arch_component`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `PARENT_ID` int NULL DEFAULT NULL,
  `URL` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `COMPONENT` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `COMPONENT_NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `MENU_TYPE` tinyint NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `COMPONENT`(`COMPONENT` ASC) USING BTREE,
  UNIQUE INDEX `INDEX784691350920800`(`ID` ASC) USING BTREE,
  INDEX `PARENT_ID`(`PARENT_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 190 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '组件表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_component
-- ----------------------------
INSERT INTO `arch_component` VALUES (85, NULL, '/archivesManagement', 'ArchivesManagement', '档案管理', 0, '2022-08-08 14:54:02', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (86, 85, '/', 'ArchivesManagement_FileEnter', '档案录入', 1, '2022-08-08 14:54:02', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (87, 86, NULL, 'ArchivesManagement_FileEnter_Import', '导入', 2, '2022-08-08 15:13:32', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (88, 86, NULL, 'ArchivesManagement_FileEnter_Save', '保存', 2, '2022-08-08 15:13:32', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (89, 85, 'fileOperate', 'ArchivesManagement_FileOperate', '档案上下架', 1, '2022-08-08 15:15:16', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (90, 89, NULL, 'ArchivesManagement_FileOperate_Sync', '同步数据', 2, '2022-08-08 15:15:16', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (91, 85, 'fileDispose', 'ArchivesManagement_FileDispose', '档案处理', 1, '2022-08-08 15:17:04', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (92, 91, NULL, 'ArchivesManagement_FileDispose_Transfer', '转移', 2, '2022-08-08 15:17:04', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (93, 91, NULL, 'ArchivesManagement_FileDispose_EPC', 'EPC号', 2, '2022-08-08 15:17:04', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (94, 91, NULL, 'ArchivesManagement_FileDispose_Derive', '导出', 2, '2022-08-08 15:17:04', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (95, 91, NULL, 'ArchivesManagement_FileDispose_Edit', '修改', 2, '2022-08-08 15:17:04', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (96, 91, NULL, 'ArchivesManagement_FileDispose_Print', '打印', 2, '2022-08-08 15:17:04', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (97, 91, NULL, 'ArchivesManagement_FileDispose_OpenShelves', '开架', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (98, 91, NULL, 'ArchivesManagement_FileDispose_HighSpeed', '高拍仪', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (99, 91, NULL, 'ArchivesManagement_FileDispose_Destroy', '销毁', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (100, 91, NULL, 'ArchivesManagement_FileDispose_Borrow', '借阅', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (101, 91, NULL, 'ArchivesManagement_FileDispose_Batch', '批量任务', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (102, 91, NULL, 'ArchivesManagement_FileDispose_Add', '新增', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (103, 85, 'reportFunctio', 'ArchivesManagement_ReportFunctio', '报表功能', 1, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (104, 103, NULL, 'ArchivesManagement_ReportFunctio_Print', '打印', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (105, 85, 'checkReport', 'ArchivesManagement_CheckReport', '外借报表', 1, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (106, 105, NULL, 'ArchivesManagement_CheckReport_Print', '打印', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (107, 105, NULL, 'ArchivesManagement_CheckReport_Derive', '导出', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (108, 85, 'fileReturn', 'ArchivesManagement_FileReturn', '档案归还', 1, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (109, 108, NULL, 'ArchivesManagement_FileReturn_OpenShelves', '开架', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (110, 108, NULL, 'ArchivesManagement_FileReturn_Lose', '遗失', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (111, 108, NULL, 'ArchivesManagement_FileReturn_Return', '归还', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (112, 85, 'fileRecycle', 'ArchivesManagement_FileRecycle', '回收站', 1, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (113, 112, NULL, 'ArchivesManagement_FileRecycle_Recover', '恢复', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (114, 112, NULL, 'ArchivesManagement_FileRecycle_Delete', '彻底删除', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (115, 85, 'fileDistribution', 'ArchivesManagement_FileDistribution', '档案分布图', 1, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (116, 85, 'robotInventory', 'ArchivesManagement_RobotInventory', '机器人盘点', 1, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (117, 116, NULL, 'ArchivesManagement_RobotInventory_MR', 'MR盘点', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (118, NULL, '/systemSetting', 'SystemSetting', '系统设置', 0, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (119, 118, '/', 'SystemSetting_ArchiveMould', '档案模板设计', 1, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (120, 119, NULL, 'SystemSetting_ArchiveMould_DeleteMould', '删除模板', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (121, 119, NULL, 'SystemSetting_ArchiveMould_DeleteItems', '删除字段', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (122, 119, NULL, 'SystemSetting_ArchiveMould_SaveArchive', '保存', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (123, 119, NULL, 'SystemSetting_ArchiveMould_AddItems', '添加字段', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (124, 118, 'dictionary', 'SystemSetting_Dictionary', '字典', 1, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (125, 124, NULL, 'SystemSetting_Dictionary_Save', '保存', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (126, 124, NULL, 'SystemSetting_Dictionary_Detete', '清理', 2, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (127, 118, 'borrowOwner', 'SystemSetting_BorrowOwner', '外借人员信息', 1, '2022-08-08 15:17:05', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (128, 127, NULL, 'SystemSetting_BorrowOwner_Import', '导入', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (129, 127, NULL, 'SystemSetting_BorrowOwner_Search', '查询', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (130, 127, NULL, 'SystemSetting_BorrowOwner_Save', '保存', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (131, 118, 'reportDesign', 'SystemSetting_ReportDesign', '条码设计', 1, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (132, 131, NULL, 'SystemSetting_ReportDesign_SaveReport', '保存', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (133, 118, 'positionCode', 'SystemSetting_PositionCode', '位置条码', 1, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (134, 133, NULL, 'SystemSetting_PositionCode_Sign', '写标签', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (135, 133, NULL, 'SystemSetting_PositionCode_Check', '选择', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (136, 133, NULL, 'SystemSetting_PositionCode_Print', '打印', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (137, 118, 'frameConfigure', 'SystemSetting_FrameConfigure', '架体配置', 1, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (138, 137, NULL, 'SystemSetting_FrameConfigure_Add', '新增架体', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (139, 137, NULL, 'SystemSetting_FrameConfigure_Delete', '删除架体', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (140, 137, NULL, 'SystemSetting_FrameConfigure_Save', '保存', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (141, 137, NULL, 'SystemSetting_FrameConfigure_Describe', '同步描述', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (142, 137, NULL, 'SystemSetting_FrameConfigure_Edit', '编辑列名', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (143, 118, 'operationLog', 'SystemSetting_OperationLog', '操作日志', 1, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (144, 143, NULL, 'SystemSetting_OperationLog_Search', '查询', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (145, 118, 'systemParams', 'SystemSetting_SystemParams', '系统参数', 1, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (146, 145, NULL, 'SystemSetting_SystemParams_Add', '新增', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (147, 145, NULL, 'SystemSetting_SystemParams_Delete', '删除', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (148, 145, NULL, 'SystemSetting_SystemParams_Voice', '语音播报', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (149, 145, NULL, 'SystemSetting_SystemParams_Config', '单位配置', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (150, 145, NULL, 'SystemSetting_SystemParams_Save', '保存', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (151, 145, NULL, 'SystemSetting_SystemParams_Edit', '编辑', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (152, NULL, '/frameControl', 'FrameControl', '架体监控', 0, '2022-08-08 15:17:06', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (153, 152, 'frameView', 'FrameControl_FrameView', '控制', 1, '2022-08-08 15:17:06', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (154, 152, 'frameVideo', 'FrameControl_FrameVideo', '视频监控', 1, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (155, NULL, '/userRights', 'UserRights', '用户权限', 0, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (156, 155, '/', 'UserRights_User', '用户', 1, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (157, 156, NULL, 'UserRights_User_Add', '新增', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (158, 156, NULL, 'UserRights_User_Edit', '编辑', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (159, 156, NULL, 'UserRights_User_AssignRole', '分配角色', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (160, 156, NULL, 'UserRights_User_Delete', '删除', 2, '2022-08-08 15:17:06', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (161, 155, 'userGroup', 'UserRights_UserGroup', '用户组', 1, '2022-08-08 15:17:07', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (162, 161, NULL, 'UserRights_UserGroup_Add', '新增', 2, '2022-08-08 15:17:07', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (163, 161, NULL, 'UserRights_UserGroup_Delete', '删除', 2, '2022-08-08 15:17:07', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (164, 161, NULL, 'UserRights_UserGroup_Manage', '管理', 2, '2022-08-08 15:17:07', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (165, 161, NULL, 'UserRights_UserGroup_Edit', '编辑', 2, '2022-08-08 15:17:07', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (166, 155, 'role', 'UserRights_Role', '角色', 1, '2022-08-08 15:17:07', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (167, NULL, '/openInterface', 'OpenInterface', '开放接口', 0, '2022-08-08 15:17:07', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (168, 167, '/', 'OpenInterface_ArchivesHandle', '档案处理', 1, '2022-08-08 15:17:07', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (169, 168, NULL, 'OpenInterface_ArchivesHandle_Edit', '编辑', 2, '2022-08-08 15:17:07', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (170, 167, 'frameBody', 'OpenInterface_FrameBody', '架体控制', 1, '2022-08-08 15:17:07', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (171, 170, NULL, 'OpenInterface_FrameBody_Edit', '编辑', 2, '2022-08-08 15:17:07', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (172, 167, 'mobileTerminal', 'OpenInterface_MobileTerminal', '手机端接口', 1, '2022-08-08 15:17:07', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (173, 172, NULL, 'OpenInterface_MobileTerminal_Edit', '编辑', 2, '2022-08-08 15:17:07', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (174, 167, 'thirdParty', 'OpenInterface_ThirdParty', '第三方软件接口', 1, '2022-08-08 15:17:07', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (175, 174, NULL, 'OpenInterface_ThirdParty_Edit', '编辑', 2, '2022-08-08 15:17:07', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (176, 166, NULL, 'UserRights_Role_Edit', '编辑', 2, '2022-08-08 15:58:36', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (177, 166, NULL, 'UserRights_Role_AssignRole', '设置权限', 2, '2022-08-08 15:58:36', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (178, 166, NULL, 'UserRights_Role_Add', '新增', 2, '2022-08-08 15:58:36', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (179, 166, NULL, 'UserRights_Role_Delete', '删除', 2, '2022-08-08 15:58:36', '2024-12-13 19:00:43');
INSERT INTO `arch_component` VALUES (180, 152, '', 'FrameControl_LookOver', '查看', 1, '2022-08-26 21:25:03', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (181, 86, NULL, 'ArchivesManagement_FileEnter_Delete', '删除', 2, '2023-01-11 14:18:25', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (182, 103, NULL, 'ArchivesManagement_ReportFunctio_Derive', '导出', 2, '2023-01-11 14:25:21', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (183, 137, NULL, 'SystemSetting_FrameConfigure_Stock', '新建库房', 2, '2023-07-27 14:27:25', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (184, 137, NULL, 'SystemSetting_FrameConfigure_FreeSetting', '自由配置', 2, '2023-07-27 15:05:52', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (186, 137, NULL, 'SystemSetting_FrameConfigure_AddGroup', '添加团体', 2, '2023-07-27 15:05:52', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (187, 89, NULL, 'ArchivesManagement_FileOperate_Batch', '批量上架', 2, '2023-08-14 10:11:39', '2024-12-13 19:00:41');
INSERT INTO `arch_component` VALUES (188, 137, NULL, 'SystemSetting_FrameConfigure_DeleteTeam', '删除团体', 2, '2023-08-31 19:38:41', '2024-12-13 19:00:42');
INSERT INTO `arch_component` VALUES (189, 137, NULL, 'SystemSetting_FrameConfigure_StoreroomSettingModal', '库房设置', 2, '2024-01-15 17:05:49', '2024-12-13 19:00:42');

-- ----------------------------
-- Table structure for arch_component_url
-- ----------------------------
DROP TABLE IF EXISTS `arch_component_url`;
CREATE TABLE `arch_component_url`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `COMPONENT_ID` int NULL DEFAULT NULL,
  `URL` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `METHOD` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `MSG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784691278959100`(`ID` ASC) USING BTREE,
  INDEX `COMPONENT_ID`(`COMPONENT_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 164 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '组件接口' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_component_url
-- ----------------------------
INSERT INTO `arch_component_url` VALUES (72, 88, '/template/importData/', 'POST', '保存', '2022-08-08 15:15:16');
INSERT INTO `arch_component_url` VALUES (73, 87, '/system/frame/listFramesByFrameType', 'GET', '导入', '2022-08-08 15:15:16');
INSERT INTO `arch_component_url` VALUES (74, 87, '/template/saveToFrame', 'POST', '导入', '2022-08-08 15:15:16');
INSERT INTO `arch_component_url` VALUES (75, 92, '/system/frame/listFramesByFrameType', 'GET', '转移', '2022-08-08 15:17:04');
INSERT INTO `arch_component_url` VALUES (76, 95, '/template/data/', 'PUT', '修改', '2022-08-08 15:17:04');
INSERT INTO `arch_component_url` VALUES (77, 94, '/template/export/', 'POST', '导出', '2022-08-08 15:17:04');
INSERT INTO `arch_component_url` VALUES (78, 92, '/template/moveData', 'POST', '转移', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (79, 95, '/common/upload', 'POST', '修改', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (80, 99, '/template/destroyData', 'DELETE', '销毁', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (81, 100, '/template/lendToUser', 'POST', '借阅', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (82, 102, '/template/data/', 'POST', '新增', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (83, 100, '/template/lendMsg', 'POST', '借阅', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (84, 102, '/common/upload', 'POST', '新增', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (85, 100, '/system/browser/list', 'GET', '借阅', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (86, 100, '/system/browser/add', 'POST', '借阅', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (87, 107, '/template/exportLendMsg', 'POST', '导出', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (88, 110, '/template/loseData', 'POST', '遗失', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (89, 111, '/template/returnData', 'POST', '归还', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (90, 113, '/template/recoverRecycleData', 'POST', '恢复', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (91, 114, '/template/completeDeleteData', 'DELETE', '彻底删除', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (92, 121, '/template/field', 'DELETE', '删除字段', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (93, 120, '/template', 'DELETE', '删除模板', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (94, 122, '/template/field', 'POST', '保存', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (95, 122, '/template/field', 'PUT', '保存', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (96, 126, '/system/dict/deleteById', 'DELETE', '清理', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (97, 125, '/system/dict/createDictItem', 'POST', '保存', '2022-08-08 15:17:05');
INSERT INTO `arch_component_url` VALUES (98, 129, '/system/browser/list', 'GET', '查询', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (99, 130, '/system/browser/updateBatch', 'POST', '保存', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (100, 128, '/system/browser/importBrowser', 'POST', '导入', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (101, 134, '/webOfThings/writeLabel', 'POST', '写标签', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (102, 136, '/webOfThings/print', 'POST', '打印', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (103, 135, '/system/frame/listByids', 'POST', '选择', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (104, 135, '/system/frame/listByType', 'GET', '选择', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (105, 140, '/system/frame/update', 'POST', '保存', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (106, 138, '/system/frame/addFrame', 'POST', '新增', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (107, 139, '/system/frame/deleteSection', 'GET', '删除', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (108, 141, '/webOfThings/synchronizationDescription', 'POST', '同步描述', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (109, 139, '/system/frame/deleteFrame', 'DELETE', '删除', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (110, 142, '/system/frame/update', 'POST', '编辑', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (111, 144, '/system/log/list', 'GET', '查询', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (112, 148, '/webOfThings/voiceAnnouncements', 'POST', '语音播报', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (113, 147, '/system/setting/deleteSound', 'DELETE', '删除', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (114, 146, '/system/setting/updateSound', 'POST', '新增', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (115, 149, '/system/setting/unit', 'POST', '单位配置', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (116, 147, '/system/setting/deleteVideo', 'DELETE', '删除', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (117, 146, '/system/setting/updateVideo', 'POST', '新增', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (118, 150, '/system/setting/updateSound', 'POST', '保存', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (119, 147, '/system/setting/deleteTask', 'DELETE', '删除', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (120, 151, '/system/setting/updateSound', 'POST', '编辑', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (121, 146, '/system/setting/taskSave', 'POST', '新增', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (122, 150, '/system/setting/updateVideo', 'POST', '保存', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (123, 151, '/system/setting/updateVideo', 'POST', '编辑', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (124, 146, '/system/setting/addAlarm', 'POST', '新增', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (125, 150, '/system/setting/taskSave', 'POST', '保存', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (126, 151, '/system/setting/taskSave', 'POST', '编辑', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (127, 150, '/system/setting/addAlarm', 'POST', '保存', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (128, 151, '/system/setting/addAlarm', 'POST', '编辑', '2022-08-08 15:17:06');
INSERT INTO `arch_component_url` VALUES (129, 160, '/system/user/remove', 'DELTE', '删除', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (130, 157, '/system/user/add', 'POST', '新增', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (131, 159, '/system/user/assignRole', 'POST', '分配角色', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (132, 158, '/system/user/update', 'POST', '编辑', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (133, 159, '/system/user/saveGroup', 'POST', '分配角色', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (134, 162, '/system/userGroup/add', 'POST', '新增', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (135, 164, '/system/userGroup/saveGroupUser', 'POST', '管理', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (136, 163, '/system/userGroup/delete', 'DELETE', '删除', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (137, 165, '/system/userGroup/update', 'POST', '编辑', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (138, 164, '/system/userGroup/saveGroupRole', 'POST', '管理', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (139, 160, '/system/role/removeRole', 'DELTE', '删除', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (140, 158, '/system/role/updateRole', 'POST', '编辑', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (141, 157, '/system/role/addRole', 'POST', '新增', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (142, 159, '/system/role/getRoleById', 'GET', '设置权限', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (143, 159, '/system/role/saveRole', 'POST', '设置权限', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (144, 169, '/open/arch', 'PUT', '编辑', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (145, 171, '/open/frame', 'PUT', '编辑', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (146, 173, '/open/phone', 'PUT', '编辑', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (147, 175, '/webOfThings/edit', 'POST', '编辑', '2022-08-08 15:17:07');
INSERT INTO `arch_component_url` VALUES (148, 178, '/system/role/addRole', 'POST', '新增', '2022-08-08 15:58:36');
INSERT INTO `arch_component_url` VALUES (149, 177, '/system/role/getRoleById', 'GET', '设置权限', '2022-08-08 15:58:36');
INSERT INTO `arch_component_url` VALUES (150, 179, '/system/role/removeRole', 'DELTE', '删除', '2022-08-08 15:58:36');
INSERT INTO `arch_component_url` VALUES (151, 176, '/system/role/updateRole', 'POST', '编辑', '2022-08-08 15:58:36');
INSERT INTO `arch_component_url` VALUES (152, 177, '/system/role/saveRole', 'POST', '设置权限', '2022-08-08 15:58:37');
INSERT INTO `arch_component_url` VALUES (153, 181, 'template/destroyData/', 'DELETE', '删除', '2023-01-11 14:25:20');
INSERT INTO `arch_component_url` VALUES (154, 182, '/template/exportLendMsg', 'POST', '导出', '2023-01-11 14:29:55');
INSERT INTO `arch_component_url` VALUES (155, 183, 'system/frame/addLibrary', 'POST', '新建库房', '2023-07-27 14:27:25');
INSERT INTO `arch_component_url` VALUES (156, 184, '/system/frame/updateFrameConfig', 'POST', '自由配置', '2023-07-27 15:05:52');
INSERT INTO `arch_component_url` VALUES (158, 183, '/system/frame/addLibrary', 'POST', '新建库房', '2023-07-27 15:05:52');
INSERT INTO `arch_component_url` VALUES (159, 186, '/system/frame/addGroup', 'POST', '添加团体', '2023-07-27 15:05:52');
INSERT INTO `arch_component_url` VALUES (160, 138, '/system/frame/sectionAddLayer', 'GET', '新增', '2023-07-27 15:05:52');
INSERT INTO `arch_component_url` VALUES (161, 188, '/system/frame/deleteFrame', 'DELETE', '删除团体', '2023-08-31 19:38:41');
INSERT INTO `arch_component_url` VALUES (162, 181, '/template/destroyData/', 'DELETE', '删除', '2023-11-01 18:49:45');
INSERT INTO `arch_component_url` VALUES (163, 189, '/system/frame/saveFrameSetting', 'POST', '库房设置', '2024-01-15 17:05:49');

-- ----------------------------
-- Table structure for arch_control
-- ----------------------------
DROP TABLE IF EXISTS `arch_control`;
CREATE TABLE `arch_control`  (
  `ID` int NOT NULL,
  `ADD_FLAG` tinyint NULL DEFAULT NULL,
  `EDIT_FLAG` tinyint NULL DEFAULT NULL,
  `DELETE_FLAG` tinyint NULL DEFAULT NULL,
  `PUTON_FLAG` tinyint NULL DEFAULT NULL,
  `PUTOFF_FLAG` tinyint NULL DEFAULT NULL,
  `LEND_FLAG` tinyint NULL DEFAULT NULL,
  `RETURN_FLAG` tinyint NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784691191227600`(`ID` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '档案处理控制面板表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_control
-- ----------------------------

-- ----------------------------
-- Table structure for arch_dict
-- ----------------------------
DROP TABLE IF EXISTS `arch_dict`;
CREATE TABLE `arch_dict`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DICT_NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784691159442500`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_dict
-- ----------------------------
INSERT INTO `arch_dict` VALUES (1, '介质', NULL, '2022-07-15 11:30:10');
INSERT INTO `arch_dict` VALUES (3, '时间', NULL, NULL);
INSERT INTO `arch_dict` VALUES (13, '保密级别', '2022-08-10 14:40:57', '2022-08-10 14:40:57');
INSERT INTO `arch_dict` VALUES (14, '图书类型', '2022-08-10 17:13:03', '2022-08-10 17:13:03');
INSERT INTO `arch_dict` VALUES (30, '附件页数', '2022-08-23 18:00:46', '2022-08-23 18:00:46');
INSERT INTO `arch_dict` VALUES (33, '受众', '2022-08-29 17:35:10', '2022-08-29 17:35:10');
INSERT INTO `arch_dict` VALUES (35, '有效期', '2023-08-10 15:27:04', '2023-08-10 15:27:04');
INSERT INTO `arch_dict` VALUES (36, '状态', '2024-12-13 17:07:45', '2024-12-13 17:07:45');

-- ----------------------------
-- Table structure for arch_dict_item
-- ----------------------------
DROP TABLE IF EXISTS `arch_dict_item`;
CREATE TABLE `arch_dict_item`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DICT_ID` int NULL DEFAULT NULL,
  `VALUE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784691129457800`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 54 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典项表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_dict_item
-- ----------------------------
INSERT INTO `arch_dict_item` VALUES (3, 3, '三年', '2022-07-15 10:28:01', '2022-08-30 15:59:41');
INSERT INTO `arch_dict_item` VALUES (4, 1, '电子', '2022-07-15 11:30:32', '2023-07-13 09:07:30');
INSERT INTO `arch_dict_item` VALUES (5, 1, '纸质', '2022-07-15 11:30:41', '2023-07-13 09:07:30');
INSERT INTO `arch_dict_item` VALUES (6, 3, '一年', '2022-07-20 10:57:34', '2022-08-30 15:59:41');
INSERT INTO `arch_dict_item` VALUES (7, 3, '长期', '2022-07-20 10:59:37', '2022-08-30 15:59:41');
INSERT INTO `arch_dict_item` VALUES (8, 3, '存放时间', '2022-07-20 11:00:12', '2022-08-30 15:59:41');
INSERT INTO `arch_dict_item` VALUES (9, 3, '半年', '2022-07-20 11:01:26', '2022-08-30 15:59:41');
INSERT INTO `arch_dict_item` VALUES (10, 3, '修复时间', '2022-07-20 11:02:20', '2022-08-30 15:59:41');
INSERT INTO `arch_dict_item` VALUES (11, 6, '项1', '2022-07-20 11:49:21', '2022-07-20 11:49:21');
INSERT INTO `arch_dict_item` VALUES (12, 6, '项2', '2022-07-20 11:49:28', '2022-07-20 11:49:28');
INSERT INTO `arch_dict_item` VALUES (13, 6, '项3', '2022-07-20 11:49:34', '2022-07-20 11:49:34');
INSERT INTO `arch_dict_item` VALUES (14, 7, '456', '2022-07-22 15:57:18', '2022-07-22 15:57:18');
INSERT INTO `arch_dict_item` VALUES (15, 4, 'A1', '2022-07-22 17:11:29', '2022-07-22 17:11:29');
INSERT INTO `arch_dict_item` VALUES (16, 4, 'A2', '2022-07-22 17:11:36', '2022-07-22 17:11:36');
INSERT INTO `arch_dict_item` VALUES (17, 4, 'A3', '2022-07-22 17:11:41', '2022-07-22 17:11:41');
INSERT INTO `arch_dict_item` VALUES (18, 4, 'A4', '2022-07-22 17:11:50', '2022-07-22 17:11:50');
INSERT INTO `arch_dict_item` VALUES (19, 1, '密封', '2022-08-01 11:29:14', '2023-07-13 09:07:30');
INSERT INTO `arch_dict_item` VALUES (20, 1, '其他', '2022-08-04 18:02:00', '2023-07-13 09:07:31');
INSERT INTO `arch_dict_item` VALUES (21, 3, '三个月', '2022-08-10 11:06:34', '2022-08-30 15:59:41');
INSERT INTO `arch_dict_item` VALUES (22, 13, '普通文档', '2022-08-10 14:46:08', '2023-07-13 09:08:06');
INSERT INTO `arch_dict_item` VALUES (23, 14, '童话', '2022-08-10 17:13:28', '2022-08-10 17:13:28');
INSERT INTO `arch_dict_item` VALUES (24, 14, '科幻', '2022-08-10 17:13:40', '2022-08-10 17:13:40');
INSERT INTO `arch_dict_item` VALUES (25, 14, '玄幻', '2022-08-10 17:13:50', '2022-08-10 17:13:50');
INSERT INTO `arch_dict_item` VALUES (26, 13, '保密文档', '2022-08-11 16:19:47', '2023-07-13 09:08:06');
INSERT INTO `arch_dict_item` VALUES (27, 4, '1', '2022-08-16 10:03:20', '2022-08-16 10:03:20');
INSERT INTO `arch_dict_item` VALUES (28, 30, '1', '2022-08-23 18:01:45', '2022-08-23 18:01:45');
INSERT INTO `arch_dict_item` VALUES (29, 30, '2', '2022-08-23 18:01:49', '2022-08-23 18:01:49');
INSERT INTO `arch_dict_item` VALUES (30, 30, '3', '2022-08-23 18:01:53', '2022-08-23 18:01:53');
INSERT INTO `arch_dict_item` VALUES (31, 31, '测试成员项1', '2022-08-26 11:07:06', '2022-08-26 11:07:06');
INSERT INTO `arch_dict_item` VALUES (32, 31, '测试成员项2', '2022-08-26 11:07:06', '2022-08-26 11:07:06');
INSERT INTO `arch_dict_item` VALUES (33, 32, '作者1', '2022-08-26 18:08:42', '2022-08-29 17:34:53');
INSERT INTO `arch_dict_item` VALUES (34, 32, '作者2', '2022-08-26 18:08:42', '2022-08-29 17:34:53');
INSERT INTO `arch_dict_item` VALUES (35, 32, '作者3', '2022-08-26 18:08:42', '2022-08-29 17:34:53');
INSERT INTO `arch_dict_item` VALUES (36, 32, '作者4', '2022-08-26 18:08:42', '2022-08-29 17:34:53');
INSERT INTO `arch_dict_item` VALUES (38, 33, '幼儿', '2022-08-29 17:35:25', '2022-08-29 17:35:25');
INSERT INTO `arch_dict_item` VALUES (39, 33, '少年', '2022-08-29 17:35:25', '2022-08-29 17:35:25');
INSERT INTO `arch_dict_item` VALUES (40, 33, '青年', '2022-08-29 17:35:25', '2022-08-29 17:35:25');
INSERT INTO `arch_dict_item` VALUES (41, 3, '五年', '2022-08-30 15:59:41', '2022-08-30 15:59:41');
INSERT INTO `arch_dict_item` VALUES (42, 3, '两个月', '2022-09-05 12:13:55', '2022-09-05 12:13:55');
INSERT INTO `arch_dict_item` VALUES (43, 1, '音像', '2023-07-13 09:07:31', '2023-07-13 09:07:31');
INSERT INTO `arch_dict_item` VALUES (44, 1, '磁盘', '2023-07-13 09:07:31', '2023-07-13 09:07:31');
INSERT INTO `arch_dict_item` VALUES (45, 13, '5年期限', '2023-07-13 09:08:06', '2023-07-13 09:08:06');
INSERT INTO `arch_dict_item` VALUES (46, 13, '10年期限', '2023-07-13 09:08:06', '2023-07-13 09:08:06');
INSERT INTO `arch_dict_item` VALUES (47, 35, '半年', '2023-08-10 15:27:38', '2023-08-10 15:27:38');
INSERT INTO `arch_dict_item` VALUES (48, 35, '一年', '2023-08-10 15:27:38', '2023-08-10 15:27:38');
INSERT INTO `arch_dict_item` VALUES (49, 35, '三年', '2023-08-10 15:27:38', '2023-08-10 15:27:38');
INSERT INTO `arch_dict_item` VALUES (50, 35, '五年', '2023-08-10 15:27:38', '2023-08-10 15:27:38');
INSERT INTO `arch_dict_item` VALUES (51, 35, '永久', '2023-08-10 15:27:39', '2023-08-10 15:27:39');
INSERT INTO `arch_dict_item` VALUES (52, 36, '状态1', '2024-12-13 17:08:04', '2024-12-13 17:08:09');

-- ----------------------------
-- Table structure for arch_frame
-- ----------------------------
DROP TABLE IF EXISTS `arch_frame`;
CREATE TABLE `arch_frame`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ROOT_ID` int NULL DEFAULT NULL,
  `TYPE` tinyint NULL DEFAULT NULL,
  `PARENT_ID` int NULL DEFAULT NULL,
  `NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `VALUE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TIER` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NUM` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `FIXED_COLUMN` tinyint NULL DEFAULT 0,
  `OPEN_FLAG` tinyint NULL DEFAULT 0,
  `OPEN_COLUMN` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LOCK_FLAG` int NULL DEFAULT 0,
  `POSITION` int NULL DEFAULT 2,
  `POSITION_COLUMN` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `FACE_TYPE` int NULL DEFAULT 0,
  `INSIDE_COLUMN_NUMBER` int NULL DEFAULT NULL,
  `CODE` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TIER_NUMBER` int NULL DEFAULT NULL,
  `VALUE_NUMBER` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NAME_NUMBER` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784691046519400`(`ID` ASC) USING BTREE,
  INDEX `TYPE20230524`(`TIER` ASC) USING BTREE,
  INDEX `parent_id20230625`(`PARENT_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 311 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '架体配置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_frame
-- ----------------------------
INSERT INTO `arch_frame` VALUES (1, NULL, 0, NULL, 'XKN测试架体', 'XKN测试架体', NULL, NULL, '2024-12-13 15:26:01', '2024-12-13 15:37:40', 0, 0, NULL, 0, 2, NULL, 0, NULL, NULL, NULL, 'XKN测试架体', NULL);
INSERT INTO `arch_frame` VALUES (2, 1, 1, 1, '1组', 'XKN测试架体', NULL, NULL, '2024-12-13 15:38:47', '2024-12-13 15:39:53', 0, 0, NULL, 0, 2, NULL, 0, 1, NULL, NULL, 'XKN测试架体-1', 1);
INSERT INTO `arch_frame` VALUES (3, 1, 2, 2, '1渠', 'XKN测试架体-1渠', NULL, NULL, '2024-12-13 15:38:47', '2024-12-13 15:41:08', 1, 0, NULL, 0, 2, NULL, 0, 1, NULL, NULL, 'XKN测试架体-1-1', 1);
INSERT INTO `arch_frame` VALUES (4, 1, 3, 259, '1猎', 'XKN测试架体-2渠-1猎', NULL, NULL, '2024-12-13 15:38:47', '2024-12-13 15:41:08', 0, 0, NULL, 0, 2, NULL, 0, 2, NULL, NULL, 'XKN测试架体-1-2-2', 2);
INSERT INTO `arch_frame` VALUES (5, 1, 4, 4, '左1结', 'XKN测试架体-2渠-1猎-左1结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 11, '001000100', 1, 'XKN测试架体-1-2-2-左1-1', 1);
INSERT INTO `arch_frame` VALUES (6, 1, 4, 4, '左1结', 'XKN测试架体-2渠-1猎-左1结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 12, '001000201', 2, 'XKN测试架体-1-2-2-左1-2', 1);
INSERT INTO `arch_frame` VALUES (7, 1, 4, 4, '左1结', 'XKN测试架体-2渠-1猎-左1结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 13, '001000302', 3, 'XKN测试架体-1-2-2-左1-3', 1);
INSERT INTO `arch_frame` VALUES (8, 1, 4, 4, '左1结', 'XKN测试架体-2渠-1猎-左1结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 14, '001000403', 4, 'XKN测试架体-1-2-2-左1-4', 1);
INSERT INTO `arch_frame` VALUES (9, 1, 4, 4, '左1结', 'XKN测试架体-2渠-1猎-左1结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 15, '001000504', 5, 'XKN测试架体-1-2-2-左1-5', 1);
INSERT INTO `arch_frame` VALUES (10, 1, 4, 4, '右1结', 'XKN测试架体-2渠-1猎-右1结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 11, '001000100', 1, 'XKN测试架体-1-2-2-右1-1', 1);
INSERT INTO `arch_frame` VALUES (11, 1, 4, 4, '右1结', 'XKN测试架体-2渠-1猎-右1结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 12, '001000201', 2, 'XKN测试架体-1-2-2-右1-2', 1);
INSERT INTO `arch_frame` VALUES (12, 1, 4, 4, '右1结', 'XKN测试架体-2渠-1猎-右1结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 13, '001000302', 3, 'XKN测试架体-1-2-2-右1-3', 1);
INSERT INTO `arch_frame` VALUES (13, 1, 4, 4, '右1结', 'XKN测试架体-2渠-1猎-右1结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 14, '001000403', 4, 'XKN测试架体-1-2-2-右1-4', 1);
INSERT INTO `arch_frame` VALUES (14, 1, 4, 4, '右1结', 'XKN测试架体-2渠-1猎-右1结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 15, '001000504', 5, 'XKN测试架体-1-2-2-右1-5', 1);
INSERT INTO `arch_frame` VALUES (15, 1, 4, 4, '左2结', 'XKN测试架体-2渠-1猎-左2结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 21, '001000100', 1, 'XKN测试架体-1-2-2-左2-1', 2);
INSERT INTO `arch_frame` VALUES (16, 1, 4, 4, '左2结', 'XKN测试架体-2渠-1猎-左2结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 22, '001000201', 2, 'XKN测试架体-1-2-2-左2-2', 2);
INSERT INTO `arch_frame` VALUES (17, 1, 4, 4, '左2结', 'XKN测试架体-2渠-1猎-左2结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 23, '001000302', 3, 'XKN测试架体-1-2-2-左2-3', 2);
INSERT INTO `arch_frame` VALUES (18, 1, 4, 4, '左2结', 'XKN测试架体-2渠-1猎-左2结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 24, '001000403', 4, 'XKN测试架体-1-2-2-左2-4', 2);
INSERT INTO `arch_frame` VALUES (19, 1, 4, 4, '左2结', 'XKN测试架体-2渠-1猎-左2结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 25, '001000504', 5, 'XKN测试架体-1-2-2-左2-5', 2);
INSERT INTO `arch_frame` VALUES (20, 1, 4, 4, '右2结', 'XKN测试架体-2渠-1猎-右2结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 21, '001000100', 1, 'XKN测试架体-1-2-2-右2-1', 2);
INSERT INTO `arch_frame` VALUES (21, 1, 4, 4, '右2结', 'XKN测试架体-2渠-1猎-右2结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 22, '001000201', 2, 'XKN测试架体-1-2-2-右2-2', 2);
INSERT INTO `arch_frame` VALUES (22, 1, 4, 4, '右2结', 'XKN测试架体-2渠-1猎-右2结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 23, '001000302', 3, 'XKN测试架体-1-2-2-右2-3', 2);
INSERT INTO `arch_frame` VALUES (23, 1, 4, 4, '右2结', 'XKN测试架体-2渠-1猎-右2结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 24, '001000403', 4, 'XKN测试架体-1-2-2-右2-4', 2);
INSERT INTO `arch_frame` VALUES (24, 1, 4, 4, '右2结', 'XKN测试架体-2渠-1猎-右2结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 25, '001000504', 5, 'XKN测试架体-1-2-2-右2-5', 2);
INSERT INTO `arch_frame` VALUES (25, 1, 4, 4, '左3结', 'XKN测试架体-2渠-1猎-左3结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 31, '001000100', 1, 'XKN测试架体-1-2-2-左3-1', 3);
INSERT INTO `arch_frame` VALUES (26, 1, 4, 4, '左3结', 'XKN测试架体-2渠-1猎-左3结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 32, '001000201', 2, 'XKN测试架体-1-2-2-左3-2', 3);
INSERT INTO `arch_frame` VALUES (27, 1, 4, 4, '左3结', 'XKN测试架体-2渠-1猎-左3结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 33, '001000302', 3, 'XKN测试架体-1-2-2-左3-3', 3);
INSERT INTO `arch_frame` VALUES (28, 1, 4, 4, '左3结', 'XKN测试架体-2渠-1猎-左3结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 34, '001000403', 4, 'XKN测试架体-1-2-2-左3-4', 3);
INSERT INTO `arch_frame` VALUES (29, 1, 4, 4, '左3结', 'XKN测试架体-2渠-1猎-左3结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 35, '001000504', 5, 'XKN测试架体-1-2-2-左3-5', 3);
INSERT INTO `arch_frame` VALUES (30, 1, 4, 4, '右3结', 'XKN测试架体-2渠-1猎-右3结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 31, '001000100', 1, 'XKN测试架体-1-2-2-右3-1', 3);
INSERT INTO `arch_frame` VALUES (31, 1, 4, 4, '右3结', 'XKN测试架体-2渠-1猎-右3结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 32, '001000201', 2, 'XKN测试架体-1-2-2-右3-2', 3);
INSERT INTO `arch_frame` VALUES (32, 1, 4, 4, '右3结', 'XKN测试架体-2渠-1猎-右3结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 33, '001000302', 3, 'XKN测试架体-1-2-2-右3-3', 3);
INSERT INTO `arch_frame` VALUES (33, 1, 4, 4, '右3结', 'XKN测试架体-2渠-1猎-右3结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 34, '001000403', 4, 'XKN测试架体-1-2-2-右3-4', 3);
INSERT INTO `arch_frame` VALUES (34, 1, 4, 4, '右3结', 'XKN测试架体-2渠-1猎-右3结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 35, '001000504', 5, 'XKN测试架体-1-2-2-右3-5', 3);
INSERT INTO `arch_frame` VALUES (35, 1, 4, 4, '左4结', 'XKN测试架体-2渠-1猎-左4结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 41, '001000100', 1, 'XKN测试架体-1-2-2-左4-1', 4);
INSERT INTO `arch_frame` VALUES (36, 1, 4, 4, '左4结', 'XKN测试架体-2渠-1猎-左4结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 42, '001000201', 2, 'XKN测试架体-1-2-2-左4-2', 4);
INSERT INTO `arch_frame` VALUES (37, 1, 4, 4, '左4结', 'XKN测试架体-2渠-1猎-左4结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 43, '001000302', 3, 'XKN测试架体-1-2-2-左4-3', 4);
INSERT INTO `arch_frame` VALUES (38, 1, 4, 4, '左4结', 'XKN测试架体-2渠-1猎-左4结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 44, '001000403', 4, 'XKN测试架体-1-2-2-左4-4', 4);
INSERT INTO `arch_frame` VALUES (39, 1, 4, 4, '左4结', 'XKN测试架体-2渠-1猎-左4结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 45, '001000504', 5, 'XKN测试架体-1-2-2-左4-5', 4);
INSERT INTO `arch_frame` VALUES (40, 1, 4, 4, '右4结', 'XKN测试架体-2渠-1猎-右4结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 41, '001000100', 1, 'XKN测试架体-1-2-2-右4-1', 4);
INSERT INTO `arch_frame` VALUES (41, 1, 4, 4, '右4结', 'XKN测试架体-2渠-1猎-右4结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 42, '001000201', 2, 'XKN测试架体-1-2-2-右4-2', 4);
INSERT INTO `arch_frame` VALUES (42, 1, 4, 4, '右4结', 'XKN测试架体-2渠-1猎-右4结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 43, '001000302', 3, 'XKN测试架体-1-2-2-右4-3', 4);
INSERT INTO `arch_frame` VALUES (43, 1, 4, 4, '右4结', 'XKN测试架体-2渠-1猎-右4结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 44, '001000403', 4, 'XKN测试架体-1-2-2-右4-4', 4);
INSERT INTO `arch_frame` VALUES (44, 1, 4, 4, '右4结', 'XKN测试架体-2渠-1猎-右4结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 45, '001000504', 5, 'XKN测试架体-1-2-2-右4-5', 4);
INSERT INTO `arch_frame` VALUES (45, 1, 4, 4, '左5结', 'XKN测试架体-2渠-1猎-左5结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 51, '001000100', 1, 'XKN测试架体-1-2-2-左5-1', 5);
INSERT INTO `arch_frame` VALUES (46, 1, 4, 4, '左5结', 'XKN测试架体-2渠-1猎-左5结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 52, '001000201', 2, 'XKN测试架体-1-2-2-左5-2', 5);
INSERT INTO `arch_frame` VALUES (47, 1, 4, 4, '左5结', 'XKN测试架体-2渠-1猎-左5结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 53, '001000302', 3, 'XKN测试架体-1-2-2-左5-3', 5);
INSERT INTO `arch_frame` VALUES (48, 1, 4, 4, '左5结', 'XKN测试架体-2渠-1猎-左5结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 54, '001000403', 4, 'XKN测试架体-1-2-2-左5-4', 5);
INSERT INTO `arch_frame` VALUES (49, 1, 4, 4, '左5结', 'XKN测试架体-2渠-1猎-左5结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 55, '001000504', 5, 'XKN测试架体-1-2-2-左5-5', 5);
INSERT INTO `arch_frame` VALUES (50, 1, 4, 4, '右5结', 'XKN测试架体-2渠-1猎-右5结-1驓', '1驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 51, '001000100', 1, 'XKN测试架体-1-2-2-右5-1', 5);
INSERT INTO `arch_frame` VALUES (51, 1, 4, 4, '右5结', 'XKN测试架体-2渠-1猎-右5结-2驓', '2驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 52, '001000201', 2, 'XKN测试架体-1-2-2-右5-2', 5);
INSERT INTO `arch_frame` VALUES (52, 1, 4, 4, '右5结', 'XKN测试架体-2渠-1猎-右5结-3驓', '3驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 53, '001000302', 3, 'XKN测试架体-1-2-2-右5-3', 5);
INSERT INTO `arch_frame` VALUES (53, 1, 4, 4, '右5结', 'XKN测试架体-2渠-1猎-右5结-4驓', '4驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 54, '001000403', 4, 'XKN测试架体-1-2-2-右5-4', 5);
INSERT INTO `arch_frame` VALUES (54, 1, 4, 4, '右5结', 'XKN测试架体-2渠-1猎-右5结-5驓', '5驓', 5, '2024-12-13 15:38:47', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 55, '001000504', 5, 'XKN测试架体-1-2-2-右5-5', 5);
INSERT INTO `arch_frame` VALUES (55, 1, 3, 259, '2猎', 'XKN测试架体-2渠-2猎', NULL, NULL, '2024-12-13 15:38:48', '2024-12-13 15:41:07', 0, 0, NULL, 0, 2, NULL, 0, 1, NULL, NULL, 'XKN测试架体-1-2-1', 1);
INSERT INTO `arch_frame` VALUES (56, 1, 4, 55, '左1结', 'XKN测试架体-2渠-2猎-左1结-1驓', '1驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 11, '001010100', 1, 'XKN测试架体-1-2-1-左1-1', 1);
INSERT INTO `arch_frame` VALUES (57, 1, 4, 55, '左1结', 'XKN测试架体-2渠-2猎-左1结-2驓', '2驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 12, '001010201', 2, 'XKN测试架体-1-2-1-左1-2', 1);
INSERT INTO `arch_frame` VALUES (58, 1, 4, 55, '左1结', 'XKN测试架体-2渠-2猎-左1结-3驓', '3驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 13, '001010302', 3, 'XKN测试架体-1-2-1-左1-3', 1);
INSERT INTO `arch_frame` VALUES (59, 1, 4, 55, '左1结', 'XKN测试架体-2渠-2猎-左1结-4驓', '4驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 14, '001010403', 4, 'XKN测试架体-1-2-1-左1-4', 1);
INSERT INTO `arch_frame` VALUES (60, 1, 4, 55, '左1结', 'XKN测试架体-2渠-2猎-左1结-5驓', '5驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 15, '001010504', 5, 'XKN测试架体-1-2-1-左1-5', 1);
INSERT INTO `arch_frame` VALUES (61, 1, 4, 55, '右1结', 'XKN测试架体-2渠-2猎-右1结-1驓', '1驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 11, '001010100', 1, 'XKN测试架体-1-2-1-右1-1', 1);
INSERT INTO `arch_frame` VALUES (62, 1, 4, 55, '右1结', 'XKN测试架体-2渠-2猎-右1结-2驓', '2驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 12, '001010201', 2, 'XKN测试架体-1-2-1-右1-2', 1);
INSERT INTO `arch_frame` VALUES (63, 1, 4, 55, '右1结', 'XKN测试架体-2渠-2猎-右1结-3驓', '3驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 13, '001010302', 3, 'XKN测试架体-1-2-1-右1-3', 1);
INSERT INTO `arch_frame` VALUES (64, 1, 4, 55, '右1结', 'XKN测试架体-2渠-2猎-右1结-4驓', '4驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 14, '001010403', 4, 'XKN测试架体-1-2-1-右1-4', 1);
INSERT INTO `arch_frame` VALUES (65, 1, 4, 55, '右1结', 'XKN测试架体-2渠-2猎-右1结-5驓', '5驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 15, '001010504', 5, 'XKN测试架体-1-2-1-右1-5', 1);
INSERT INTO `arch_frame` VALUES (66, 1, 4, 55, '左2结', 'XKN测试架体-2渠-2猎-左2结-1驓', '1驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 21, '001010100', 1, 'XKN测试架体-1-2-1-左2-1', 2);
INSERT INTO `arch_frame` VALUES (67, 1, 4, 55, '左2结', 'XKN测试架体-2渠-2猎-左2结-2驓', '2驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 22, '001010201', 2, 'XKN测试架体-1-2-1-左2-2', 2);
INSERT INTO `arch_frame` VALUES (68, 1, 4, 55, '左2结', 'XKN测试架体-2渠-2猎-左2结-3驓', '3驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 23, '001010302', 3, 'XKN测试架体-1-2-1-左2-3', 2);
INSERT INTO `arch_frame` VALUES (69, 1, 4, 55, '左2结', 'XKN测试架体-2渠-2猎-左2结-4驓', '4驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 24, '001010403', 4, 'XKN测试架体-1-2-1-左2-4', 2);
INSERT INTO `arch_frame` VALUES (70, 1, 4, 55, '左2结', 'XKN测试架体-2渠-2猎-左2结-5驓', '5驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 25, '001010504', 5, 'XKN测试架体-1-2-1-左2-5', 2);
INSERT INTO `arch_frame` VALUES (71, 1, 4, 55, '右2结', 'XKN测试架体-2渠-2猎-右2结-1驓', '1驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 21, '001010100', 1, 'XKN测试架体-1-2-1-右2-1', 2);
INSERT INTO `arch_frame` VALUES (72, 1, 4, 55, '右2结', 'XKN测试架体-2渠-2猎-右2结-2驓', '2驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 22, '001010201', 2, 'XKN测试架体-1-2-1-右2-2', 2);
INSERT INTO `arch_frame` VALUES (73, 1, 4, 55, '右2结', 'XKN测试架体-2渠-2猎-右2结-3驓', '3驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 23, '001010302', 3, 'XKN测试架体-1-2-1-右2-3', 2);
INSERT INTO `arch_frame` VALUES (74, 1, 4, 55, '右2结', 'XKN测试架体-2渠-2猎-右2结-4驓', '4驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 24, '001010403', 4, 'XKN测试架体-1-2-1-右2-4', 2);
INSERT INTO `arch_frame` VALUES (75, 1, 4, 55, '右2结', 'XKN测试架体-2渠-2猎-右2结-5驓', '5驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 25, '001010504', 5, 'XKN测试架体-1-2-1-右2-5', 2);
INSERT INTO `arch_frame` VALUES (76, 1, 4, 55, '左3结', 'XKN测试架体-2渠-2猎-左3结-1驓', '1驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 31, '001010100', 1, 'XKN测试架体-1-2-1-左3-1', 3);
INSERT INTO `arch_frame` VALUES (77, 1, 4, 55, '左3结', 'XKN测试架体-2渠-2猎-左3结-2驓', '2驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 32, '001010201', 2, 'XKN测试架体-1-2-1-左3-2', 3);
INSERT INTO `arch_frame` VALUES (78, 1, 4, 55, '左3结', 'XKN测试架体-2渠-2猎-左3结-3驓', '3驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 33, '001010302', 3, 'XKN测试架体-1-2-1-左3-3', 3);
INSERT INTO `arch_frame` VALUES (79, 1, 4, 55, '左3结', 'XKN测试架体-2渠-2猎-左3结-4驓', '4驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 34, '001010403', 4, 'XKN测试架体-1-2-1-左3-4', 3);
INSERT INTO `arch_frame` VALUES (80, 1, 4, 55, '左3结', 'XKN测试架体-2渠-2猎-左3结-5驓', '5驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 35, '001010504', 5, 'XKN测试架体-1-2-1-左3-5', 3);
INSERT INTO `arch_frame` VALUES (81, 1, 4, 55, '右3结', 'XKN测试架体-2渠-2猎-右3结-1驓', '1驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 31, '001010100', 1, 'XKN测试架体-1-2-1-右3-1', 3);
INSERT INTO `arch_frame` VALUES (82, 1, 4, 55, '右3结', 'XKN测试架体-2渠-2猎-右3结-2驓', '2驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 32, '001010201', 2, 'XKN测试架体-1-2-1-右3-2', 3);
INSERT INTO `arch_frame` VALUES (83, 1, 4, 55, '右3结', 'XKN测试架体-2渠-2猎-右3结-3驓', '3驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 33, '001010302', 3, 'XKN测试架体-1-2-1-右3-3', 3);
INSERT INTO `arch_frame` VALUES (84, 1, 4, 55, '右3结', 'XKN测试架体-2渠-2猎-右3结-4驓', '4驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 34, '001010403', 4, 'XKN测试架体-1-2-1-右3-4', 3);
INSERT INTO `arch_frame` VALUES (85, 1, 4, 55, '右3结', 'XKN测试架体-2渠-2猎-右3结-5驓', '5驓', 5, '2024-12-13 15:38:48', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 35, '001010504', 5, 'XKN测试架体-1-2-1-右3-5', 3);
INSERT INTO `arch_frame` VALUES (86, 1, 4, 55, '左4结', 'XKN测试架体-2渠-2猎-左4结-1驓', '1驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 41, '001010100', 1, 'XKN测试架体-1-2-1-左4-1', 4);
INSERT INTO `arch_frame` VALUES (87, 1, 4, 55, '左4结', 'XKN测试架体-2渠-2猎-左4结-2驓', '2驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 42, '001010201', 2, 'XKN测试架体-1-2-1-左4-2', 4);
INSERT INTO `arch_frame` VALUES (88, 1, 4, 55, '左4结', 'XKN测试架体-2渠-2猎-左4结-3驓', '3驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 43, '001010302', 3, 'XKN测试架体-1-2-1-左4-3', 4);
INSERT INTO `arch_frame` VALUES (89, 1, 4, 55, '左4结', 'XKN测试架体-2渠-2猎-左4结-4驓', '4驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 44, '001010403', 4, 'XKN测试架体-1-2-1-左4-4', 4);
INSERT INTO `arch_frame` VALUES (90, 1, 4, 55, '左4结', 'XKN测试架体-2渠-2猎-左4结-5驓', '5驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 45, '001010504', 5, 'XKN测试架体-1-2-1-左4-5', 4);
INSERT INTO `arch_frame` VALUES (91, 1, 4, 55, '右4结', 'XKN测试架体-2渠-2猎-右4结-1驓', '1驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 41, '001010100', 1, 'XKN测试架体-1-2-1-右4-1', 4);
INSERT INTO `arch_frame` VALUES (92, 1, 4, 55, '右4结', 'XKN测试架体-2渠-2猎-右4结-2驓', '2驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 42, '001010201', 2, 'XKN测试架体-1-2-1-右4-2', 4);
INSERT INTO `arch_frame` VALUES (93, 1, 4, 55, '右4结', 'XKN测试架体-2渠-2猎-右4结-3驓', '3驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 43, '001010302', 3, 'XKN测试架体-1-2-1-右4-3', 4);
INSERT INTO `arch_frame` VALUES (94, 1, 4, 55, '右4结', 'XKN测试架体-2渠-2猎-右4结-4驓', '4驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 44, '001010403', 4, 'XKN测试架体-1-2-1-右4-4', 4);
INSERT INTO `arch_frame` VALUES (95, 1, 4, 55, '右4结', 'XKN测试架体-2渠-2猎-右4结-5驓', '5驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 45, '001010504', 5, 'XKN测试架体-1-2-1-右4-5', 4);
INSERT INTO `arch_frame` VALUES (96, 1, 4, 55, '左5结', 'XKN测试架体-2渠-2猎-左5结-1驓', '1驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 51, '001010100', 1, 'XKN测试架体-1-2-1-左5-1', 5);
INSERT INTO `arch_frame` VALUES (97, 1, 4, 55, '左5结', 'XKN测试架体-2渠-2猎-左5结-2驓', '2驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 52, '001010201', 2, 'XKN测试架体-1-2-1-左5-2', 5);
INSERT INTO `arch_frame` VALUES (98, 1, 4, 55, '左5结', 'XKN测试架体-2渠-2猎-左5结-3驓', '3驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 53, '001010302', 3, 'XKN测试架体-1-2-1-左5-3', 5);
INSERT INTO `arch_frame` VALUES (99, 1, 4, 55, '左5结', 'XKN测试架体-2渠-2猎-左5结-4驓', '4驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 54, '001010403', 4, 'XKN测试架体-1-2-1-左5-4', 5);
INSERT INTO `arch_frame` VALUES (100, 1, 4, 55, '左5结', 'XKN测试架体-2渠-2猎-左5结-5驓', '5驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 0, NULL, 0, 55, '001010504', 5, 'XKN测试架体-1-2-1-左5-5', 5);
INSERT INTO `arch_frame` VALUES (101, 1, 4, 55, '右5结', 'XKN测试架体-2渠-2猎-右5结-1驓', '1驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 51, '001010100', 1, 'XKN测试架体-1-2-1-右5-1', 5);
INSERT INTO `arch_frame` VALUES (102, 1, 4, 55, '右5结', 'XKN测试架体-2渠-2猎-右5结-2驓', '2驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 52, '001010201', 2, 'XKN测试架体-1-2-1-右5-2', 5);
INSERT INTO `arch_frame` VALUES (103, 1, 4, 55, '右5结', 'XKN测试架体-2渠-2猎-右5结-3驓', '3驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 53, '001010302', 3, 'XKN测试架体-1-2-1-右5-3', 5);
INSERT INTO `arch_frame` VALUES (104, 1, 4, 55, '右5结', 'XKN测试架体-2渠-2猎-右5结-4驓', '4驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 54, '001010403', 4, 'XKN测试架体-1-2-1-右5-4', 5);
INSERT INTO `arch_frame` VALUES (105, 1, 4, 55, '右5结', 'XKN测试架体-2渠-2猎-右5结-5驓', '5驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:10', 0, 0, NULL, 0, 1, NULL, 0, 55, '001010504', 5, 'XKN测试架体-1-2-1-右5-5', 5);
INSERT INTO `arch_frame` VALUES (106, 1, 3, 259, '3猎', 'XKN测试架体-2渠-3猎', NULL, NULL, '2024-12-13 15:38:49', '2024-12-13 15:41:07', 2, 0, NULL, 0, 2, NULL, 0, 0, NULL, NULL, 'XKN测试架体-1-2-0', 0);
INSERT INTO `arch_frame` VALUES (107, 1, 4, 106, '左1结', 'XKN测试架体-2渠-3猎-左1结-1驓', '1驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 11, '001020100', 1, 'XKN测试架体-1-2-0-左1-1', 1);
INSERT INTO `arch_frame` VALUES (108, 1, 4, 106, '左1结', 'XKN测试架体-2渠-3猎-左1结-2驓', '2驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 12, '001020201', 2, 'XKN测试架体-1-2-0-左1-2', 1);
INSERT INTO `arch_frame` VALUES (109, 1, 4, 106, '左1结', 'XKN测试架体-2渠-3猎-左1结-3驓', '3驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 13, '001020302', 3, 'XKN测试架体-1-2-0-左1-3', 1);
INSERT INTO `arch_frame` VALUES (110, 1, 4, 106, '左1结', 'XKN测试架体-2渠-3猎-左1结-4驓', '4驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 14, '001020403', 4, 'XKN测试架体-1-2-0-左1-4', 1);
INSERT INTO `arch_frame` VALUES (111, 1, 4, 106, '左1结', 'XKN测试架体-2渠-3猎-左1结-5驓', '5驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 15, '001020504', 5, 'XKN测试架体-1-2-0-左1-5', 1);
INSERT INTO `arch_frame` VALUES (112, 1, 4, 106, '右1结', 'XKN测试架体-2渠-3猎-右1结-1驓', '1驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 11, '001020100', 1, 'XKN测试架体-1-2-0-右1-1', 1);
INSERT INTO `arch_frame` VALUES (113, 1, 4, 106, '右1结', 'XKN测试架体-2渠-3猎-右1结-2驓', '2驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 12, '001020201', 2, 'XKN测试架体-1-2-0-右1-2', 1);
INSERT INTO `arch_frame` VALUES (114, 1, 4, 106, '右1结', 'XKN测试架体-2渠-3猎-右1结-3驓', '3驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 13, '001020302', 3, 'XKN测试架体-1-2-0-右1-3', 1);
INSERT INTO `arch_frame` VALUES (115, 1, 4, 106, '右1结', 'XKN测试架体-2渠-3猎-右1结-4驓', '4驓', 5, '2024-12-13 15:38:49', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 14, '001020403', 4, 'XKN测试架体-1-2-0-右1-4', 1);
INSERT INTO `arch_frame` VALUES (116, 1, 4, 106, '右1结', 'XKN测试架体-2渠-3猎-右1结-5驓', '5驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 15, '001020504', 5, 'XKN测试架体-1-2-0-右1-5', 1);
INSERT INTO `arch_frame` VALUES (117, 1, 4, 106, '左2结', 'XKN测试架体-2渠-3猎-左2结-1驓', '1驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 21, '001020100', 1, 'XKN测试架体-1-2-0-左2-1', 2);
INSERT INTO `arch_frame` VALUES (118, 1, 4, 106, '左2结', 'XKN测试架体-2渠-3猎-左2结-2驓', '2驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 22, '001020201', 2, 'XKN测试架体-1-2-0-左2-2', 2);
INSERT INTO `arch_frame` VALUES (119, 1, 4, 106, '左2结', 'XKN测试架体-2渠-3猎-左2结-3驓', '3驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 23, '001020302', 3, 'XKN测试架体-1-2-0-左2-3', 2);
INSERT INTO `arch_frame` VALUES (120, 1, 4, 106, '左2结', 'XKN测试架体-2渠-3猎-左2结-4驓', '4驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 24, '001020403', 4, 'XKN测试架体-1-2-0-左2-4', 2);
INSERT INTO `arch_frame` VALUES (121, 1, 4, 106, '左2结', 'XKN测试架体-2渠-3猎-左2结-5驓', '5驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 25, '001020504', 5, 'XKN测试架体-1-2-0-左2-5', 2);
INSERT INTO `arch_frame` VALUES (122, 1, 4, 106, '右2结', 'XKN测试架体-2渠-3猎-右2结-1驓', '1驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 21, '001020100', 1, 'XKN测试架体-1-2-0-右2-1', 2);
INSERT INTO `arch_frame` VALUES (123, 1, 4, 106, '右2结', 'XKN测试架体-2渠-3猎-右2结-2驓', '2驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 22, '001020201', 2, 'XKN测试架体-1-2-0-右2-2', 2);
INSERT INTO `arch_frame` VALUES (124, 1, 4, 106, '右2结', 'XKN测试架体-2渠-3猎-右2结-3驓', '3驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 23, '001020302', 3, 'XKN测试架体-1-2-0-右2-3', 2);
INSERT INTO `arch_frame` VALUES (125, 1, 4, 106, '右2结', 'XKN测试架体-2渠-3猎-右2结-4驓', '4驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 24, '001020403', 4, 'XKN测试架体-1-2-0-右2-4', 2);
INSERT INTO `arch_frame` VALUES (126, 1, 4, 106, '右2结', 'XKN测试架体-2渠-3猎-右2结-5驓', '5驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 25, '001020504', 5, 'XKN测试架体-1-2-0-右2-5', 2);
INSERT INTO `arch_frame` VALUES (127, 1, 4, 106, '左3结', 'XKN测试架体-2渠-3猎-左3结-1驓', '1驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 31, '001020100', 1, 'XKN测试架体-1-2-0-左3-1', 3);
INSERT INTO `arch_frame` VALUES (128, 1, 4, 106, '左3结', 'XKN测试架体-2渠-3猎-左3结-2驓', '2驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 32, '001020201', 2, 'XKN测试架体-1-2-0-左3-2', 3);
INSERT INTO `arch_frame` VALUES (129, 1, 4, 106, '左3结', 'XKN测试架体-2渠-3猎-左3结-3驓', '3驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 33, '001020302', 3, 'XKN测试架体-1-2-0-左3-3', 3);
INSERT INTO `arch_frame` VALUES (130, 1, 4, 106, '左3结', 'XKN测试架体-2渠-3猎-左3结-4驓', '4驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 34, '001020403', 4, 'XKN测试架体-1-2-0-左3-4', 3);
INSERT INTO `arch_frame` VALUES (131, 1, 4, 106, '左3结', 'XKN测试架体-2渠-3猎-左3结-5驓', '5驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 35, '001020504', 5, 'XKN测试架体-1-2-0-左3-5', 3);
INSERT INTO `arch_frame` VALUES (132, 1, 4, 106, '右3结', 'XKN测试架体-2渠-3猎-右3结-1驓', '1驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 31, '001020100', 1, 'XKN测试架体-1-2-0-右3-1', 3);
INSERT INTO `arch_frame` VALUES (133, 1, 4, 106, '右3结', 'XKN测试架体-2渠-3猎-右3结-2驓', '2驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 32, '001020201', 2, 'XKN测试架体-1-2-0-右3-2', 3);
INSERT INTO `arch_frame` VALUES (134, 1, 4, 106, '右3结', 'XKN测试架体-2渠-3猎-右3结-3驓', '3驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 33, '001020302', 3, 'XKN测试架体-1-2-0-右3-3', 3);
INSERT INTO `arch_frame` VALUES (135, 1, 4, 106, '右3结', 'XKN测试架体-2渠-3猎-右3结-4驓', '4驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 34, '001020403', 4, 'XKN测试架体-1-2-0-右3-4', 3);
INSERT INTO `arch_frame` VALUES (136, 1, 4, 106, '右3结', 'XKN测试架体-2渠-3猎-右3结-5驓', '5驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 35, '001020504', 5, 'XKN测试架体-1-2-0-右3-5', 3);
INSERT INTO `arch_frame` VALUES (137, 1, 4, 106, '左4结', 'XKN测试架体-2渠-3猎-左4结-1驓', '1驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 41, '001020100', 1, 'XKN测试架体-1-2-0-左4-1', 4);
INSERT INTO `arch_frame` VALUES (138, 1, 4, 106, '左4结', 'XKN测试架体-2渠-3猎-左4结-2驓', '2驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 42, '001020201', 2, 'XKN测试架体-1-2-0-左4-2', 4);
INSERT INTO `arch_frame` VALUES (139, 1, 4, 106, '左4结', 'XKN测试架体-2渠-3猎-左4结-3驓', '3驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 43, '001020302', 3, 'XKN测试架体-1-2-0-左4-3', 4);
INSERT INTO `arch_frame` VALUES (140, 1, 4, 106, '左4结', 'XKN测试架体-2渠-3猎-左4结-4驓', '4驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 44, '001020403', 4, 'XKN测试架体-1-2-0-左4-4', 4);
INSERT INTO `arch_frame` VALUES (141, 1, 4, 106, '左4结', 'XKN测试架体-2渠-3猎-左4结-5驓', '5驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 45, '001020504', 5, 'XKN测试架体-1-2-0-左4-5', 4);
INSERT INTO `arch_frame` VALUES (142, 1, 4, 106, '右4结', 'XKN测试架体-2渠-3猎-右4结-1驓', '1驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 41, '001020100', 1, 'XKN测试架体-1-2-0-右4-1', 4);
INSERT INTO `arch_frame` VALUES (143, 1, 4, 106, '右4结', 'XKN测试架体-2渠-3猎-右4结-2驓', '2驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 42, '001020201', 2, 'XKN测试架体-1-2-0-右4-2', 4);
INSERT INTO `arch_frame` VALUES (144, 1, 4, 106, '右4结', 'XKN测试架体-2渠-3猎-右4结-3驓', '3驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 43, '001020302', 3, 'XKN测试架体-1-2-0-右4-3', 4);
INSERT INTO `arch_frame` VALUES (145, 1, 4, 106, '右4结', 'XKN测试架体-2渠-3猎-右4结-4驓', '4驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 44, '001020403', 4, 'XKN测试架体-1-2-0-右4-4', 4);
INSERT INTO `arch_frame` VALUES (146, 1, 4, 106, '右4结', 'XKN测试架体-2渠-3猎-右4结-5驓', '5驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 45, '001020504', 5, 'XKN测试架体-1-2-0-右4-5', 4);
INSERT INTO `arch_frame` VALUES (147, 1, 4, 106, '左5结', 'XKN测试架体-2渠-3猎-左5结-1驓', '1驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 51, '001020100', 1, 'XKN测试架体-1-2-0-左5-1', 5);
INSERT INTO `arch_frame` VALUES (148, 1, 4, 106, '左5结', 'XKN测试架体-2渠-3猎-左5结-2驓', '2驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 52, '001020201', 2, 'XKN测试架体-1-2-0-左5-2', 5);
INSERT INTO `arch_frame` VALUES (149, 1, 4, 106, '左5结', 'XKN测试架体-2渠-3猎-左5结-3驓', '3驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 53, '001020302', 3, 'XKN测试架体-1-2-0-左5-3', 5);
INSERT INTO `arch_frame` VALUES (150, 1, 4, 106, '左5结', 'XKN测试架体-2渠-3猎-左5结-4驓', '4驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 54, '001020403', 4, 'XKN测试架体-1-2-0-左5-4', 5);
INSERT INTO `arch_frame` VALUES (151, 1, 4, 106, '左5结', 'XKN测试架体-2渠-3猎-左5结-5驓', '5驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 0, NULL, 0, 55, '001020504', 5, 'XKN测试架体-1-2-0-左5-5', 5);
INSERT INTO `arch_frame` VALUES (152, 1, 4, 106, '右5结', 'XKN测试架体-2渠-3猎-右5结-1驓', '1驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 51, '001020100', 1, 'XKN测试架体-1-2-0-右5-1', 5);
INSERT INTO `arch_frame` VALUES (153, 1, 4, 106, '右5结', 'XKN测试架体-2渠-3猎-右5结-2驓', '2驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 52, '001020201', 2, 'XKN测试架体-1-2-0-右5-2', 5);
INSERT INTO `arch_frame` VALUES (154, 1, 4, 106, '右5结', 'XKN测试架体-2渠-3猎-右5结-3驓', '3驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 53, '001020302', 3, 'XKN测试架体-1-2-0-右5-3', 5);
INSERT INTO `arch_frame` VALUES (155, 1, 4, 106, '右5结', 'XKN测试架体-2渠-3猎-右5结-4驓', '4驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 54, '001020403', 4, 'XKN测试架体-1-2-0-右5-4', 5);
INSERT INTO `arch_frame` VALUES (156, 1, 4, 106, '右5结', 'XKN测试架体-2渠-3猎-右5结-5驓', '5驓', 5, '2024-12-13 15:38:50', '2024-12-13 15:41:09', 0, 0, NULL, 0, 1, NULL, 0, 55, '001020504', 5, 'XKN测试架体-1-2-0-右5-5', 5);
INSERT INTO `arch_frame` VALUES (157, 1, 3, 3, '4猎', 'XKN测试架体-1渠-4猎', NULL, NULL, '2024-12-13 15:38:51', '2024-12-13 15:41:06', 0, 0, NULL, 0, 2, NULL, 0, 1, NULL, NULL, 'XKN测试架体-1-1-1', 1);
INSERT INTO `arch_frame` VALUES (158, 1, 4, 157, '左1结', 'XKN测试架体-1渠-4猎-左1结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 11, '001030100', 1, 'XKN测试架体-1-1-1-左1-1', 1);
INSERT INTO `arch_frame` VALUES (159, 1, 4, 157, '左1结', 'XKN测试架体-1渠-4猎-左1结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 12, '001030201', 2, 'XKN测试架体-1-1-1-左1-2', 1);
INSERT INTO `arch_frame` VALUES (160, 1, 4, 157, '左1结', 'XKN测试架体-1渠-4猎-左1结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 13, '001030302', 3, 'XKN测试架体-1-1-1-左1-3', 1);
INSERT INTO `arch_frame` VALUES (161, 1, 4, 157, '左1结', 'XKN测试架体-1渠-4猎-左1结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 14, '001030403', 4, 'XKN测试架体-1-1-1-左1-4', 1);
INSERT INTO `arch_frame` VALUES (162, 1, 4, 157, '左1结', 'XKN测试架体-1渠-4猎-左1结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 15, '001030504', 5, 'XKN测试架体-1-1-1-左1-5', 1);
INSERT INTO `arch_frame` VALUES (163, 1, 4, 157, '右1结', 'XKN测试架体-1渠-4猎-右1结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 11, '001030100', 1, 'XKN测试架体-1-1-1-右1-1', 1);
INSERT INTO `arch_frame` VALUES (164, 1, 4, 157, '右1结', 'XKN测试架体-1渠-4猎-右1结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 12, '001030201', 2, 'XKN测试架体-1-1-1-右1-2', 1);
INSERT INTO `arch_frame` VALUES (165, 1, 4, 157, '右1结', 'XKN测试架体-1渠-4猎-右1结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 13, '001030302', 3, 'XKN测试架体-1-1-1-右1-3', 1);
INSERT INTO `arch_frame` VALUES (166, 1, 4, 157, '右1结', 'XKN测试架体-1渠-4猎-右1结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 14, '001030403', 4, 'XKN测试架体-1-1-1-右1-4', 1);
INSERT INTO `arch_frame` VALUES (167, 1, 4, 157, '右1结', 'XKN测试架体-1渠-4猎-右1结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 15, '001030504', 5, 'XKN测试架体-1-1-1-右1-5', 1);
INSERT INTO `arch_frame` VALUES (168, 1, 4, 157, '左2结', 'XKN测试架体-1渠-4猎-左2结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 21, '001030100', 1, 'XKN测试架体-1-1-1-左2-1', 2);
INSERT INTO `arch_frame` VALUES (169, 1, 4, 157, '左2结', 'XKN测试架体-1渠-4猎-左2结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 22, '001030201', 2, 'XKN测试架体-1-1-1-左2-2', 2);
INSERT INTO `arch_frame` VALUES (170, 1, 4, 157, '左2结', 'XKN测试架体-1渠-4猎-左2结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 23, '001030302', 3, 'XKN测试架体-1-1-1-左2-3', 2);
INSERT INTO `arch_frame` VALUES (171, 1, 4, 157, '左2结', 'XKN测试架体-1渠-4猎-左2结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 24, '001030403', 4, 'XKN测试架体-1-1-1-左2-4', 2);
INSERT INTO `arch_frame` VALUES (172, 1, 4, 157, '左2结', 'XKN测试架体-1渠-4猎-左2结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 25, '001030504', 5, 'XKN测试架体-1-1-1-左2-5', 2);
INSERT INTO `arch_frame` VALUES (173, 1, 4, 157, '右2结', 'XKN测试架体-1渠-4猎-右2结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 21, '001030100', 1, 'XKN测试架体-1-1-1-右2-1', 2);
INSERT INTO `arch_frame` VALUES (174, 1, 4, 157, '右2结', 'XKN测试架体-1渠-4猎-右2结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 22, '001030201', 2, 'XKN测试架体-1-1-1-右2-2', 2);
INSERT INTO `arch_frame` VALUES (175, 1, 4, 157, '右2结', 'XKN测试架体-1渠-4猎-右2结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 23, '001030302', 3, 'XKN测试架体-1-1-1-右2-3', 2);
INSERT INTO `arch_frame` VALUES (176, 1, 4, 157, '右2结', 'XKN测试架体-1渠-4猎-右2结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 24, '001030403', 4, 'XKN测试架体-1-1-1-右2-4', 2);
INSERT INTO `arch_frame` VALUES (177, 1, 4, 157, '右2结', 'XKN测试架体-1渠-4猎-右2结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 25, '001030504', 5, 'XKN测试架体-1-1-1-右2-5', 2);
INSERT INTO `arch_frame` VALUES (178, 1, 4, 157, '左3结', 'XKN测试架体-1渠-4猎-左3结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 31, '001030100', 1, 'XKN测试架体-1-1-1-左3-1', 3);
INSERT INTO `arch_frame` VALUES (179, 1, 4, 157, '左3结', 'XKN测试架体-1渠-4猎-左3结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 32, '001030201', 2, 'XKN测试架体-1-1-1-左3-2', 3);
INSERT INTO `arch_frame` VALUES (180, 1, 4, 157, '左3结', 'XKN测试架体-1渠-4猎-左3结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 33, '001030302', 3, 'XKN测试架体-1-1-1-左3-3', 3);
INSERT INTO `arch_frame` VALUES (181, 1, 4, 157, '左3结', 'XKN测试架体-1渠-4猎-左3结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 34, '001030403', 4, 'XKN测试架体-1-1-1-左3-4', 3);
INSERT INTO `arch_frame` VALUES (182, 1, 4, 157, '左3结', 'XKN测试架体-1渠-4猎-左3结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 35, '001030504', 5, 'XKN测试架体-1-1-1-左3-5', 3);
INSERT INTO `arch_frame` VALUES (183, 1, 4, 157, '右3结', 'XKN测试架体-1渠-4猎-右3结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 31, '001030100', 1, 'XKN测试架体-1-1-1-右3-1', 3);
INSERT INTO `arch_frame` VALUES (184, 1, 4, 157, '右3结', 'XKN测试架体-1渠-4猎-右3结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 32, '001030201', 2, 'XKN测试架体-1-1-1-右3-2', 3);
INSERT INTO `arch_frame` VALUES (185, 1, 4, 157, '右3结', 'XKN测试架体-1渠-4猎-右3结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 33, '001030302', 3, 'XKN测试架体-1-1-1-右3-3', 3);
INSERT INTO `arch_frame` VALUES (186, 1, 4, 157, '右3结', 'XKN测试架体-1渠-4猎-右3结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 34, '001030403', 4, 'XKN测试架体-1-1-1-右3-4', 3);
INSERT INTO `arch_frame` VALUES (187, 1, 4, 157, '右3结', 'XKN测试架体-1渠-4猎-右3结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 35, '001030504', 5, 'XKN测试架体-1-1-1-右3-5', 3);
INSERT INTO `arch_frame` VALUES (188, 1, 4, 157, '左4结', 'XKN测试架体-1渠-4猎-左4结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 41, '001030100', 1, 'XKN测试架体-1-1-1-左4-1', 4);
INSERT INTO `arch_frame` VALUES (189, 1, 4, 157, '左4结', 'XKN测试架体-1渠-4猎-左4结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 42, '001030201', 2, 'XKN测试架体-1-1-1-左4-2', 4);
INSERT INTO `arch_frame` VALUES (190, 1, 4, 157, '左4结', 'XKN测试架体-1渠-4猎-左4结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 43, '001030302', 3, 'XKN测试架体-1-1-1-左4-3', 4);
INSERT INTO `arch_frame` VALUES (191, 1, 4, 157, '左4结', 'XKN测试架体-1渠-4猎-左4结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 44, '001030403', 4, 'XKN测试架体-1-1-1-左4-4', 4);
INSERT INTO `arch_frame` VALUES (192, 1, 4, 157, '左4结', 'XKN测试架体-1渠-4猎-左4结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 45, '001030504', 5, 'XKN测试架体-1-1-1-左4-5', 4);
INSERT INTO `arch_frame` VALUES (193, 1, 4, 157, '右4结', 'XKN测试架体-1渠-4猎-右4结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 41, '001030100', 1, 'XKN测试架体-1-1-1-右4-1', 4);
INSERT INTO `arch_frame` VALUES (194, 1, 4, 157, '右4结', 'XKN测试架体-1渠-4猎-右4结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 42, '001030201', 2, 'XKN测试架体-1-1-1-右4-2', 4);
INSERT INTO `arch_frame` VALUES (195, 1, 4, 157, '右4结', 'XKN测试架体-1渠-4猎-右4结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 43, '001030302', 3, 'XKN测试架体-1-1-1-右4-3', 4);
INSERT INTO `arch_frame` VALUES (196, 1, 4, 157, '右4结', 'XKN测试架体-1渠-4猎-右4结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 44, '001030403', 4, 'XKN测试架体-1-1-1-右4-4', 4);
INSERT INTO `arch_frame` VALUES (197, 1, 4, 157, '右4结', 'XKN测试架体-1渠-4猎-右4结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 45, '001030504', 5, 'XKN测试架体-1-1-1-右4-5', 4);
INSERT INTO `arch_frame` VALUES (198, 1, 4, 157, '左5结', 'XKN测试架体-1渠-4猎-左5结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 51, '001030100', 1, 'XKN测试架体-1-1-1-左5-1', 5);
INSERT INTO `arch_frame` VALUES (199, 1, 4, 157, '左5结', 'XKN测试架体-1渠-4猎-左5结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 52, '001030201', 2, 'XKN测试架体-1-1-1-左5-2', 5);
INSERT INTO `arch_frame` VALUES (200, 1, 4, 157, '左5结', 'XKN测试架体-1渠-4猎-左5结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 53, '001030302', 3, 'XKN测试架体-1-1-1-左5-3', 5);
INSERT INTO `arch_frame` VALUES (201, 1, 4, 157, '左5结', 'XKN测试架体-1渠-4猎-左5结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 54, '001030403', 4, 'XKN测试架体-1-1-1-左5-4', 5);
INSERT INTO `arch_frame` VALUES (202, 1, 4, 157, '左5结', 'XKN测试架体-1渠-4猎-左5结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 55, '001030504', 5, 'XKN测试架体-1-1-1-左5-5', 5);
INSERT INTO `arch_frame` VALUES (203, 1, 4, 157, '右5结', 'XKN测试架体-1渠-4猎-右5结-1驓', '1驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 51, '001030100', 1, 'XKN测试架体-1-1-1-右5-1', 5);
INSERT INTO `arch_frame` VALUES (204, 1, 4, 157, '右5结', 'XKN测试架体-1渠-4猎-右5结-2驓', '2驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 52, '001030201', 2, 'XKN测试架体-1-1-1-右5-2', 5);
INSERT INTO `arch_frame` VALUES (205, 1, 4, 157, '右5结', 'XKN测试架体-1渠-4猎-右5结-3驓', '3驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 53, '001030302', 3, 'XKN测试架体-1-1-1-右5-3', 5);
INSERT INTO `arch_frame` VALUES (206, 1, 4, 157, '右5结', 'XKN测试架体-1渠-4猎-右5结-4驓', '4驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 54, '001030403', 4, 'XKN测试架体-1-1-1-右5-4', 5);
INSERT INTO `arch_frame` VALUES (207, 1, 4, 157, '右5结', 'XKN测试架体-1渠-4猎-右5结-5驓', '5驓', 5, '2024-12-13 15:38:51', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 55, '001030504', 5, 'XKN测试架体-1-1-1-右5-5', 5);
INSERT INTO `arch_frame` VALUES (208, 1, 3, 3, '5猎', 'XKN测试架体-1渠-5猎', NULL, NULL, '2024-12-13 15:38:52', '2024-12-13 15:41:06', 0, 0, NULL, 0, 2, NULL, 0, 2, NULL, NULL, 'XKN测试架体-1-1-2', 2);
INSERT INTO `arch_frame` VALUES (209, 1, 4, 208, '左1结', 'XKN测试架体-1渠-5猎-左1结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 11, '001040100', 1, 'XKN测试架体-1-1-2-左1-1', 1);
INSERT INTO `arch_frame` VALUES (210, 1, 4, 208, '左1结', 'XKN测试架体-1渠-5猎-左1结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 12, '001040201', 2, 'XKN测试架体-1-1-2-左1-2', 1);
INSERT INTO `arch_frame` VALUES (211, 1, 4, 208, '左1结', 'XKN测试架体-1渠-5猎-左1结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 13, '001040302', 3, 'XKN测试架体-1-1-2-左1-3', 1);
INSERT INTO `arch_frame` VALUES (212, 1, 4, 208, '左1结', 'XKN测试架体-1渠-5猎-左1结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 14, '001040403', 4, 'XKN测试架体-1-1-2-左1-4', 1);
INSERT INTO `arch_frame` VALUES (213, 1, 4, 208, '左1结', 'XKN测试架体-1渠-5猎-左1结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 15, '001040504', 5, 'XKN测试架体-1-1-2-左1-5', 1);
INSERT INTO `arch_frame` VALUES (214, 1, 4, 208, '右1结', 'XKN测试架体-1渠-5猎-右1结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 11, '001040100', 1, 'XKN测试架体-1-1-2-右1-1', 1);
INSERT INTO `arch_frame` VALUES (215, 1, 4, 208, '右1结', 'XKN测试架体-1渠-5猎-右1结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 12, '001040201', 2, 'XKN测试架体-1-1-2-右1-2', 1);
INSERT INTO `arch_frame` VALUES (216, 1, 4, 208, '右1结', 'XKN测试架体-1渠-5猎-右1结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 13, '001040302', 3, 'XKN测试架体-1-1-2-右1-3', 1);
INSERT INTO `arch_frame` VALUES (217, 1, 4, 208, '右1结', 'XKN测试架体-1渠-5猎-右1结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 14, '001040403', 4, 'XKN测试架体-1-1-2-右1-4', 1);
INSERT INTO `arch_frame` VALUES (218, 1, 4, 208, '右1结', 'XKN测试架体-1渠-5猎-右1结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 15, '001040504', 5, 'XKN测试架体-1-1-2-右1-5', 1);
INSERT INTO `arch_frame` VALUES (219, 1, 4, 208, '左2结', 'XKN测试架体-1渠-5猎-左2结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 21, '001040100', 1, 'XKN测试架体-1-1-2-左2-1', 2);
INSERT INTO `arch_frame` VALUES (220, 1, 4, 208, '左2结', 'XKN测试架体-1渠-5猎-左2结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 22, '001040201', 2, 'XKN测试架体-1-1-2-左2-2', 2);
INSERT INTO `arch_frame` VALUES (221, 1, 4, 208, '左2结', 'XKN测试架体-1渠-5猎-左2结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 23, '001040302', 3, 'XKN测试架体-1-1-2-左2-3', 2);
INSERT INTO `arch_frame` VALUES (222, 1, 4, 208, '左2结', 'XKN测试架体-1渠-5猎-左2结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 24, '001040403', 4, 'XKN测试架体-1-1-2-左2-4', 2);
INSERT INTO `arch_frame` VALUES (223, 1, 4, 208, '左2结', 'XKN测试架体-1渠-5猎-左2结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 25, '001040504', 5, 'XKN测试架体-1-1-2-左2-5', 2);
INSERT INTO `arch_frame` VALUES (224, 1, 4, 208, '右2结', 'XKN测试架体-1渠-5猎-右2结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 21, '001040100', 1, 'XKN测试架体-1-1-2-右2-1', 2);
INSERT INTO `arch_frame` VALUES (225, 1, 4, 208, '右2结', 'XKN测试架体-1渠-5猎-右2结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 22, '001040201', 2, 'XKN测试架体-1-1-2-右2-2', 2);
INSERT INTO `arch_frame` VALUES (226, 1, 4, 208, '右2结', 'XKN测试架体-1渠-5猎-右2结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 23, '001040302', 3, 'XKN测试架体-1-1-2-右2-3', 2);
INSERT INTO `arch_frame` VALUES (227, 1, 4, 208, '右2结', 'XKN测试架体-1渠-5猎-右2结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 24, '001040403', 4, 'XKN测试架体-1-1-2-右2-4', 2);
INSERT INTO `arch_frame` VALUES (228, 1, 4, 208, '右2结', 'XKN测试架体-1渠-5猎-右2结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 25, '001040504', 5, 'XKN测试架体-1-1-2-右2-5', 2);
INSERT INTO `arch_frame` VALUES (229, 1, 4, 208, '左3结', 'XKN测试架体-1渠-5猎-左3结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 31, '001040100', 1, 'XKN测试架体-1-1-2-左3-1', 3);
INSERT INTO `arch_frame` VALUES (230, 1, 4, 208, '左3结', 'XKN测试架体-1渠-5猎-左3结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 32, '001040201', 2, 'XKN测试架体-1-1-2-左3-2', 3);
INSERT INTO `arch_frame` VALUES (231, 1, 4, 208, '左3结', 'XKN测试架体-1渠-5猎-左3结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 33, '001040302', 3, 'XKN测试架体-1-1-2-左3-3', 3);
INSERT INTO `arch_frame` VALUES (232, 1, 4, 208, '左3结', 'XKN测试架体-1渠-5猎-左3结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 34, '001040403', 4, 'XKN测试架体-1-1-2-左3-4', 3);
INSERT INTO `arch_frame` VALUES (233, 1, 4, 208, '左3结', 'XKN测试架体-1渠-5猎-左3结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 35, '001040504', 5, 'XKN测试架体-1-1-2-左3-5', 3);
INSERT INTO `arch_frame` VALUES (234, 1, 4, 208, '右3结', 'XKN测试架体-1渠-5猎-右3结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 31, '001040100', 1, 'XKN测试架体-1-1-2-右3-1', 3);
INSERT INTO `arch_frame` VALUES (235, 1, 4, 208, '右3结', 'XKN测试架体-1渠-5猎-右3结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 32, '001040201', 2, 'XKN测试架体-1-1-2-右3-2', 3);
INSERT INTO `arch_frame` VALUES (236, 1, 4, 208, '右3结', 'XKN测试架体-1渠-5猎-右3结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 33, '001040302', 3, 'XKN测试架体-1-1-2-右3-3', 3);
INSERT INTO `arch_frame` VALUES (237, 1, 4, 208, '右3结', 'XKN测试架体-1渠-5猎-右3结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 34, '001040403', 4, 'XKN测试架体-1-1-2-右3-4', 3);
INSERT INTO `arch_frame` VALUES (238, 1, 4, 208, '右3结', 'XKN测试架体-1渠-5猎-右3结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 35, '001040504', 5, 'XKN测试架体-1-1-2-右3-5', 3);
INSERT INTO `arch_frame` VALUES (239, 1, 4, 208, '左4结', 'XKN测试架体-1渠-5猎-左4结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 41, '001040100', 1, 'XKN测试架体-1-1-2-左4-1', 4);
INSERT INTO `arch_frame` VALUES (240, 1, 4, 208, '左4结', 'XKN测试架体-1渠-5猎-左4结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 42, '001040201', 2, 'XKN测试架体-1-1-2-左4-2', 4);
INSERT INTO `arch_frame` VALUES (241, 1, 4, 208, '左4结', 'XKN测试架体-1渠-5猎-左4结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 43, '001040302', 3, 'XKN测试架体-1-1-2-左4-3', 4);
INSERT INTO `arch_frame` VALUES (242, 1, 4, 208, '左4结', 'XKN测试架体-1渠-5猎-左4结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 44, '001040403', 4, 'XKN测试架体-1-1-2-左4-4', 4);
INSERT INTO `arch_frame` VALUES (243, 1, 4, 208, '左4结', 'XKN测试架体-1渠-5猎-左4结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 45, '001040504', 5, 'XKN测试架体-1-1-2-左4-5', 4);
INSERT INTO `arch_frame` VALUES (244, 1, 4, 208, '右4结', 'XKN测试架体-1渠-5猎-右4结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 41, '001040100', 1, 'XKN测试架体-1-1-2-右4-1', 4);
INSERT INTO `arch_frame` VALUES (245, 1, 4, 208, '右4结', 'XKN测试架体-1渠-5猎-右4结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 42, '001040201', 2, 'XKN测试架体-1-1-2-右4-2', 4);
INSERT INTO `arch_frame` VALUES (246, 1, 4, 208, '右4结', 'XKN测试架体-1渠-5猎-右4结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 43, '001040302', 3, 'XKN测试架体-1-1-2-右4-3', 4);
INSERT INTO `arch_frame` VALUES (247, 1, 4, 208, '右4结', 'XKN测试架体-1渠-5猎-右4结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 44, '001040403', 4, 'XKN测试架体-1-1-2-右4-4', 4);
INSERT INTO `arch_frame` VALUES (248, 1, 4, 208, '右4结', 'XKN测试架体-1渠-5猎-右4结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 45, '001040504', 5, 'XKN测试架体-1-1-2-右4-5', 4);
INSERT INTO `arch_frame` VALUES (249, 1, 4, 208, '左5结', 'XKN测试架体-1渠-5猎-左5结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 51, '001040100', 1, 'XKN测试架体-1-1-2-左5-1', 5);
INSERT INTO `arch_frame` VALUES (250, 1, 4, 208, '左5结', 'XKN测试架体-1渠-5猎-左5结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 52, '001040201', 2, 'XKN测试架体-1-1-2-左5-2', 5);
INSERT INTO `arch_frame` VALUES (251, 1, 4, 208, '左5结', 'XKN测试架体-1渠-5猎-左5结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 53, '001040302', 3, 'XKN测试架体-1-1-2-左5-3', 5);
INSERT INTO `arch_frame` VALUES (252, 1, 4, 208, '左5结', 'XKN测试架体-1渠-5猎-左5结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 54, '001040403', 4, 'XKN测试架体-1-1-2-左5-4', 5);
INSERT INTO `arch_frame` VALUES (253, 1, 4, 208, '左5结', 'XKN测试架体-1渠-5猎-左5结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 0, NULL, 0, 55, '001040504', 5, 'XKN测试架体-1-1-2-左5-5', 5);
INSERT INTO `arch_frame` VALUES (254, 1, 4, 208, '右5结', 'XKN测试架体-1渠-5猎-右5结-1驓', '1驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 51, '001040100', 1, 'XKN测试架体-1-1-2-右5-1', 5);
INSERT INTO `arch_frame` VALUES (255, 1, 4, 208, '右5结', 'XKN测试架体-1渠-5猎-右5结-2驓', '2驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 52, '001040201', 2, 'XKN测试架体-1-1-2-右5-2', 5);
INSERT INTO `arch_frame` VALUES (256, 1, 4, 208, '右5结', 'XKN测试架体-1渠-5猎-右5结-3驓', '3驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 53, '001040302', 3, 'XKN测试架体-1-1-2-右5-3', 5);
INSERT INTO `arch_frame` VALUES (257, 1, 4, 208, '右5结', 'XKN测试架体-1渠-5猎-右5结-4驓', '4驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 54, '001040403', 4, 'XKN测试架体-1-1-2-右5-4', 5);
INSERT INTO `arch_frame` VALUES (258, 1, 4, 208, '右5结', 'XKN测试架体-1渠-5猎-右5结-5驓', '5驓', 5, '2024-12-13 15:38:52', '2024-12-13 15:41:08', 0, 0, NULL, 0, 1, NULL, 0, 55, '001040504', 5, 'XKN测试架体-1-1-2-右5-5', 5);
INSERT INTO `arch_frame` VALUES (259, 1, 2, 2, '2渠', 'XKN测试架体-2渠', NULL, NULL, '2024-12-13 15:38:53', '2024-12-13 15:41:08', 1, 0, NULL, 0, 2, NULL, 0, 2, NULL, NULL, 'XKN测试架体-1-2', 2);

-- ----------------------------
-- Table structure for arch_frame_control
-- ----------------------------
DROP TABLE IF EXISTS `arch_frame_control`;
CREATE TABLE `arch_frame_control`  (
  `FRAME_ID` int NULL DEFAULT NULL,
  `SCRAM_FLAG` tinyint NULL DEFAULT 0,
  `SOUND_FLAG` tinyint NULL DEFAULT 0,
  `LOCK_FLAG` tinyint NULL DEFAULT 0,
  `VENTILATE_FLAG` tinyint NULL DEFAULT 0,
  `OVERLOAD_VENTILATE_FLAG` tinyint NULL DEFAULT 0,
  `ALARM_FLAG` tinyint NULL DEFAULT 0,
  `ETH_IP` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ETH_PORT` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `CLOSE_FLAG` tinyint NULL DEFAULT NULL,
  `TEMP_UPLOAD_INTERVAL` int NULL DEFAULT NULL,
  `MAX_TEMP` int NULL DEFAULT NULL,
  `MAX_HUMIDITY` int NULL DEFAULT NULL,
  `BILLBOARD_TYPE` int NULL DEFAULT NULL,
  `AUTO_CLOSE_TIME` int NULL DEFAULT NULL,
  `OPEN_COMPENSATE` int NULL DEFAULT NULL,
  `MAX_RUN_TIME` int NULL DEFAULT NULL,
  `NORMAL_BRIGHTNESS` int NULL DEFAULT NULL,
  `IDLE_BRIGHTNESS` int NULL DEFAULT NULL,
  `MAX_PROTECT_DISTANCE` int NULL DEFAULT NULL,
  `ID` int NOT NULL AUTO_INCREMENT,
  `BACKLIGHT_TIME` int NULL DEFAULT NULL,
  `AREA_ID` int NULL DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `UNIQUE_FRAME`(`FRAME_ID` ASC, `AREA_ID` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '架体控制表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_frame_control
-- ----------------------------

-- ----------------------------
-- Table structure for arch_frame_data
-- ----------------------------
DROP TABLE IF EXISTS `arch_frame_data`;
CREATE TABLE `arch_frame_data`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `FRAME_ID` int NULL DEFAULT NULL,
  `TABLE_ID` int NULL DEFAULT NULL,
  `BOX_CODE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DATA_ID` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690845334500`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '架体数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_frame_data
-- ----------------------------
INSERT INTO `arch_frame_data` VALUES (1, 210, 3, '1231', 1, '2024-12-13 17:48:01', '2024-12-13 17:48:01');

-- ----------------------------
-- Table structure for arch_frame_room_setting
-- ----------------------------
DROP TABLE IF EXISTS `arch_frame_room_setting`;
CREATE TABLE `arch_frame_room_setting`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `FRAME_ID` int NOT NULL,
  `POSITION` tinyint NOT NULL DEFAULT 0,
  `AREA` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `COLS` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `STOREY` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `KNOB` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `CREATE_TIME` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` datetime NULL DEFAULT NULL,
  `NAME` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '库房设置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_frame_room_setting
-- ----------------------------
INSERT INTO `arch_frame_room_setting` VALUES (1, 1, 1, '渠', '猎', '驓', '结', '2024-12-13 15:37:38', '2024-12-13 15:37:40', 'XKN测试架体');

-- ----------------------------
-- Table structure for arch_frame_setting
-- ----------------------------
DROP TABLE IF EXISTS `arch_frame_setting`;
CREATE TABLE `arch_frame_setting`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `COLUMNS` int NOT NULL DEFAULT 0,
  `NODE` int NOT NULL DEFAULT 0,
  `ORDER_TYPE` int NOT NULL DEFAULT 0,
  `NUM` int NOT NULL DEFAULT 0,
  `USER_ID` int NOT NULL,
  `CREATE_TIME` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT NULL,
  `LAYER` int NULL DEFAULT 0,
  `FACE_TYPE` int NULL DEFAULT NULL,
  `LEFT_NAME` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RIGHT_NAME` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NODE_ORDER` tinyint NULL DEFAULT NULL,
  `STOREY_NAME_ORDER` tinyint NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `userId00001`(`USER_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 157 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_frame_setting
-- ----------------------------
INSERT INTO `arch_frame_setting` VALUES (156, 5, 5, 0, 5, 2, '2024-12-13 15:38:56', '2024-12-13 15:40:30', 5, 0, '左', '右', 1, 1);

-- ----------------------------
-- Table structure for arch_group_role
-- ----------------------------
DROP TABLE IF EXISTS `arch_group_role`;
CREATE TABLE `arch_group_role`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `GROUP_ID` int NULL DEFAULT NULL,
  `ROLE_ID` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT NULL,
  `UPDATE_TIME` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690806548700`(`ID` ASC) USING BTREE,
  UNIQUE INDEX `GROUPROLE`(`GROUP_ID` ASC, `ROLE_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '小组权限' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_group_role
-- ----------------------------
INSERT INTO `arch_group_role` VALUES (5, 10, 1, '2022-08-02 10:04:30', '2022-08-02 10:04:30');
INSERT INTO `arch_group_role` VALUES (6, 5, 1, '2022-08-03 20:10:17', '2022-08-03 20:10:17');
INSERT INTO `arch_group_role` VALUES (7, 22, 17, '2022-08-05 19:11:16', '2022-08-05 19:11:16');
INSERT INTO `arch_group_role` VALUES (8, 22, 1, '2022-08-05 19:11:28', '2022-08-05 19:11:28');
INSERT INTO `arch_group_role` VALUES (9, 32, 18, '2022-08-11 11:32:37', '2022-08-11 11:32:37');
INSERT INTO `arch_group_role` VALUES (10, 7, 18, '2022-08-30 16:28:23', '2022-08-30 16:28:23');
INSERT INTO `arch_group_role` VALUES (11, 7, 14, '2022-08-30 16:28:23', '2022-08-30 16:28:23');
INSERT INTO `arch_group_role` VALUES (13, 34, 10, '2022-11-21 15:44:58', '2022-11-21 15:44:58');
INSERT INTO `arch_group_role` VALUES (14, 39, 72, '2023-06-16 09:36:31', '2023-06-16 09:36:31');
INSERT INTO `arch_group_role` VALUES (22, 43, 1, '2023-07-13 16:37:41', '2023-07-13 16:37:41');
INSERT INTO `arch_group_role` VALUES (23, 42, 78, '2023-07-19 10:24:15', '2023-07-19 10:24:15');
INSERT INTO `arch_group_role` VALUES (24, 41, 77, '2024-12-13 15:04:31', '2024-12-13 15:04:31');
INSERT INTO `arch_group_role` VALUES (25, 43, 17, '2024-12-13 15:18:03', '2024-12-13 15:18:03');

-- ----------------------------
-- Table structure for arch_hardware_task
-- ----------------------------
DROP TABLE IF EXISTS `arch_hardware_task`;
CREATE TABLE `arch_hardware_task`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TASK_NUMBER` int NULL DEFAULT NULL,
  `TABLE_ID` int NULL DEFAULT NULL,
  `DATA_ID` int NULL DEFAULT NULL,
  `TASK_DESC` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `STATUS` int NULL DEFAULT 0,
  `TASK_TIMESTAMP` bigint NULL DEFAULT NULL,
  `CREATE_TIME` datetime NULL DEFAULT NULL,
  `UPDATE_TIME` datetime NULL DEFAULT NULL,
  `ROW_ID` int NULL DEFAULT NULL,
  `TASK_DESC2` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_hardware_task
-- ----------------------------
INSERT INTO `arch_hardware_task` VALUES (1, 1, 3, 1, '123 123', 0, 1734083713862, '2024-12-13 17:55:14', NULL, 1, '123 123');
INSERT INTO `arch_hardware_task` VALUES (2, 2, 3, 1, '123 123', 0, 1734083725976, '2024-12-13 17:55:26', NULL, 1, '123 123');
INSERT INTO `arch_hardware_task` VALUES (3, 3, 3, 1, ' 123', 0, 1734083757992, '2024-12-13 17:55:58', NULL, 1, ' 123');
INSERT INTO `arch_hardware_task` VALUES (4, 4, 3, 1, '123 123', 0, 1734083761667, '2024-12-13 17:56:02', NULL, 1, '123 123');
INSERT INTO `arch_hardware_task` VALUES (5, 5, 3, 1, '123 ', 0, 1734083765074, '2024-12-13 17:56:05', NULL, 1, '123 ');
INSERT INTO `arch_hardware_task` VALUES (6, 6, 3, 1, ' ', 0, 1734083769680, '2024-12-13 17:56:10', NULL, 1, ' ');
INSERT INTO `arch_hardware_task` VALUES (7, 7, 3, 1, ' ', 0, 1734083851968, '2024-12-13 17:57:32', NULL, 1, ' ');
INSERT INTO `arch_hardware_task` VALUES (8, 8, 3, 1, ' ', 0, 1734083861301, '2024-12-13 17:57:41', NULL, 1, ' ');
INSERT INTO `arch_hardware_task` VALUES (9, 9, 3, 1, '123 123', 0, 1734087172465, '2024-12-13 18:52:52', NULL, 1, '123 123');

-- ----------------------------
-- Table structure for arch_humiture
-- ----------------------------
DROP TABLE IF EXISTS `arch_humiture`;
CREATE TABLE `arch_humiture`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TEMPERATURE` int NULL DEFAULT NULL,
  `HUMIDITY` int NULL DEFAULT NULL,
  `FRAME_ID` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690757871700`(`ID` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '温湿度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_humiture
-- ----------------------------

-- ----------------------------
-- Table structure for arch_lend_record
-- ----------------------------
DROP TABLE IF EXISTS `arch_lend_record`;
CREATE TABLE `arch_lend_record`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `BROWSER_ID` int NULL DEFAULT NULL,
  `TABLE_ID` int NULL DEFAULT NULL,
  `DATA_IDS` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `BROWSING_TIME` timestamp NULL DEFAULT NULL,
  `BROWSING_REASON` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `RETURN_TIME` timestamp NULL DEFAULT NULL,
  `RETURN_PERSON` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `BROWSING_EXPIRE` int NULL DEFAULT NULL,
  `STATUS` tinyint NULL DEFAULT 0,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `NAME` varchar(65) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `SN` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690669523500`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '外借记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_lend_record
-- ----------------------------
INSERT INTO `arch_lend_record` VALUES (1, 46, 3, '1', '2024-12-13 17:59:28', '111', '2024-12-13 18:00:12', '1', 1, 1, '2024-12-13 17:59:26', '2024-12-13 17:59:26', '123', '123');

-- ----------------------------
-- Table structure for arch_log
-- ----------------------------
DROP TABLE IF EXISTS `arch_log`;
CREATE TABLE `arch_log`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `USER_ID` int NULL DEFAULT NULL,
  `NUMBER` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTENT` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `POSTION_CHANGE` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690613833800`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 138 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_log
-- ----------------------------
INSERT INTO `arch_log` VALUES (1, 48, 'hj', '修改用户信息', '用户ID:73,账号admin', '2024-12-13 14:52:35', '2024-12-13 14:52:35');
INSERT INTO `arch_log` VALUES (2, 48, 'hj', '删除用户组', '组ID:23', '2024-12-13 14:56:06', '2024-12-13 14:56:06');
INSERT INTO `arch_log` VALUES (3, 48, 'hj', '删除用户组', '组ID:25', '2024-12-13 14:56:10', '2024-12-13 14:56:10');
INSERT INTO `arch_log` VALUES (4, 48, 'hj', '删除用户组', '组ID:26', '2024-12-13 14:56:14', '2024-12-13 14:56:14');
INSERT INTO `arch_log` VALUES (5, 48, 'hj', '删除用户组', '组ID:27', '2024-12-13 14:56:22', '2024-12-13 14:56:22');
INSERT INTO `arch_log` VALUES (6, 48, 'hj', '删除用户组', '组ID:32', '2024-12-13 14:56:26', '2024-12-13 14:56:26');
INSERT INTO `arch_log` VALUES (7, 48, 'hj', '删除用户组', '组ID:33', '2024-12-13 14:56:29', '2024-12-13 14:56:29');
INSERT INTO `arch_log` VALUES (8, 48, 'hj', '删除用户组', '组ID:34', '2024-12-13 14:56:35', '2024-12-13 14:56:35');
INSERT INTO `arch_log` VALUES (9, 48, 'hj', '删除用户组', '组ID:35', '2024-12-13 14:56:41', '2024-12-13 14:56:41');
INSERT INTO `arch_log` VALUES (10, 48, 'hj', '删除用户组', '组ID:36', '2024-12-13 14:56:44', '2024-12-13 14:56:44');
INSERT INTO `arch_log` VALUES (11, 48, 'hj', '删除用户组', '组ID:40', '2024-12-13 14:57:03', '2024-12-13 14:57:03');
INSERT INTO `arch_log` VALUES (12, 48, 'hj', '删除用户组', '组ID:42', '2024-12-13 14:57:07', '2024-12-13 14:57:07');
INSERT INTO `arch_log` VALUES (13, 48, 'hj', '删除用户组', '组ID:39', '2024-12-13 14:57:11', '2024-12-13 14:57:11');
INSERT INTO `arch_log` VALUES (14, 48, 'hj', '删除用户组', '组ID:38', '2024-12-13 14:57:15', '2024-12-13 14:57:15');
INSERT INTO `arch_log` VALUES (15, 48, 'hj', '删除用户组', '组ID:12', '2024-12-13 14:57:19', '2024-12-13 14:57:19');
INSERT INTO `arch_log` VALUES (16, 48, 'hj', '删除用户组', '组ID:11', '2024-12-13 14:57:22', '2024-12-13 14:57:22');
INSERT INTO `arch_log` VALUES (17, 48, 'hj', '删除用户组', '组ID:10', '2024-12-13 14:57:25', '2024-12-13 14:57:25');
INSERT INTO `arch_log` VALUES (18, 48, 'hj', '删除用户组', '组ID:8', '2024-12-13 14:57:29', '2024-12-13 14:57:29');
INSERT INTO `arch_log` VALUES (19, 48, 'hj', '删除用户组', '组ID:7', '2024-12-13 14:57:32', '2024-12-13 14:57:32');
INSERT INTO `arch_log` VALUES (20, 48, 'hj', '删除用户组', '组ID:6', '2024-12-13 14:57:35', '2024-12-13 14:57:35');
INSERT INTO `arch_log` VALUES (21, 48, 'hj', '删除用户', '用户ID:77', '2024-12-13 14:57:42', '2024-12-13 14:57:42');
INSERT INTO `arch_log` VALUES (22, 48, 'hj', '保存用户组', NULL, '2024-12-13 14:58:13', '2024-12-13 14:58:13');
INSERT INTO `arch_log` VALUES (23, 48, 'hj', '保存用户角色', NULL, '2024-12-13 14:58:14', '2024-12-13 14:58:14');
INSERT INTO `arch_log` VALUES (24, 48, 'hj', '删除角色', '角色ID:75', '2024-12-13 14:59:06', '2024-12-13 14:59:06');
INSERT INTO `arch_log` VALUES (25, 48, 'hj', '删除角色', '角色ID:74', '2024-12-13 14:59:10', '2024-12-13 14:59:10');
INSERT INTO `arch_log` VALUES (26, 48, 'hj', '删除角色', '角色ID:73', '2024-12-13 14:59:14', '2024-12-13 14:59:14');
INSERT INTO `arch_log` VALUES (27, 48, 'hj', '删除角色', '角色ID:72', '2024-12-13 14:59:19', '2024-12-13 14:59:19');
INSERT INTO `arch_log` VALUES (28, 48, 'hj', '删除角色', '角色ID:71', '2024-12-13 14:59:22', '2024-12-13 14:59:22');
INSERT INTO `arch_log` VALUES (29, 48, 'hj', '删除角色', '角色ID:69', '2024-12-13 14:59:39', '2024-12-13 14:59:39');
INSERT INTO `arch_log` VALUES (30, 48, 'hj', '删除角色', '角色ID:68', '2024-12-13 14:59:43', '2024-12-13 14:59:43');
INSERT INTO `arch_log` VALUES (31, 48, 'hj', '删除角色', '角色ID:67', '2024-12-13 14:59:47', '2024-12-13 14:59:47');
INSERT INTO `arch_log` VALUES (32, 48, 'hj', '删除角色', '角色ID:66', '2024-12-13 14:59:50', '2024-12-13 14:59:50');
INSERT INTO `arch_log` VALUES (33, 48, 'hj', '删除角色', '角色ID:64', '2024-12-13 14:59:54', '2024-12-13 14:59:54');
INSERT INTO `arch_log` VALUES (34, 48, 'hj', '删除角色', '角色ID:63', '2024-12-13 14:59:58', '2024-12-13 14:59:58');
INSERT INTO `arch_log` VALUES (35, 48, 'hj', '删除角色', '角色ID:62', '2024-12-13 15:00:21', '2024-12-13 15:00:21');
INSERT INTO `arch_log` VALUES (36, 48, 'hj', '删除角色', '角色ID:61', '2024-12-13 15:00:28', '2024-12-13 15:00:28');
INSERT INTO `arch_log` VALUES (37, 48, 'hj', '删除角色', '角色ID:60', '2024-12-13 15:00:32', '2024-12-13 15:00:32');
INSERT INTO `arch_log` VALUES (38, 48, 'hj', '删除角色', '角色ID:52', '2024-12-13 15:00:36', '2024-12-13 15:00:36');
INSERT INTO `arch_log` VALUES (39, 48, 'hj', '删除角色', '角色ID:54', '2024-12-13 15:00:39', '2024-12-13 15:00:39');
INSERT INTO `arch_log` VALUES (40, 48, 'hj', '删除角色', '角色ID:53', '2024-12-13 15:00:45', '2024-12-13 15:00:45');
INSERT INTO `arch_log` VALUES (41, 48, 'hj', '删除角色', '角色ID:55', '2024-12-13 15:00:52', '2024-12-13 15:00:52');
INSERT INTO `arch_log` VALUES (42, 48, 'hj', '删除角色', '角色ID:47', '2024-12-13 15:00:56', '2024-12-13 15:00:56');
INSERT INTO `arch_log` VALUES (43, 48, 'hj', '删除角色', '角色ID:48', '2024-12-13 15:00:59', '2024-12-13 15:00:59');
INSERT INTO `arch_log` VALUES (44, 48, 'hj', '删除角色', '角色ID:49', '2024-12-13 15:01:03', '2024-12-13 15:01:03');
INSERT INTO `arch_log` VALUES (45, 48, 'hj', '删除角色', '角色ID:43', '2024-12-13 15:01:06', '2024-12-13 15:01:06');
INSERT INTO `arch_log` VALUES (46, 48, 'hj', '删除角色', '角色ID:51', '2024-12-13 15:01:10', '2024-12-13 15:01:10');
INSERT INTO `arch_log` VALUES (47, 48, 'hj', '删除角色', '角色ID:46', '2024-12-13 15:01:15', '2024-12-13 15:01:15');
INSERT INTO `arch_log` VALUES (48, 48, 'hj', '删除角色', '角色ID:45', '2024-12-13 15:01:18', '2024-12-13 15:01:18');
INSERT INTO `arch_log` VALUES (49, 48, 'hj', '删除角色', '角色ID:42', '2024-12-13 15:01:21', '2024-12-13 15:01:21');
INSERT INTO `arch_log` VALUES (50, 48, 'hj', '删除角色', '角色ID:44', '2024-12-13 15:01:28', '2024-12-13 15:01:28');
INSERT INTO `arch_log` VALUES (51, 48, 'hj', '删除角色', '角色ID:40', '2024-12-13 15:01:33', '2024-12-13 15:01:33');
INSERT INTO `arch_log` VALUES (52, 48, 'hj', '删除角色', '角色ID:41', '2024-12-13 15:01:37', '2024-12-13 15:01:37');
INSERT INTO `arch_log` VALUES (53, 48, 'hj', '删除角色', '角色ID:39', '2024-12-13 15:01:40', '2024-12-13 15:01:40');
INSERT INTO `arch_log` VALUES (54, 48, 'hj', '删除角色', '角色ID:38', '2024-12-13 15:01:45', '2024-12-13 15:01:45');
INSERT INTO `arch_log` VALUES (55, 48, 'hj', '删除角色', '角色ID:37', '2024-12-13 15:01:49', '2024-12-13 15:01:49');
INSERT INTO `arch_log` VALUES (56, 48, 'hj', '删除角色', '角色ID:36', '2024-12-13 15:01:55', '2024-12-13 15:01:55');
INSERT INTO `arch_log` VALUES (57, 48, 'hj', '删除角色', '角色ID:34', '2024-12-13 15:01:59', '2024-12-13 15:01:59');
INSERT INTO `arch_log` VALUES (58, 48, 'hj', '删除角色', '角色ID:35', '2024-12-13 15:02:02', '2024-12-13 15:02:02');
INSERT INTO `arch_log` VALUES (59, 48, 'hj', '删除角色', '角色ID:33', '2024-12-13 15:02:06', '2024-12-13 15:02:06');
INSERT INTO `arch_log` VALUES (60, 48, 'hj', '删除角色', '角色ID:32', '2024-12-13 15:02:09', '2024-12-13 15:02:09');
INSERT INTO `arch_log` VALUES (61, 48, 'hj', '删除角色', '角色ID:31', '2024-12-13 15:02:13', '2024-12-13 15:02:13');
INSERT INTO `arch_log` VALUES (62, 48, 'hj', '删除角色', '角色ID:30', '2024-12-13 15:02:17', '2024-12-13 15:02:17');
INSERT INTO `arch_log` VALUES (63, 48, 'hj', '删除角色', '角色ID:29', '2024-12-13 15:02:21', '2024-12-13 15:02:21');
INSERT INTO `arch_log` VALUES (64, 48, 'hj', '删除角色', '角色ID:28', '2024-12-13 15:02:27', '2024-12-13 15:02:27');
INSERT INTO `arch_log` VALUES (65, 48, 'hj', '删除角色', '角色ID:27', '2024-12-13 15:02:30', '2024-12-13 15:02:30');
INSERT INTO `arch_log` VALUES (66, 48, 'hj', '删除角色', '角色ID:26', '2024-12-13 15:02:34', '2024-12-13 15:02:34');
INSERT INTO `arch_log` VALUES (67, 48, 'hj', '删除角色', '角色ID:25', '2024-12-13 15:02:37', '2024-12-13 15:02:37');
INSERT INTO `arch_log` VALUES (68, 48, 'hj', '删除角色', '角色ID:24', '2024-12-13 15:02:42', '2024-12-13 15:02:42');
INSERT INTO `arch_log` VALUES (69, 48, 'hj', '删除角色', '角色ID:23', '2024-12-13 15:02:46', '2024-12-13 15:02:46');
INSERT INTO `arch_log` VALUES (70, 48, 'hj', '删除角色', '角色ID:22', '2024-12-13 15:02:50', '2024-12-13 15:02:50');
INSERT INTO `arch_log` VALUES (71, 48, 'hj', '删除角色', '角色ID:21', '2024-12-13 15:02:54', '2024-12-13 15:02:54');
INSERT INTO `arch_log` VALUES (72, 48, 'hj', '删除角色', '角色ID:20', '2024-12-13 15:02:58', '2024-12-13 15:02:58');
INSERT INTO `arch_log` VALUES (73, 48, 'hj', '删除角色', '角色ID:19', '2024-12-13 15:03:04', '2024-12-13 15:03:04');
INSERT INTO `arch_log` VALUES (74, 48, 'hj', '删除角色', '角色ID:18', '2024-12-13 15:03:10', '2024-12-13 15:03:10');
INSERT INTO `arch_log` VALUES (75, 48, 'hj', '删除角色', '角色ID:16', '2024-12-13 15:03:19', '2024-12-13 15:03:19');
INSERT INTO `arch_log` VALUES (76, 48, 'hj', '删除角色', '角色ID:15', '2024-12-13 15:03:27', '2024-12-13 15:03:27');
INSERT INTO `arch_log` VALUES (77, 48, 'hj', '删除角色', '角色ID:14', '2024-12-13 15:03:30', '2024-12-13 15:03:30');
INSERT INTO `arch_log` VALUES (78, 48, 'hj', '删除角色', '角色ID:13', '2024-12-13 15:03:36', '2024-12-13 15:03:36');
INSERT INTO `arch_log` VALUES (79, 48, 'hj', '删除角色', '角色ID:12', '2024-12-13 15:03:40', '2024-12-13 15:03:40');
INSERT INTO `arch_log` VALUES (80, 48, 'hj', '删除角色', '角色ID:10', '2024-12-13 15:03:44', '2024-12-13 15:03:44');
INSERT INTO `arch_log` VALUES (81, 48, 'hj', '删除角色', '角色ID:9', '2024-12-13 15:03:48', '2024-12-13 15:03:48');
INSERT INTO `arch_log` VALUES (82, 48, 'hj', '删除角色', '角色ID:7', '2024-12-13 15:03:51', '2024-12-13 15:03:51');
INSERT INTO `arch_log` VALUES (83, 48, 'hj', '删除角色', '角色ID:5', '2024-12-13 15:03:55', '2024-12-13 15:03:55');
INSERT INTO `arch_log` VALUES (84, 48, 'hj', '删除角色', '角色ID:3', '2024-12-13 15:03:59', '2024-12-13 15:03:59');
INSERT INTO `arch_log` VALUES (85, 48, 'hj', '删除角色', '角色ID:1', '2024-12-13 15:04:05', '2024-12-13 15:04:05');
INSERT INTO `arch_log` VALUES (86, 48, 'hj', '保存小组角色', '小组ID:41', '2024-12-13 15:04:31', '2024-12-13 15:04:31');
INSERT INTO `arch_log` VALUES (87, 48, 'hj', '添加角色', '角色名称:test', '2024-12-13 15:04:49', '2024-12-13 15:04:49');
INSERT INTO `arch_log` VALUES (88, 48, 'hj', '添加角色', '角色名称:test', '2024-12-13 15:04:58', '2024-12-13 15:04:58');
INSERT INTO `arch_log` VALUES (89, 48, 'hj', '添加角色', '角色名称:test', '2024-12-13 15:06:42', '2024-12-13 15:06:42');
INSERT INTO `arch_log` VALUES (90, 48, 'hj', '修改角色', '角色ID:ArchRole [Hash = -1000319855, id=79, name=test, describe=12, createTime=Fri Dec 13 15:06:42 CST 2024, updateTime=Fri Dec 13 15:06:42 CST 2024, serialVersionUID=1],角色名称:test', '2024-12-13 15:06:57', '2024-12-13 15:06:57');
INSERT INTO `arch_log` VALUES (91, 48, 'hj', '设置权限-角色权限保存', '角色ID:79', '2024-12-13 15:07:06', '2024-12-13 15:07:06');
INSERT INTO `arch_log` VALUES (92, 48, 'hj', '设置权限-角色权限保存', '角色ID:79', '2024-12-13 15:07:15', '2024-12-13 15:07:15');
INSERT INTO `arch_log` VALUES (93, 48, 'hj', '设置权限-角色权限保存', '角色ID:79', '2024-12-13 15:07:42', '2024-12-13 15:07:42');
INSERT INTO `arch_log` VALUES (94, 48, 'hj', '设置权限-角色权限保存', '角色ID:79', '2024-12-13 15:08:26', '2024-12-13 15:08:26');
INSERT INTO `arch_log` VALUES (95, 48, 'hj', '设置权限-角色权限保存', '角色ID:79', '2024-12-13 15:13:30', '2024-12-13 15:13:30');
INSERT INTO `arch_log` VALUES (96, 48, 'hj', '删除角色', '角色ID:79', '2024-12-13 15:15:01', '2024-12-13 15:15:01');
INSERT INTO `arch_log` VALUES (97, 48, 'hj', '添加用户组', '用户组：test', '2024-12-13 15:17:43', '2024-12-13 15:17:43');
INSERT INTO `arch_log` VALUES (98, 48, 'hj', '修改用户组', '用户组ID:43,用户组名称:test', '2024-12-13 15:17:49', '2024-12-13 15:17:49');
INSERT INTO `arch_log` VALUES (99, 48, 'hj', '保存小组角色', '小组ID:43', '2024-12-13 15:18:03', '2024-12-13 15:18:03');
INSERT INTO `arch_log` VALUES (100, 48, 'hj', '保存小组用户', '小组ID:43', '2024-12-13 15:18:17', '2024-12-13 15:18:17');
INSERT INTO `arch_log` VALUES (101, 48, 'hj', '删除用户组', '组ID:43', '2024-12-13 15:18:29', '2024-12-13 15:18:29');
INSERT INTO `arch_log` VALUES (102, 48, 'hj', '添加用户', '账号xkn', '2024-12-13 15:18:55', '2024-12-13 15:18:55');
INSERT INTO `arch_log` VALUES (103, 48, 'hj', '保存用户组', NULL, '2024-12-13 15:19:11', '2024-12-13 15:19:11');
INSERT INTO `arch_log` VALUES (104, 48, 'hj', '保存用户角色', NULL, '2024-12-13 15:19:11', '2024-12-13 15:19:11');
INSERT INTO `arch_log` VALUES (105, 48, 'hj', '修改用户信息', '用户ID:78,账号xkn', '2024-12-13 15:23:32', '2024-12-13 15:23:32');
INSERT INTO `arch_log` VALUES (106, 48, 'hj', '新建库', '库名称：测试架体', '2024-12-13 15:26:01', '2024-12-13 15:26:01');
INSERT INTO `arch_log` VALUES (107, 48, 'hj', '添加组', '库ID:1,库名称:XKN测试架体', '2024-12-13 15:38:56', '2024-12-13 15:38:56');
INSERT INTO `arch_log` VALUES (108, 48, 'hj', '更新库数据', '库ID:1', '2024-12-13 15:39:53', '2024-12-13 15:39:53');
INSERT INTO `arch_log` VALUES (109, 48, 'hj', '删除模板', '', '2024-12-13 16:59:04', '2024-12-13 16:59:04');
INSERT INTO `arch_log` VALUES (110, 48, 'hj', '新增模板', '', '2024-12-13 16:59:34', '2024-12-13 16:59:34');
INSERT INTO `arch_log` VALUES (111, 48, 'hj', '添加模板字段', '模板测试模板进行了修改', '2024-12-13 17:09:22', '2024-12-13 17:09:22');
INSERT INTO `arch_log` VALUES (112, 48, 'hj', '添加模板字段', '模板测试模板进行了修改', '2024-12-13 17:09:43', '2024-12-13 17:09:43');
INSERT INTO `arch_log` VALUES (113, 48, 'hj', '删除模板', '', '2024-12-13 17:09:54', '2024-12-13 17:09:54');
INSERT INTO `arch_log` VALUES (114, 48, 'hj', '新增模板', '', '2024-12-13 17:10:04', '2024-12-13 17:10:04');
INSERT INTO `arch_log` VALUES (115, 48, 'hj', '添加模板字段', '模板测试模板进行了修改', '2024-12-13 17:10:13', '2024-12-13 17:10:13');
INSERT INTO `arch_log` VALUES (116, 48, 'hj', '删除模板字段', '模板测试模板进行了修改', '2024-12-13 17:10:17', '2024-12-13 17:10:17');
INSERT INTO `arch_log` VALUES (117, 48, 'hj', '添加档案数据', '相关档案条码: 123', '2024-12-13 17:19:30', '2024-12-13 17:19:30');
INSERT INTO `arch_log` VALUES (118, 48, 'hj', '保存档案到指定架体位置', 'XKN测试架体-2渠-3猎-左1结-1驓', '2024-12-13 17:48:02', '2024-12-13 17:48:02');
INSERT INTO `arch_log` VALUES (119, 48, 'hj', '上下架', '', '2024-12-13 17:48:02', '2024-12-13 17:48:02');
INSERT INTO `arch_log` VALUES (120, 48, 'hj', '上下架', '', '2024-12-13 17:48:14', '2024-12-13 17:48:14');
INSERT INTO `arch_log` VALUES (121, 48, 'hj', '上下架', '', '2024-12-13 17:48:18', '2024-12-13 17:48:18');
INSERT INTO `arch_log` VALUES (122, 48, 'hj', '编辑档案数据', '相关档案条码: 123', '2024-12-13 17:50:21', '2024-12-13 17:50:21');
INSERT INTO `arch_log` VALUES (123, 48, 'hj', '编辑档案数据', '相关档案条码: 123', '2024-12-13 17:50:59', '2024-12-13 17:50:59');
INSERT INTO `arch_log` VALUES (124, 48, 'hj', '上下架', '', '2024-12-13 17:52:58', '2024-12-13 17:52:58');
INSERT INTO `arch_log` VALUES (125, 48, 'hj', '信息开架', '相关档案条码: 123', '2024-12-13 17:54:17', '2024-12-13 17:54:17');
INSERT INTO `arch_log` VALUES (126, 48, 'hj', '外借档案', '相关档案条码: 123', '2024-12-13 17:59:28', '2024-12-13 17:59:28');
INSERT INTO `arch_log` VALUES (127, 48, 'hj', '归还', '相关档案条码: 123', '2024-12-13 18:00:12', '2024-12-13 18:00:12');
INSERT INTO `arch_log` VALUES (128, 48, 'hj', '转移档案到指定架体', 'XKN测试架体-2渠-3猎-左1结-1驓', '2024-12-13 18:00:54', '2024-12-13 18:00:54');
INSERT INTO `arch_log` VALUES (129, 48, 'hj', '转移档案到指定架体', 'XKN测试架体-2渠-3猎-左1结-1驓', '2024-12-13 18:02:01', '2024-12-13 18:02:01');
INSERT INTO `arch_log` VALUES (130, 48, 'hj', '转移档案到指定架体', 'XKN测试架体-2渠-3猎-左1结-2驓', '2024-12-13 18:02:45', '2024-12-13 18:02:45');
INSERT INTO `arch_log` VALUES (131, 48, 'hj', '转移档案到指定架体', 'XKN测试架体-2渠-3猎-左1结-1驓', '2024-12-13 18:07:03', '2024-12-13 18:07:03');
INSERT INTO `arch_log` VALUES (132, 48, 'hj', '转移档案到指定架体', 'XKN测试架体-2渠-3猎-左1结-1驓', '2024-12-13 18:42:34', '2024-12-13 18:42:34');
INSERT INTO `arch_log` VALUES (133, 48, 'hj', '转移档案到指定架体', 'XKN测试架体-2渠-3猎-右2结-1驓', '2024-12-13 18:44:46', '2024-12-13 18:44:46');
INSERT INTO `arch_log` VALUES (134, 48, 'hj', '转移档案到指定架体', 'XKN测试架体-2渠-3猎-右1结-3驓', '2024-12-13 18:45:40', '2024-12-13 18:45:40');
INSERT INTO `arch_log` VALUES (135, 48, 'hj', '转移档案到指定架体', 'XKN测试架体-1渠-5猎-左1结-2驓', '2024-12-13 18:46:36', '2024-12-13 18:46:36');
INSERT INTO `arch_log` VALUES (136, 48, 'hj', '销毁档案数据', '相关档案条码: 123', '2024-12-13 18:53:20', '2024-12-13 18:53:20');
INSERT INTO `arch_log` VALUES (137, 48, 'hj', '恢复回收站数据', '相关档案条码: 123', '2024-12-13 19:00:58', '2024-12-13 19:00:58');

-- ----------------------------
-- Table structure for arch_open_control
-- ----------------------------
DROP TABLE IF EXISTS `arch_open_control`;
CREATE TABLE `arch_open_control`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ADD_FLAG` tinyint NULL DEFAULT NULL,
  `EDIT_FLAG` tinyint NULL DEFAULT NULL,
  `DELETE_FLAG` tinyint NULL DEFAULT NULL,
  `SHELF_FLAG` tinyint NULL DEFAULT NULL,
  `OUT_SHELF_FLAG` tinyint NULL DEFAULT NULL,
  `LEND_FLAG` tinyint NULL DEFAULT NULL,
  `RETURN_FLAG` tinyint NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690590012400`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '开放接口控制面板' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_open_control
-- ----------------------------
INSERT INTO `arch_open_control` VALUES (1, 1, 1, 1, 1, 1, 1, 1, NULL, '2022-08-31 16:32:55');

-- ----------------------------
-- Table structure for arch_open_frame_control
-- ----------------------------
DROP TABLE IF EXISTS `arch_open_frame_control`;
CREATE TABLE `arch_open_frame_control`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `OPEN_SHELF_FLAG` tinyint NULL DEFAULT NULL,
  `CLOSE_SHELF_FLAG` tinyint NULL DEFAULT NULL,
  `AIR_FLAG` tinyint NULL DEFAULT NULL,
  `STOP_FLAG` tinyint NULL DEFAULT NULL,
  `POSITION_FLAG` tinyint NULL DEFAULT NULL,
  `ANNOUNCE_FLAG` tinyint NULL DEFAULT NULL,
  `HUMITURE_SET_FLAG` tinyint NULL DEFAULT NULL,
  `PROTECT_FLAG` tinyint NULL DEFAULT NULL,
  `PROTECT_POWER` int NULL DEFAULT NULL,
  `SCHEDULE_FLAG` tinyint NULL DEFAULT NULL,
  `HUMITURE_ACQUIRE_FLAG` tinyint NULL DEFAULT NULL,
  `AIR_QUALITY_FLAG` tinyint NULL DEFAULT NULL,
  `SOUND_FLAG` tinyint NULL DEFAULT NULL,
  `SYSTEM_LOCK_FLAG` tinyint NULL DEFAULT NULL,
  `FLAG_SET_FLAG` tinyint NULL DEFAULT NULL,
  `POWER_CLOSE_FLAG` tinyint NULL DEFAULT NULL,
  `SPEED_FLAG` tinyint NULL DEFAULT NULL,
  `FLUSH_FLAG` tinyint NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690428939900`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '架体控制' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_open_frame_control
-- ----------------------------
INSERT INTO `arch_open_frame_control` VALUES (1, 1, 1, 1, 1, 1, 1, 1, 1, 20, 0, 1, 1, 1, 1, 1, 1, 1, 1, '2022-07-28 16:46:47', '2022-08-26 15:04:08');

-- ----------------------------
-- Table structure for arch_open_phone_control
-- ----------------------------
DROP TABLE IF EXISTS `arch_open_phone_control`;
CREATE TABLE `arch_open_phone_control`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ANDROID_FLAG` tinyint NULL DEFAULT NULL,
  `APPLE_FLAG` tinyint NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690403949200`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '手机端控制' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_open_phone_control
-- ----------------------------
INSERT INTO `arch_open_phone_control` VALUES (1, 1, 0, NULL, NULL);

-- ----------------------------
-- Table structure for arch_personalized
-- ----------------------------
DROP TABLE IF EXISTS `arch_personalized`;
CREATE TABLE `arch_personalized`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `USER_ID` int NULL DEFAULT NULL,
  `TABLE_ID` int NULL DEFAULT NULL,
  `TITLE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `WIDTH` int NULL DEFAULT NULL,
  `VISUAL_FLAG` tinyint NULL DEFAULT NULL,
  `QUERY_FLAG` tinyint NULL DEFAULT NULL,
  `FIXED` tinyint NULL DEFAULT NULL,
  `SORTER` tinyint NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690321661700`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '个性化配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_personalized
-- ----------------------------

-- ----------------------------
-- Table structure for arch_print
-- ----------------------------
DROP TABLE IF EXISTS `arch_print`;
CREATE TABLE `arch_print`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TEMPLATE` tinyint NOT NULL,
  `STYLE` tinyint NOT NULL,
  `LENGTH` int NULL DEFAULT 100,
  `WIDTH` int NULL DEFAULT 100,
  `TYPE` tinyint NULL DEFAULT 0,
  `CODE_TOP_SHIFT` int NULL DEFAULT 0,
  `CODE_LIFT_SHIFT` int NULL DEFAULT 0,
  `FONT_NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0',
  `ALIGNMENT` tinyint NULL DEFAULT 0,
  `FONT_SIZE` int NULL DEFAULT 0,
  `FONT_INTERVAL` int NULL DEFAULT 0,
  `FONT_TOP_SHIFT` int NULL DEFAULT 0,
  `FONT_LIFT_SHIFT` int NULL DEFAULT 0,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT NULL,
  `APPLY` tinyint NULL DEFAULT 1,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690268818502`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_print
-- ----------------------------
INSERT INTO `arch_print` VALUES (2, 0, 0, 40, 75, 0, 8, 36, '[0,1,2]', 0, 20, 2, 12, 5, '2023-08-11 17:41:29', '2024-12-13 17:14:31', 1);
INSERT INTO `arch_print` VALUES (3, 0, 1, 100, 75, 0, 4, 111, '[0,1]', 0, 20, 10, 10, 0, '2023-08-17 21:08:33', '2023-08-19 16:45:31', 0);
INSERT INTO `arch_print` VALUES (4, 1, 1, 50, 75, 1, 0, 112, '[0,1,2]', 0, 20, 5, 10, 0, '2023-08-19 12:17:20', '2024-12-13 17:14:44', 1);
INSERT INTO `arch_print` VALUES (7, 1, 0, 40, 75, 1, 0, 34, '[0,1]', 0, 16, 2, 10, 0, '2023-08-19 16:54:46', '2023-09-27 14:27:18', 0);

-- ----------------------------
-- Table structure for arch_recycle
-- ----------------------------
DROP TABLE IF EXISTS `arch_recycle`;
CREATE TABLE `arch_recycle`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TABLE_ID` int NULL DEFAULT NULL,
  `DATA_ID` int NULL DEFAULT NULL,
  `SN` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `FRAME_NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690268818500`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_recycle
-- ----------------------------

-- ----------------------------
-- Table structure for arch_role
-- ----------------------------
DROP TABLE IF EXISTS `arch_role`;
CREATE TABLE `arch_role`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NAME` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TYPE` tinyint NULL DEFAULT 0,
  `DESCRIBE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690220823400`(`ID` ASC) USING BTREE,
  INDEX `ROLE_NAME`(`NAME` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 80 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_role
-- ----------------------------
INSERT INTO `arch_role` VALUES (17, '开发者', 0, '开发者身份', '2022-08-05 19:10:24', '2022-08-05 19:10:34');
INSERT INTO `arch_role` VALUES (76, 'admin0704', 2, 'admin0704', '2023-07-04 11:00:21', '2023-07-04 11:00:21');
INSERT INTO `arch_role` VALUES (77, '管理员', 2, '测试所有权限', '2023-07-11 17:17:57', '2023-07-11 17:17:57');
INSERT INTO `arch_role` VALUES (78, '查阅人员', 1, '', '2023-07-13 08:19:23', '2023-07-13 08:19:23');

-- ----------------------------
-- Table structure for arch_role_fun_permission
-- ----------------------------
DROP TABLE IF EXISTS `arch_role_fun_permission`;
CREATE TABLE `arch_role_fun_permission`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ROLE_ID` int NULL DEFAULT NULL,
  `COMPONENT_ID` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690180662800`(`ID` ASC) USING BTREE,
  INDEX `COMPONENT_ID_ARFP`(`COMPONENT_ID` ASC) USING BTREE,
  INDEX `ROLE_ID_ARFP_2023`(`ROLE_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2494 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色功能权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_role_fun_permission
-- ----------------------------
INSERT INTO `arch_role_fun_permission` VALUES (3, 16, 85, '2022-08-09 11:30:25', '2022-08-09 11:30:25');
INSERT INTO `arch_role_fun_permission` VALUES (4, 16, 86, '2022-08-09 11:30:25', '2022-08-09 11:30:25');
INSERT INTO `arch_role_fun_permission` VALUES (5, 16, 87, '2022-08-09 11:30:25', '2022-08-09 11:30:25');
INSERT INTO `arch_role_fun_permission` VALUES (6, 16, 88, '2022-08-09 11:30:25', '2022-08-09 11:30:25');
INSERT INTO `arch_role_fun_permission` VALUES (7, 16, 89, '2022-08-09 11:30:25', '2022-08-09 11:30:25');
INSERT INTO `arch_role_fun_permission` VALUES (8, 16, 90, '2022-08-09 11:30:26', '2022-08-09 11:30:26');
INSERT INTO `arch_role_fun_permission` VALUES (9, 16, 91, '2022-08-09 11:30:26', '2022-08-09 11:30:26');
INSERT INTO `arch_role_fun_permission` VALUES (10, 16, 92, '2022-08-09 11:30:26', '2022-08-09 11:30:26');
INSERT INTO `arch_role_fun_permission` VALUES (11, 16, 93, '2022-08-09 11:30:26', '2022-08-09 11:30:26');
INSERT INTO `arch_role_fun_permission` VALUES (12, 16, 94, '2022-08-09 11:30:26', '2022-08-09 11:30:26');
INSERT INTO `arch_role_fun_permission` VALUES (13, 16, 95, '2022-08-09 11:30:26', '2022-08-09 11:30:26');
INSERT INTO `arch_role_fun_permission` VALUES (14, 16, 96, '2022-08-09 11:30:26', '2022-08-09 11:30:26');
INSERT INTO `arch_role_fun_permission` VALUES (15, 16, 97, '2022-08-09 11:30:26', '2022-08-09 11:30:26');
INSERT INTO `arch_role_fun_permission` VALUES (16, 16, 98, '2022-08-09 11:30:27', '2022-08-09 11:30:27');
INSERT INTO `arch_role_fun_permission` VALUES (17, 16, 99, '2022-08-09 11:30:27', '2022-08-09 11:30:27');
INSERT INTO `arch_role_fun_permission` VALUES (18, 16, 100, '2022-08-09 11:30:27', '2022-08-09 11:30:27');
INSERT INTO `arch_role_fun_permission` VALUES (19, 16, 101, '2022-08-09 11:30:27', '2022-08-09 11:30:27');
INSERT INTO `arch_role_fun_permission` VALUES (20, 16, 102, '2022-08-09 11:30:27', '2022-08-09 11:30:27');
INSERT INTO `arch_role_fun_permission` VALUES (21, 16, 103, '2022-08-09 11:30:27', '2022-08-09 11:30:27');
INSERT INTO `arch_role_fun_permission` VALUES (22, 16, 104, '2022-08-09 11:30:27', '2022-08-09 11:30:27');
INSERT INTO `arch_role_fun_permission` VALUES (23, 16, 105, '2022-08-09 11:30:27', '2022-08-09 11:30:27');
INSERT INTO `arch_role_fun_permission` VALUES (24, 16, 106, '2022-08-09 11:30:28', '2022-08-09 11:30:28');
INSERT INTO `arch_role_fun_permission` VALUES (25, 16, 107, '2022-08-09 11:30:28', '2022-08-09 11:30:28');
INSERT INTO `arch_role_fun_permission` VALUES (26, 16, 108, '2022-08-09 11:30:28', '2022-08-09 11:30:28');
INSERT INTO `arch_role_fun_permission` VALUES (27, 16, 109, '2022-08-09 11:30:28', '2022-08-09 11:30:28');
INSERT INTO `arch_role_fun_permission` VALUES (28, 16, 110, '2022-08-09 11:30:28', '2022-08-09 11:30:28');
INSERT INTO `arch_role_fun_permission` VALUES (29, 16, 111, '2022-08-09 11:30:28', '2022-08-09 11:30:28');
INSERT INTO `arch_role_fun_permission` VALUES (30, 16, 112, '2022-08-09 11:30:28', '2022-08-09 11:30:28');
INSERT INTO `arch_role_fun_permission` VALUES (31, 16, 113, '2022-08-09 11:30:28', '2022-08-09 11:30:28');
INSERT INTO `arch_role_fun_permission` VALUES (32, 16, 114, '2022-08-09 11:30:29', '2022-08-09 11:30:29');
INSERT INTO `arch_role_fun_permission` VALUES (33, 16, 115, '2022-08-09 11:30:29', '2022-08-09 11:30:29');
INSERT INTO `arch_role_fun_permission` VALUES (34, 16, 116, '2022-08-09 11:30:29', '2022-08-09 11:30:29');
INSERT INTO `arch_role_fun_permission` VALUES (35, 16, 117, '2022-08-09 11:30:29', '2022-08-09 11:30:29');
INSERT INTO `arch_role_fun_permission` VALUES (205, 5, 154, '2022-08-12 11:02:55', '2022-08-12 11:02:55');
INSERT INTO `arch_role_fun_permission` VALUES (206, 5, 153, '2022-08-12 11:02:55', '2022-08-12 11:02:55');
INSERT INTO `arch_role_fun_permission` VALUES (207, 5, 152, '2022-08-12 11:02:55', '2022-08-12 11:02:55');
INSERT INTO `arch_role_fun_permission` VALUES (208, 18, 85, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (209, 18, 86, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (210, 18, 87, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (211, 18, 88, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (212, 18, 89, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (213, 18, 90, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (214, 18, 91, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (215, 18, 92, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (216, 18, 93, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (217, 18, 94, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (218, 18, 95, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (219, 18, 96, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (220, 18, 97, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (221, 18, 98, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (222, 18, 99, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (223, 18, 100, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (224, 18, 101, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (225, 18, 102, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (226, 18, 103, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (227, 18, 104, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (228, 18, 105, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (229, 18, 106, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (230, 18, 107, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (231, 18, 108, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (232, 18, 109, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (233, 18, 110, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (234, 18, 111, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (235, 18, 112, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (236, 18, 113, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (237, 18, 114, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (238, 18, 115, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (239, 18, 116, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (240, 18, 117, '2022-08-12 11:15:06', '2022-08-12 11:15:06');
INSERT INTO `arch_role_fun_permission` VALUES (302, 7, 85, '2022-11-21 15:26:20', '2022-11-21 15:26:20');
INSERT INTO `arch_role_fun_permission` VALUES (303, 7, 86, '2022-11-21 15:26:47', '2022-11-21 15:26:47');
INSERT INTO `arch_role_fun_permission` VALUES (304, 7, 89, '2022-11-21 15:26:47', '2022-11-21 15:26:47');
INSERT INTO `arch_role_fun_permission` VALUES (305, 7, 91, '2022-11-21 15:29:30', '2022-11-21 15:29:30');
INSERT INTO `arch_role_fun_permission` VALUES (306, 7, 103, '2022-11-21 15:29:30', '2022-11-21 15:29:30');
INSERT INTO `arch_role_fun_permission` VALUES (307, 7, 105, '2022-11-21 15:29:30', '2022-11-21 15:29:30');
INSERT INTO `arch_role_fun_permission` VALUES (308, 7, 108, '2022-11-21 15:29:30', '2022-11-21 15:29:30');
INSERT INTO `arch_role_fun_permission` VALUES (309, 7, 112, '2022-11-21 15:29:30', '2022-11-21 15:29:30');
INSERT INTO `arch_role_fun_permission` VALUES (310, 7, 115, '2022-11-21 15:29:30', '2022-11-21 15:29:30');
INSERT INTO `arch_role_fun_permission` VALUES (311, 7, 116, '2022-11-21 15:29:30', '2022-11-21 15:29:30');
INSERT INTO `arch_role_fun_permission` VALUES (312, 9, 85, '2022-11-21 15:41:20', '2022-11-21 15:41:20');
INSERT INTO `arch_role_fun_permission` VALUES (313, 9, 118, '2022-11-21 15:41:20', '2022-11-21 15:41:20');
INSERT INTO `arch_role_fun_permission` VALUES (314, 10, 85, '2022-11-21 15:44:26', '2022-11-21 15:44:26');
INSERT INTO `arch_role_fun_permission` VALUES (325, 10, 86, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (326, 10, 87, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (327, 10, 88, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (328, 10, 89, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (329, 10, 90, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (330, 10, 91, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (331, 10, 92, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (332, 10, 93, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (333, 10, 94, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (334, 10, 95, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (335, 10, 96, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (336, 10, 97, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (337, 10, 98, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (338, 10, 99, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (339, 10, 100, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (340, 10, 101, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (341, 10, 102, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (342, 10, 116, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (343, 10, 117, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (344, 10, 115, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (345, 10, 112, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (346, 10, 113, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (347, 10, 114, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (348, 10, 109, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (349, 10, 110, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (350, 10, 111, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (351, 10, 108, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (352, 10, 105, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (353, 10, 106, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (354, 10, 107, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (355, 10, 103, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (356, 10, 104, '2022-11-21 15:47:43', '2022-11-21 15:47:43');
INSERT INTO `arch_role_fun_permission` VALUES (551, 3, 167, '2023-01-12 20:37:02', '2023-01-12 20:37:02');
INSERT INTO `arch_role_fun_permission` VALUES (552, 3, 168, '2023-01-12 20:37:02', '2023-01-12 20:37:02');
INSERT INTO `arch_role_fun_permission` VALUES (553, 3, 169, '2023-01-12 20:37:02', '2023-01-12 20:37:02');
INSERT INTO `arch_role_fun_permission` VALUES (554, 3, 170, '2023-01-12 20:37:02', '2023-01-12 20:37:02');
INSERT INTO `arch_role_fun_permission` VALUES (555, 3, 171, '2023-01-12 20:37:02', '2023-01-12 20:37:02');
INSERT INTO `arch_role_fun_permission` VALUES (556, 3, 172, '2023-01-12 20:37:02', '2023-01-12 20:37:02');
INSERT INTO `arch_role_fun_permission` VALUES (557, 3, 173, '2023-01-12 20:37:02', '2023-01-12 20:37:02');
INSERT INTO `arch_role_fun_permission` VALUES (558, 3, 174, '2023-01-12 20:37:03', '2023-01-12 20:37:03');
INSERT INTO `arch_role_fun_permission` VALUES (559, 3, 175, '2023-01-12 20:37:03', '2023-01-12 20:37:03');
INSERT INTO `arch_role_fun_permission` VALUES (620, 1, 155, '2023-01-12 20:58:05', '2023-01-12 20:58:05');
INSERT INTO `arch_role_fun_permission` VALUES (621, 1, 156, '2023-01-12 20:58:05', '2023-01-12 20:58:05');
INSERT INTO `arch_role_fun_permission` VALUES (622, 1, 157, '2023-01-12 20:58:05', '2023-01-12 20:58:05');
INSERT INTO `arch_role_fun_permission` VALUES (623, 1, 158, '2023-01-12 20:58:05', '2023-01-12 20:58:05');
INSERT INTO `arch_role_fun_permission` VALUES (624, 1, 159, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (625, 1, 160, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (626, 1, 161, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (627, 1, 162, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (628, 1, 163, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (629, 1, 164, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (630, 1, 165, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (631, 1, 166, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (632, 1, 176, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (633, 1, 177, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (634, 1, 178, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (635, 1, 179, '2023-01-12 20:58:06', '2023-01-12 20:58:06');
INSERT INTO `arch_role_fun_permission` VALUES (636, 12, 86, '2023-06-15 15:36:50', '2023-06-15 15:36:50');
INSERT INTO `arch_role_fun_permission` VALUES (637, 12, 87, '2023-06-15 15:36:50', '2023-06-15 15:36:50');
INSERT INTO `arch_role_fun_permission` VALUES (638, 12, 88, '2023-06-15 15:36:50', '2023-06-15 15:36:50');
INSERT INTO `arch_role_fun_permission` VALUES (640, 12, 89, '2023-06-15 15:36:50', '2023-06-15 15:36:50');
INSERT INTO `arch_role_fun_permission` VALUES (641, 12, 90, '2023-06-15 15:36:51', '2023-06-15 15:36:51');
INSERT INTO `arch_role_fun_permission` VALUES (645, 10, 181, '2023-06-15 16:02:54', '2023-06-15 16:02:54');
INSERT INTO `arch_role_fun_permission` VALUES (646, 10, 182, '2023-06-15 16:02:55', '2023-06-15 16:02:55');
INSERT INTO `arch_role_fun_permission` VALUES (648, 15, 86, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_fun_permission` VALUES (649, 15, 87, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_fun_permission` VALUES (650, 15, 88, '2023-06-15 18:07:15', '2023-06-15 18:07:15');
INSERT INTO `arch_role_fun_permission` VALUES (651, 15, 181, '2023-06-15 18:07:15', '2023-06-15 18:07:15');
INSERT INTO `arch_role_fun_permission` VALUES (652, 15, 89, '2023-06-15 18:07:15', '2023-06-15 18:07:15');
INSERT INTO `arch_role_fun_permission` VALUES (653, 15, 90, '2023-06-15 18:07:15', '2023-06-15 18:07:15');
INSERT INTO `arch_role_fun_permission` VALUES (720, 14, 85, '2023-06-15 18:07:33', '2023-06-15 18:07:33');
INSERT INTO `arch_role_fun_permission` VALUES (721, 14, 86, '2023-06-15 18:07:33', '2023-06-15 18:07:33');
INSERT INTO `arch_role_fun_permission` VALUES (722, 14, 87, '2023-06-15 18:07:33', '2023-06-15 18:07:33');
INSERT INTO `arch_role_fun_permission` VALUES (723, 14, 88, '2023-06-15 18:07:33', '2023-06-15 18:07:33');
INSERT INTO `arch_role_fun_permission` VALUES (724, 14, 181, '2023-06-15 18:07:33', '2023-06-15 18:07:33');
INSERT INTO `arch_role_fun_permission` VALUES (725, 14, 89, '2023-06-15 18:07:33', '2023-06-15 18:07:33');
INSERT INTO `arch_role_fun_permission` VALUES (726, 14, 90, '2023-06-15 18:07:33', '2023-06-15 18:07:33');
INSERT INTO `arch_role_fun_permission` VALUES (727, 14, 91, '2023-06-15 18:07:33', '2023-06-15 18:07:33');
INSERT INTO `arch_role_fun_permission` VALUES (728, 14, 92, '2023-06-15 18:07:33', '2023-06-15 18:07:33');
INSERT INTO `arch_role_fun_permission` VALUES (729, 14, 93, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (730, 14, 94, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (731, 14, 95, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (732, 14, 96, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (733, 14, 97, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (734, 14, 98, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (735, 14, 99, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (736, 14, 100, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (737, 14, 101, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (738, 14, 102, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (739, 14, 103, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (740, 14, 104, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (741, 14, 182, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (742, 14, 105, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (743, 14, 106, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (744, 14, 107, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (745, 14, 108, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (746, 14, 109, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (747, 14, 110, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (748, 14, 111, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (749, 14, 112, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (750, 14, 113, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (751, 14, 114, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (752, 14, 115, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (753, 14, 116, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (754, 14, 117, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (755, 14, 118, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (756, 14, 119, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (757, 14, 120, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (758, 14, 121, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (759, 14, 122, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (760, 14, 123, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (761, 14, 124, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (762, 14, 125, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (763, 14, 126, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (764, 14, 127, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (765, 14, 128, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (766, 14, 129, '2023-06-15 18:07:34', '2023-06-15 18:07:34');
INSERT INTO `arch_role_fun_permission` VALUES (767, 14, 130, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (768, 14, 131, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (769, 14, 132, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (770, 14, 133, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (771, 14, 134, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (772, 14, 135, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (773, 14, 136, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (774, 14, 137, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (775, 14, 138, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (776, 14, 139, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (777, 14, 140, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (778, 14, 141, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (779, 14, 142, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (780, 14, 143, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (781, 14, 144, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (782, 14, 145, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (783, 14, 146, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (784, 14, 147, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (785, 14, 148, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (786, 14, 149, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (787, 14, 150, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (788, 14, 151, '2023-06-15 18:07:35', '2023-06-15 18:07:35');
INSERT INTO `arch_role_fun_permission` VALUES (789, 72, 86, '2023-06-15 19:51:41', '2023-06-15 19:51:41');
INSERT INTO `arch_role_fun_permission` VALUES (790, 72, 87, '2023-06-15 19:51:41', '2023-06-15 19:51:41');
INSERT INTO `arch_role_fun_permission` VALUES (791, 72, 88, '2023-06-15 19:51:41', '2023-06-15 19:51:41');
INSERT INTO `arch_role_fun_permission` VALUES (792, 72, 181, '2023-06-15 19:51:42', '2023-06-15 19:51:42');
INSERT INTO `arch_role_fun_permission` VALUES (793, 72, 89, '2023-06-15 19:51:42', '2023-06-15 19:51:42');
INSERT INTO `arch_role_fun_permission` VALUES (794, 72, 90, '2023-06-15 19:51:42', '2023-06-15 19:51:42');
INSERT INTO `arch_role_fun_permission` VALUES (795, 72, 91, '2023-06-15 19:51:42', '2023-06-15 19:51:42');
INSERT INTO `arch_role_fun_permission` VALUES (796, 72, 92, '2023-06-15 19:51:42', '2023-06-15 19:51:42');
INSERT INTO `arch_role_fun_permission` VALUES (797, 72, 93, '2023-06-15 19:51:42', '2023-06-15 19:51:42');
INSERT INTO `arch_role_fun_permission` VALUES (798, 72, 94, '2023-06-15 19:51:42', '2023-06-15 19:51:42');
INSERT INTO `arch_role_fun_permission` VALUES (799, 72, 95, '2023-06-15 19:51:43', '2023-06-15 19:51:43');
INSERT INTO `arch_role_fun_permission` VALUES (800, 72, 96, '2023-06-15 19:51:43', '2023-06-15 19:51:43');
INSERT INTO `arch_role_fun_permission` VALUES (801, 72, 97, '2023-06-15 19:51:43', '2023-06-15 19:51:43');
INSERT INTO `arch_role_fun_permission` VALUES (802, 72, 98, '2023-06-15 19:51:43', '2023-06-15 19:51:43');
INSERT INTO `arch_role_fun_permission` VALUES (803, 72, 99, '2023-06-15 19:51:44', '2023-06-15 19:51:44');
INSERT INTO `arch_role_fun_permission` VALUES (804, 72, 100, '2023-06-15 19:51:44', '2023-06-15 19:51:44');
INSERT INTO `arch_role_fun_permission` VALUES (805, 72, 101, '2023-06-15 19:51:44', '2023-06-15 19:51:44');
INSERT INTO `arch_role_fun_permission` VALUES (806, 72, 102, '2023-06-15 19:51:45', '2023-06-15 19:51:45');
INSERT INTO `arch_role_fun_permission` VALUES (807, 72, 85, '2023-06-15 19:52:15', '2023-06-15 19:52:15');
INSERT INTO `arch_role_fun_permission` VALUES (808, 72, 103, '2023-06-15 19:52:15', '2023-06-15 19:52:15');
INSERT INTO `arch_role_fun_permission` VALUES (809, 72, 104, '2023-06-15 19:52:15', '2023-06-15 19:52:15');
INSERT INTO `arch_role_fun_permission` VALUES (810, 72, 182, '2023-06-15 19:52:16', '2023-06-15 19:52:16');
INSERT INTO `arch_role_fun_permission` VALUES (811, 72, 105, '2023-06-15 19:52:16', '2023-06-15 19:52:16');
INSERT INTO `arch_role_fun_permission` VALUES (812, 72, 106, '2023-06-15 19:52:16', '2023-06-15 19:52:16');
INSERT INTO `arch_role_fun_permission` VALUES (813, 72, 107, '2023-06-15 19:52:16', '2023-06-15 19:52:16');
INSERT INTO `arch_role_fun_permission` VALUES (814, 72, 108, '2023-06-15 19:52:16', '2023-06-15 19:52:16');
INSERT INTO `arch_role_fun_permission` VALUES (815, 72, 109, '2023-06-15 19:52:16', '2023-06-15 19:52:16');
INSERT INTO `arch_role_fun_permission` VALUES (816, 72, 110, '2023-06-15 19:52:16', '2023-06-15 19:52:16');
INSERT INTO `arch_role_fun_permission` VALUES (817, 72, 111, '2023-06-15 19:52:17', '2023-06-15 19:52:17');
INSERT INTO `arch_role_fun_permission` VALUES (818, 72, 112, '2023-06-15 19:52:17', '2023-06-15 19:52:17');
INSERT INTO `arch_role_fun_permission` VALUES (819, 72, 113, '2023-06-15 19:52:17', '2023-06-15 19:52:17');
INSERT INTO `arch_role_fun_permission` VALUES (820, 72, 114, '2023-06-15 19:52:17', '2023-06-15 19:52:17');
INSERT INTO `arch_role_fun_permission` VALUES (821, 72, 115, '2023-06-15 19:52:17', '2023-06-15 19:52:17');
INSERT INTO `arch_role_fun_permission` VALUES (822, 72, 116, '2023-06-15 19:52:17', '2023-06-15 19:52:17');
INSERT INTO `arch_role_fun_permission` VALUES (823, 72, 117, '2023-06-15 19:52:18', '2023-06-15 19:52:18');
INSERT INTO `arch_role_fun_permission` VALUES (825, 15, 91, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (826, 15, 92, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (827, 15, 93, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (828, 15, 94, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (829, 15, 95, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (830, 15, 96, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (831, 15, 97, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (832, 15, 98, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (833, 15, 99, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (834, 15, 100, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (835, 15, 101, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (836, 15, 102, '2023-06-16 09:43:35', '2023-06-16 09:43:35');
INSERT INTO `arch_role_fun_permission` VALUES (853, 15, 118, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (854, 15, 119, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (855, 15, 120, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (856, 15, 121, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (857, 15, 122, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (858, 15, 123, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (859, 15, 124, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (860, 15, 125, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (861, 15, 126, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (862, 15, 127, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (863, 15, 128, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (864, 15, 129, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (865, 15, 130, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (866, 15, 131, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (867, 15, 132, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (868, 15, 133, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (869, 15, 134, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (870, 15, 135, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (871, 15, 136, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (872, 15, 137, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (873, 15, 138, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (874, 15, 139, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (875, 15, 140, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (876, 15, 141, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (877, 15, 142, '2023-06-16 10:19:25', '2023-06-16 10:19:25');
INSERT INTO `arch_role_fun_permission` VALUES (878, 15, 143, '2023-06-16 10:19:26', '2023-06-16 10:19:26');
INSERT INTO `arch_role_fun_permission` VALUES (879, 15, 144, '2023-06-16 10:19:26', '2023-06-16 10:19:26');
INSERT INTO `arch_role_fun_permission` VALUES (880, 15, 145, '2023-06-16 10:19:26', '2023-06-16 10:19:26');
INSERT INTO `arch_role_fun_permission` VALUES (881, 15, 146, '2023-06-16 10:19:26', '2023-06-16 10:19:26');
INSERT INTO `arch_role_fun_permission` VALUES (882, 15, 147, '2023-06-16 10:19:26', '2023-06-16 10:19:26');
INSERT INTO `arch_role_fun_permission` VALUES (883, 15, 148, '2023-06-16 10:19:26', '2023-06-16 10:19:26');
INSERT INTO `arch_role_fun_permission` VALUES (884, 15, 149, '2023-06-16 10:19:26', '2023-06-16 10:19:26');
INSERT INTO `arch_role_fun_permission` VALUES (885, 15, 150, '2023-06-16 10:19:26', '2023-06-16 10:19:26');
INSERT INTO `arch_role_fun_permission` VALUES (886, 15, 151, '2023-06-16 10:19:26', '2023-06-16 10:19:26');
INSERT INTO `arch_role_fun_permission` VALUES (887, 17, 85, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (888, 17, 86, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (889, 17, 87, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (890, 17, 88, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (891, 17, 181, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (892, 17, 89, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (893, 17, 90, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (894, 17, 91, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (895, 17, 92, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (896, 17, 93, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (897, 17, 94, '2023-06-16 10:33:30', '2023-06-16 10:33:30');
INSERT INTO `arch_role_fun_permission` VALUES (898, 17, 95, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (899, 17, 96, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (900, 17, 97, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (901, 17, 98, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (902, 17, 99, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (903, 17, 100, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (904, 17, 101, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (905, 17, 102, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (906, 17, 103, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (907, 17, 104, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (908, 17, 182, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (909, 17, 105, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (910, 17, 106, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (911, 17, 107, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (912, 17, 108, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (913, 17, 109, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (914, 17, 110, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (915, 17, 111, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (916, 17, 112, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (917, 17, 113, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (918, 17, 114, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (919, 17, 115, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (920, 17, 116, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (921, 17, 117, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (922, 17, 118, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (923, 17, 119, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (924, 17, 120, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (925, 17, 121, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (926, 17, 122, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (927, 17, 123, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (928, 17, 124, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (929, 17, 125, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (930, 17, 126, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (931, 17, 127, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (932, 17, 128, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (933, 17, 129, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (934, 17, 130, '2023-06-16 10:33:31', '2023-06-16 10:33:31');
INSERT INTO `arch_role_fun_permission` VALUES (935, 17, 131, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (936, 17, 132, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (937, 17, 133, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (938, 17, 134, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (939, 17, 135, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (940, 17, 136, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (941, 17, 137, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (942, 17, 138, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (943, 17, 139, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (944, 17, 140, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (945, 17, 141, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (946, 17, 142, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (947, 17, 143, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (948, 17, 144, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (949, 17, 145, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (950, 17, 146, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (951, 17, 147, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (952, 17, 148, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (953, 17, 149, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (954, 17, 150, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (955, 17, 151, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (956, 17, 152, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (957, 17, 153, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (958, 17, 154, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (959, 17, 180, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (960, 17, 155, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (961, 17, 156, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (962, 17, 157, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (963, 17, 158, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (964, 17, 159, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (965, 17, 160, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (966, 17, 161, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (967, 17, 162, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (968, 17, 163, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (969, 17, 164, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (970, 17, 165, '2023-06-16 10:33:32', '2023-06-16 10:33:32');
INSERT INTO `arch_role_fun_permission` VALUES (971, 17, 166, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (972, 17, 176, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (973, 17, 177, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (974, 17, 178, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (975, 17, 179, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (976, 17, 167, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (977, 17, 168, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (978, 17, 169, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (979, 17, 170, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (980, 17, 171, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (981, 17, 172, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (982, 17, 173, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (983, 17, 174, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (984, 17, 175, '2023-06-16 10:33:33', '2023-06-16 10:33:33');
INSERT INTO `arch_role_fun_permission` VALUES (985, 13, 85, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (986, 13, 86, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (987, 13, 87, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (988, 13, 88, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (989, 13, 181, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (990, 13, 89, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (991, 13, 90, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (992, 13, 91, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (993, 13, 92, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (994, 13, 93, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (995, 13, 94, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (996, 13, 95, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (997, 13, 96, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (998, 13, 97, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (999, 13, 98, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1000, 13, 99, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1001, 13, 100, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1002, 13, 101, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1003, 13, 102, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1004, 13, 103, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1005, 13, 104, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1006, 13, 182, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1007, 13, 105, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1008, 13, 106, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1009, 13, 107, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1010, 13, 108, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1011, 13, 109, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1012, 13, 110, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1013, 13, 111, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1014, 13, 112, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1015, 13, 113, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1016, 13, 114, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1017, 13, 115, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1018, 13, 116, '2023-06-16 13:56:43', '2023-06-16 13:56:43');
INSERT INTO `arch_role_fun_permission` VALUES (1019, 13, 117, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1020, 13, 118, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1021, 13, 119, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1022, 13, 120, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1023, 13, 121, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1024, 13, 122, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1025, 13, 123, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1026, 13, 124, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1027, 13, 125, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1028, 13, 126, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1029, 13, 127, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1030, 13, 128, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1031, 13, 129, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1032, 13, 130, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1033, 13, 131, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1034, 13, 132, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1035, 13, 133, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1036, 13, 134, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1037, 13, 135, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1038, 13, 136, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1039, 13, 137, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1040, 13, 138, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1041, 13, 139, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1042, 13, 140, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1043, 13, 141, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1044, 13, 142, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1045, 13, 143, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1046, 13, 144, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1047, 13, 145, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1048, 13, 146, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1049, 13, 147, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1050, 13, 148, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1051, 13, 149, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1052, 13, 150, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1053, 13, 151, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1054, 13, 152, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1055, 13, 153, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1056, 13, 154, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1057, 13, 180, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1058, 13, 155, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1059, 13, 156, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1060, 13, 157, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1061, 13, 158, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1062, 13, 159, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1063, 13, 160, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1064, 13, 161, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1065, 13, 162, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1066, 13, 163, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1067, 13, 164, '2023-06-16 13:56:44', '2023-06-16 13:56:44');
INSERT INTO `arch_role_fun_permission` VALUES (1068, 13, 165, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1069, 13, 166, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1070, 13, 176, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1071, 13, 177, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1072, 13, 178, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1073, 13, 179, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1074, 13, 167, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1075, 13, 168, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1076, 13, 169, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1077, 13, 170, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1078, 13, 171, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1079, 13, 172, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1080, 13, 173, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1081, 13, 174, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1082, 13, 175, '2023-06-16 13:56:45', '2023-06-16 13:56:45');
INSERT INTO `arch_role_fun_permission` VALUES (1084, 12, 91, '2023-06-16 14:09:45', '2023-06-16 14:09:45');
INSERT INTO `arch_role_fun_permission` VALUES (1085, 12, 92, '2023-06-16 14:09:45', '2023-06-16 14:09:45');
INSERT INTO `arch_role_fun_permission` VALUES (1086, 12, 93, '2023-06-16 14:09:45', '2023-06-16 14:09:45');
INSERT INTO `arch_role_fun_permission` VALUES (1087, 12, 94, '2023-06-16 14:09:45', '2023-06-16 14:09:45');
INSERT INTO `arch_role_fun_permission` VALUES (1088, 12, 95, '2023-06-16 14:09:45', '2023-06-16 14:09:45');
INSERT INTO `arch_role_fun_permission` VALUES (1089, 12, 96, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1090, 12, 97, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1091, 12, 98, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1092, 12, 99, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1093, 12, 100, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1094, 12, 101, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1095, 12, 102, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1096, 12, 103, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1097, 12, 104, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1098, 12, 182, '2023-06-16 14:09:46', '2023-06-16 14:09:46');
INSERT INTO `arch_role_fun_permission` VALUES (1109, 12, 85, '2023-06-16 16:01:40', '2023-06-16 16:01:40');
INSERT INTO `arch_role_fun_permission` VALUES (1110, 75, 86, '2023-06-16 18:35:32', '2023-06-16 18:35:32');
INSERT INTO `arch_role_fun_permission` VALUES (1111, 75, 87, '2023-06-16 18:35:32', '2023-06-16 18:35:32');
INSERT INTO `arch_role_fun_permission` VALUES (1112, 75, 88, '2023-06-16 18:35:32', '2023-06-16 18:35:32');
INSERT INTO `arch_role_fun_permission` VALUES (1113, 75, 181, '2023-06-16 18:35:32', '2023-06-16 18:35:32');
INSERT INTO `arch_role_fun_permission` VALUES (1128, 75, 85, '2023-06-16 18:35:32', '2023-06-16 18:35:32');
INSERT INTO `arch_role_fun_permission` VALUES (1129, 74, 85, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1130, 74, 86, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1131, 74, 87, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1132, 74, 88, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1133, 74, 181, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1134, 74, 89, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1135, 74, 90, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1136, 74, 91, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1137, 74, 92, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1138, 74, 93, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1139, 74, 94, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1140, 74, 95, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1141, 74, 96, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1142, 74, 97, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1143, 74, 98, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1144, 74, 99, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1145, 74, 100, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1146, 74, 101, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1147, 74, 102, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1148, 74, 103, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1149, 74, 104, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1150, 74, 182, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1151, 74, 105, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_fun_permission` VALUES (1152, 74, 106, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1153, 74, 107, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1154, 74, 108, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1155, 74, 109, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1156, 74, 110, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1157, 74, 111, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1158, 74, 112, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1159, 74, 113, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1160, 74, 114, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1161, 74, 115, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1162, 74, 116, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1163, 74, 117, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1164, 74, 118, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1165, 74, 119, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1166, 74, 120, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1167, 74, 121, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1168, 74, 122, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1169, 74, 123, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1170, 74, 124, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1171, 74, 125, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1172, 74, 126, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1173, 74, 127, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1174, 74, 128, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1175, 74, 129, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1176, 74, 130, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1177, 74, 131, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1178, 74, 132, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1179, 74, 133, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1180, 74, 134, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1181, 74, 135, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1182, 74, 136, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1183, 74, 137, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1184, 74, 138, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1185, 74, 139, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1186, 74, 140, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1187, 74, 141, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1188, 74, 142, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1189, 74, 143, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1190, 74, 144, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1191, 74, 145, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1192, 74, 146, '2023-06-16 18:46:36', '2023-06-16 18:46:36');
INSERT INTO `arch_role_fun_permission` VALUES (1193, 74, 147, '2023-06-16 18:46:37', '2023-06-16 18:46:37');
INSERT INTO `arch_role_fun_permission` VALUES (1194, 74, 148, '2023-06-16 18:46:37', '2023-06-16 18:46:37');
INSERT INTO `arch_role_fun_permission` VALUES (1195, 74, 149, '2023-06-16 18:46:37', '2023-06-16 18:46:37');
INSERT INTO `arch_role_fun_permission` VALUES (1196, 74, 150, '2023-06-16 18:46:37', '2023-06-16 18:46:37');
INSERT INTO `arch_role_fun_permission` VALUES (1197, 74, 151, '2023-06-16 18:46:37', '2023-06-16 18:46:37');
INSERT INTO `arch_role_fun_permission` VALUES (1214, 69, 85, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1215, 69, 86, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1216, 69, 87, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1217, 69, 88, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1218, 69, 181, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1219, 69, 89, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1220, 69, 90, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1221, 69, 91, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1222, 69, 92, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1223, 69, 93, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1224, 69, 94, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1225, 69, 95, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1226, 69, 96, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1227, 69, 97, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1228, 69, 98, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1229, 69, 99, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1230, 69, 100, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1231, 69, 101, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1232, 69, 102, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1233, 69, 103, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1234, 69, 104, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1235, 69, 182, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1236, 69, 105, '2023-06-16 19:34:44', '2023-06-16 19:34:44');
INSERT INTO `arch_role_fun_permission` VALUES (1237, 69, 106, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1238, 69, 107, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1239, 69, 108, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1240, 69, 109, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1241, 69, 110, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1242, 69, 111, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1243, 69, 112, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1244, 69, 113, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1245, 69, 114, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1246, 69, 115, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1247, 69, 116, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1248, 69, 117, '2023-06-16 19:34:45', '2023-06-16 19:34:45');
INSERT INTO `arch_role_fun_permission` VALUES (1466, 76, 85, '2023-07-04 11:01:49', '2023-07-04 11:01:49');
INSERT INTO `arch_role_fun_permission` VALUES (1467, 76, 86, '2023-07-04 11:01:49', '2023-07-04 11:01:49');
INSERT INTO `arch_role_fun_permission` VALUES (1468, 76, 87, '2023-07-04 11:01:49', '2023-07-04 11:01:49');
INSERT INTO `arch_role_fun_permission` VALUES (1469, 76, 88, '2023-07-04 11:01:49', '2023-07-04 11:01:49');
INSERT INTO `arch_role_fun_permission` VALUES (1470, 76, 181, '2023-07-04 11:01:49', '2023-07-04 11:01:49');
INSERT INTO `arch_role_fun_permission` VALUES (1471, 76, 89, '2023-07-04 11:01:49', '2023-07-04 11:01:49');
INSERT INTO `arch_role_fun_permission` VALUES (1472, 76, 90, '2023-07-04 11:01:49', '2023-07-04 11:01:49');
INSERT INTO `arch_role_fun_permission` VALUES (1473, 76, 91, '2023-07-04 11:01:50', '2023-07-04 11:01:50');
INSERT INTO `arch_role_fun_permission` VALUES (1474, 76, 92, '2023-07-04 11:01:50', '2023-07-04 11:01:50');
INSERT INTO `arch_role_fun_permission` VALUES (1475, 76, 93, '2023-07-04 11:01:50', '2023-07-04 11:01:50');
INSERT INTO `arch_role_fun_permission` VALUES (1476, 76, 94, '2023-07-04 11:01:50', '2023-07-04 11:01:50');
INSERT INTO `arch_role_fun_permission` VALUES (1477, 76, 95, '2023-07-04 11:01:50', '2023-07-04 11:01:50');
INSERT INTO `arch_role_fun_permission` VALUES (1478, 76, 96, '2023-07-04 11:01:50', '2023-07-04 11:01:50');
INSERT INTO `arch_role_fun_permission` VALUES (1479, 76, 97, '2023-07-04 11:01:51', '2023-07-04 11:01:51');
INSERT INTO `arch_role_fun_permission` VALUES (1480, 76, 98, '2023-07-04 11:01:51', '2023-07-04 11:01:51');
INSERT INTO `arch_role_fun_permission` VALUES (1481, 76, 99, '2023-07-04 11:01:51', '2023-07-04 11:01:51');
INSERT INTO `arch_role_fun_permission` VALUES (1482, 76, 100, '2023-07-04 11:01:51', '2023-07-04 11:01:51');
INSERT INTO `arch_role_fun_permission` VALUES (1483, 76, 101, '2023-07-04 11:01:51', '2023-07-04 11:01:51');
INSERT INTO `arch_role_fun_permission` VALUES (1484, 76, 102, '2023-07-04 11:01:51', '2023-07-04 11:01:51');
INSERT INTO `arch_role_fun_permission` VALUES (1485, 76, 103, '2023-07-04 11:01:52', '2023-07-04 11:01:52');
INSERT INTO `arch_role_fun_permission` VALUES (1486, 76, 104, '2023-07-04 11:01:52', '2023-07-04 11:01:52');
INSERT INTO `arch_role_fun_permission` VALUES (1487, 76, 182, '2023-07-04 11:01:52', '2023-07-04 11:01:52');
INSERT INTO `arch_role_fun_permission` VALUES (1488, 76, 105, '2023-07-04 11:01:52', '2023-07-04 11:01:52');
INSERT INTO `arch_role_fun_permission` VALUES (1489, 76, 106, '2023-07-04 11:01:52', '2023-07-04 11:01:52');
INSERT INTO `arch_role_fun_permission` VALUES (1490, 76, 107, '2023-07-04 11:01:52', '2023-07-04 11:01:52');
INSERT INTO `arch_role_fun_permission` VALUES (1491, 76, 108, '2023-07-04 11:01:53', '2023-07-04 11:01:53');
INSERT INTO `arch_role_fun_permission` VALUES (1492, 76, 109, '2023-07-04 11:01:53', '2023-07-04 11:01:53');
INSERT INTO `arch_role_fun_permission` VALUES (1493, 76, 110, '2023-07-04 11:01:53', '2023-07-04 11:01:53');
INSERT INTO `arch_role_fun_permission` VALUES (1494, 76, 111, '2023-07-04 11:01:53', '2023-07-04 11:01:53');
INSERT INTO `arch_role_fun_permission` VALUES (1495, 76, 112, '2023-07-04 11:01:53', '2023-07-04 11:01:53');
INSERT INTO `arch_role_fun_permission` VALUES (1496, 76, 113, '2023-07-04 11:01:53', '2023-07-04 11:01:53');
INSERT INTO `arch_role_fun_permission` VALUES (1497, 76, 114, '2023-07-04 11:01:54', '2023-07-04 11:01:54');
INSERT INTO `arch_role_fun_permission` VALUES (1498, 76, 115, '2023-07-04 11:01:54', '2023-07-04 11:01:54');
INSERT INTO `arch_role_fun_permission` VALUES (1499, 76, 116, '2023-07-04 11:01:54', '2023-07-04 11:01:54');
INSERT INTO `arch_role_fun_permission` VALUES (1500, 76, 117, '2023-07-04 11:01:54', '2023-07-04 11:01:54');
INSERT INTO `arch_role_fun_permission` VALUES (1936, 78, 85, '2023-07-13 08:20:38', '2023-07-13 08:20:38');
INSERT INTO `arch_role_fun_permission` VALUES (1937, 78, 86, '2023-07-13 08:20:38', '2023-07-13 08:20:38');
INSERT INTO `arch_role_fun_permission` VALUES (1939, 78, 88, '2023-07-13 08:20:38', '2023-07-13 08:20:38');
INSERT INTO `arch_role_fun_permission` VALUES (1941, 78, 89, '2023-07-13 08:20:39', '2023-07-13 08:20:39');
INSERT INTO `arch_role_fun_permission` VALUES (1942, 78, 90, '2023-07-13 08:20:39', '2023-07-13 08:20:39');
INSERT INTO `arch_role_fun_permission` VALUES (1943, 78, 91, '2023-07-13 08:20:39', '2023-07-13 08:20:39');
INSERT INTO `arch_role_fun_permission` VALUES (1944, 78, 92, '2023-07-13 08:20:39', '2023-07-13 08:20:39');
INSERT INTO `arch_role_fun_permission` VALUES (1945, 78, 93, '2023-07-13 08:20:39', '2023-07-13 08:20:39');
INSERT INTO `arch_role_fun_permission` VALUES (1946, 78, 94, '2023-07-13 08:20:40', '2023-07-13 08:20:40');
INSERT INTO `arch_role_fun_permission` VALUES (1948, 78, 96, '2023-07-13 08:20:40', '2023-07-13 08:20:40');
INSERT INTO `arch_role_fun_permission` VALUES (1949, 78, 97, '2023-07-13 08:20:40', '2023-07-13 08:20:40');
INSERT INTO `arch_role_fun_permission` VALUES (1950, 78, 98, '2023-07-13 08:20:40', '2023-07-13 08:20:40');
INSERT INTO `arch_role_fun_permission` VALUES (1955, 78, 103, '2023-07-13 08:20:41', '2023-07-13 08:20:41');
INSERT INTO `arch_role_fun_permission` VALUES (1956, 78, 104, '2023-07-13 08:20:41', '2023-07-13 08:20:41');
INSERT INTO `arch_role_fun_permission` VALUES (1957, 78, 182, '2023-07-13 08:20:41', '2023-07-13 08:20:41');
INSERT INTO `arch_role_fun_permission` VALUES (1958, 78, 105, '2023-07-13 08:20:41', '2023-07-13 08:20:41');
INSERT INTO `arch_role_fun_permission` VALUES (1959, 78, 106, '2023-07-13 08:20:42', '2023-07-13 08:20:42');
INSERT INTO `arch_role_fun_permission` VALUES (1960, 78, 107, '2023-07-13 08:20:42', '2023-07-13 08:20:42');
INSERT INTO `arch_role_fun_permission` VALUES (1961, 78, 108, '2023-07-13 08:20:42', '2023-07-13 08:20:42');
INSERT INTO `arch_role_fun_permission` VALUES (1962, 78, 109, '2023-07-13 08:20:42', '2023-07-13 08:20:42');
INSERT INTO `arch_role_fun_permission` VALUES (1963, 78, 110, '2023-07-13 08:20:42', '2023-07-13 08:20:42');
INSERT INTO `arch_role_fun_permission` VALUES (1964, 78, 111, '2023-07-13 08:20:42', '2023-07-13 08:20:42');
INSERT INTO `arch_role_fun_permission` VALUES (1965, 78, 112, '2023-07-13 08:20:43', '2023-07-13 08:20:43');
INSERT INTO `arch_role_fun_permission` VALUES (1966, 78, 113, '2023-07-13 08:20:43', '2023-07-13 08:20:43');
INSERT INTO `arch_role_fun_permission` VALUES (1967, 78, 114, '2023-07-13 08:20:43', '2023-07-13 08:20:43');
INSERT INTO `arch_role_fun_permission` VALUES (1968, 78, 115, '2023-07-13 08:20:43', '2023-07-13 08:20:43');
INSERT INTO `arch_role_fun_permission` VALUES (1969, 78, 116, '2023-07-13 08:20:43', '2023-07-13 08:20:43');
INSERT INTO `arch_role_fun_permission` VALUES (1970, 78, 117, '2023-07-13 08:20:43', '2023-07-13 08:20:43');
INSERT INTO `arch_role_fun_permission` VALUES (2045, 78, 99, '2023-07-19 11:13:00', '2023-07-19 11:13:00');
INSERT INTO `arch_role_fun_permission` VALUES (2046, 78, 100, '2023-07-19 11:13:00', '2023-07-19 11:13:00');
INSERT INTO `arch_role_fun_permission` VALUES (2047, 78, 101, '2023-07-19 11:13:00', '2023-07-19 11:13:00');
INSERT INTO `arch_role_fun_permission` VALUES (2048, 78, 102, '2023-07-19 11:13:01', '2023-07-19 11:13:01');
INSERT INTO `arch_role_fun_permission` VALUES (2080, 77, 85, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2081, 77, 86, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2082, 77, 87, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2083, 77, 88, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2084, 77, 181, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2085, 77, 89, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2086, 77, 90, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2087, 77, 91, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2088, 77, 92, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2089, 77, 93, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2090, 77, 94, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2091, 77, 95, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2092, 77, 96, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2093, 77, 97, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2094, 77, 98, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2095, 77, 99, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2096, 77, 100, '2023-07-31 14:15:18', '2023-07-31 14:15:18');
INSERT INTO `arch_role_fun_permission` VALUES (2097, 77, 101, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2098, 77, 102, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2099, 77, 103, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2100, 77, 104, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2101, 77, 182, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2102, 77, 105, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2103, 77, 106, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2104, 77, 107, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2105, 77, 108, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2106, 77, 109, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2107, 77, 110, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2108, 77, 111, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2109, 77, 112, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2110, 77, 113, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2111, 77, 114, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2112, 77, 115, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2113, 77, 116, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2114, 77, 117, '2023-07-31 14:15:19', '2023-07-31 14:15:19');
INSERT INTO `arch_role_fun_permission` VALUES (2115, 77, 118, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2116, 77, 119, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2117, 77, 120, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2118, 77, 121, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2119, 77, 122, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2120, 77, 123, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2121, 77, 124, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2122, 77, 125, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2123, 77, 126, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2124, 77, 127, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2125, 77, 128, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2126, 77, 129, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2127, 77, 130, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2128, 77, 131, '2023-07-31 14:15:39', '2023-07-31 14:15:39');
INSERT INTO `arch_role_fun_permission` VALUES (2129, 77, 132, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2130, 77, 133, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2131, 77, 134, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2132, 77, 135, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2133, 77, 136, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2134, 77, 137, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2135, 77, 138, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2136, 77, 139, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2137, 77, 140, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2138, 77, 141, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2139, 77, 142, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2140, 77, 183, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2141, 77, 184, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2142, 77, 185, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2143, 77, 186, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2144, 77, 143, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2145, 77, 144, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2146, 77, 145, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2147, 77, 146, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2148, 77, 147, '2023-07-31 14:15:40', '2023-07-31 14:15:40');
INSERT INTO `arch_role_fun_permission` VALUES (2149, 77, 148, '2023-07-31 14:15:41', '2023-07-31 14:15:41');
INSERT INTO `arch_role_fun_permission` VALUES (2150, 77, 149, '2023-07-31 14:15:41', '2023-07-31 14:15:41');
INSERT INTO `arch_role_fun_permission` VALUES (2151, 77, 150, '2023-07-31 14:15:41', '2023-07-31 14:15:41');
INSERT INTO `arch_role_fun_permission` VALUES (2152, 77, 151, '2023-07-31 14:15:41', '2023-07-31 14:15:41');
INSERT INTO `arch_role_fun_permission` VALUES (2153, 77, 152, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2154, 77, 153, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2155, 77, 154, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2156, 77, 180, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2157, 77, 155, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2158, 77, 156, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2159, 77, 157, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2160, 77, 158, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2161, 77, 159, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2162, 77, 160, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2163, 77, 161, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2164, 77, 162, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2165, 77, 163, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2166, 77, 164, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2167, 77, 165, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2168, 77, 166, '2023-07-31 14:16:20', '2023-07-31 14:16:20');
INSERT INTO `arch_role_fun_permission` VALUES (2169, 77, 176, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2170, 77, 177, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2171, 77, 178, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2172, 77, 179, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2173, 77, 167, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2174, 77, 168, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2175, 77, 169, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2176, 77, 170, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2177, 77, 171, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2178, 77, 172, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2179, 77, 173, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2180, 77, 174, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2181, 77, 175, '2023-07-31 14:16:21', '2023-07-31 14:16:21');
INSERT INTO `arch_role_fun_permission` VALUES (2186, 76, 118, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2187, 76, 119, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2188, 76, 120, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2189, 76, 121, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2190, 76, 122, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2191, 76, 123, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2192, 76, 124, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2193, 76, 125, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2194, 76, 126, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2195, 76, 127, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2196, 76, 128, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2197, 76, 129, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2198, 76, 130, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2199, 76, 131, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2200, 76, 132, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2201, 76, 133, '2023-07-31 14:18:25', '2023-07-31 14:18:25');
INSERT INTO `arch_role_fun_permission` VALUES (2202, 76, 134, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2203, 76, 135, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2204, 76, 136, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2205, 76, 137, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2206, 76, 138, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2207, 76, 139, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2208, 76, 140, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2209, 76, 141, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2210, 76, 142, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2211, 76, 183, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2212, 76, 184, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2214, 76, 186, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2215, 76, 143, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2216, 76, 144, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2217, 76, 145, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2218, 76, 146, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2219, 76, 147, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2220, 76, 148, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2221, 76, 149, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2222, 76, 150, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2223, 76, 151, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2224, 76, 152, '2023-07-31 14:18:26', '2023-07-31 14:18:26');
INSERT INTO `arch_role_fun_permission` VALUES (2225, 76, 153, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2226, 76, 154, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2227, 76, 180, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2228, 76, 155, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2229, 76, 156, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2230, 76, 157, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2231, 76, 158, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2232, 76, 159, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2233, 76, 160, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2234, 76, 161, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2235, 76, 162, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2236, 76, 163, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2237, 76, 164, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2238, 76, 165, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2239, 76, 166, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2240, 76, 176, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2241, 76, 177, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2242, 76, 178, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2243, 76, 179, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2244, 76, 167, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2245, 76, 168, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2246, 76, 169, '2023-07-31 14:18:27', '2023-07-31 14:18:27');
INSERT INTO `arch_role_fun_permission` VALUES (2247, 76, 170, '2023-07-31 14:18:28', '2023-07-31 14:18:28');
INSERT INTO `arch_role_fun_permission` VALUES (2248, 76, 171, '2023-07-31 14:18:28', '2023-07-31 14:18:28');
INSERT INTO `arch_role_fun_permission` VALUES (2249, 76, 172, '2023-07-31 14:18:28', '2023-07-31 14:18:28');
INSERT INTO `arch_role_fun_permission` VALUES (2250, 76, 173, '2023-07-31 14:18:28', '2023-07-31 14:18:28');
INSERT INTO `arch_role_fun_permission` VALUES (2251, 76, 174, '2023-07-31 14:18:28', '2023-07-31 14:18:28');
INSERT INTO `arch_role_fun_permission` VALUES (2252, 76, 175, '2023-07-31 14:18:28', '2023-07-31 14:18:28');
INSERT INTO `arch_role_fun_permission` VALUES (2333, 73, 118, '2023-07-31 19:40:03', '2023-07-31 19:40:03');
INSERT INTO `arch_role_fun_permission` VALUES (2334, 73, 119, '2023-07-31 19:40:03', '2023-07-31 19:40:03');
INSERT INTO `arch_role_fun_permission` VALUES (2335, 73, 120, '2023-07-31 19:40:03', '2023-07-31 19:40:03');
INSERT INTO `arch_role_fun_permission` VALUES (2336, 73, 121, '2023-07-31 19:40:04', '2023-07-31 19:40:04');
INSERT INTO `arch_role_fun_permission` VALUES (2337, 73, 122, '2023-07-31 19:40:04', '2023-07-31 19:40:04');
INSERT INTO `arch_role_fun_permission` VALUES (2338, 73, 123, '2023-07-31 19:40:04', '2023-07-31 19:40:04');
INSERT INTO `arch_role_fun_permission` VALUES (2339, 73, 124, '2023-07-31 19:40:04', '2023-07-31 19:40:04');
INSERT INTO `arch_role_fun_permission` VALUES (2340, 73, 125, '2023-07-31 19:40:04', '2023-07-31 19:40:04');
INSERT INTO `arch_role_fun_permission` VALUES (2341, 73, 126, '2023-07-31 19:40:04', '2023-07-31 19:40:04');
INSERT INTO `arch_role_fun_permission` VALUES (2342, 73, 127, '2023-07-31 19:40:05', '2023-07-31 19:40:05');
INSERT INTO `arch_role_fun_permission` VALUES (2343, 73, 128, '2023-07-31 19:40:05', '2023-07-31 19:40:05');
INSERT INTO `arch_role_fun_permission` VALUES (2344, 73, 129, '2023-07-31 19:40:05', '2023-07-31 19:40:05');
INSERT INTO `arch_role_fun_permission` VALUES (2345, 73, 130, '2023-07-31 19:40:05', '2023-07-31 19:40:05');
INSERT INTO `arch_role_fun_permission` VALUES (2346, 73, 131, '2023-07-31 19:40:05', '2023-07-31 19:40:05');
INSERT INTO `arch_role_fun_permission` VALUES (2347, 73, 132, '2023-07-31 19:40:05', '2023-07-31 19:40:05');
INSERT INTO `arch_role_fun_permission` VALUES (2348, 73, 133, '2023-07-31 19:40:06', '2023-07-31 19:40:06');
INSERT INTO `arch_role_fun_permission` VALUES (2349, 73, 134, '2023-07-31 19:40:06', '2023-07-31 19:40:06');
INSERT INTO `arch_role_fun_permission` VALUES (2350, 73, 135, '2023-07-31 19:40:06', '2023-07-31 19:40:06');
INSERT INTO `arch_role_fun_permission` VALUES (2351, 73, 136, '2023-07-31 19:40:06', '2023-07-31 19:40:06');
INSERT INTO `arch_role_fun_permission` VALUES (2352, 73, 137, '2023-07-31 19:40:06', '2023-07-31 19:40:06');
INSERT INTO `arch_role_fun_permission` VALUES (2353, 73, 138, '2023-07-31 19:40:07', '2023-07-31 19:40:07');
INSERT INTO `arch_role_fun_permission` VALUES (2354, 73, 139, '2023-07-31 19:40:07', '2023-07-31 19:40:07');
INSERT INTO `arch_role_fun_permission` VALUES (2355, 73, 140, '2023-07-31 19:40:07', '2023-07-31 19:40:07');
INSERT INTO `arch_role_fun_permission` VALUES (2356, 73, 141, '2023-07-31 19:40:07', '2023-07-31 19:40:07');
INSERT INTO `arch_role_fun_permission` VALUES (2357, 73, 142, '2023-07-31 19:40:08', '2023-07-31 19:40:08');
INSERT INTO `arch_role_fun_permission` VALUES (2358, 73, 183, '2023-07-31 19:40:08', '2023-07-31 19:40:08');
INSERT INTO `arch_role_fun_permission` VALUES (2359, 73, 184, '2023-07-31 19:40:08', '2023-07-31 19:40:08');
INSERT INTO `arch_role_fun_permission` VALUES (2360, 73, 185, '2023-07-31 19:40:08', '2023-07-31 19:40:08');
INSERT INTO `arch_role_fun_permission` VALUES (2361, 73, 186, '2023-07-31 19:40:09', '2023-07-31 19:40:09');
INSERT INTO `arch_role_fun_permission` VALUES (2362, 73, 143, '2023-07-31 19:40:09', '2023-07-31 19:40:09');
INSERT INTO `arch_role_fun_permission` VALUES (2363, 73, 144, '2023-07-31 19:40:09', '2023-07-31 19:40:09');
INSERT INTO `arch_role_fun_permission` VALUES (2364, 73, 145, '2023-07-31 19:40:09', '2023-07-31 19:40:09');
INSERT INTO `arch_role_fun_permission` VALUES (2365, 73, 146, '2023-07-31 19:40:09', '2023-07-31 19:40:09');
INSERT INTO `arch_role_fun_permission` VALUES (2366, 73, 147, '2023-07-31 19:40:10', '2023-07-31 19:40:10');
INSERT INTO `arch_role_fun_permission` VALUES (2367, 73, 148, '2023-07-31 19:40:10', '2023-07-31 19:40:10');
INSERT INTO `arch_role_fun_permission` VALUES (2368, 73, 149, '2023-07-31 19:40:10', '2023-07-31 19:40:10');
INSERT INTO `arch_role_fun_permission` VALUES (2369, 73, 150, '2023-07-31 19:40:10', '2023-07-31 19:40:10');
INSERT INTO `arch_role_fun_permission` VALUES (2370, 73, 151, '2023-07-31 19:40:11', '2023-07-31 19:40:11');
INSERT INTO `arch_role_fun_permission` VALUES (2371, 73, 85, '2023-07-31 19:41:45', '2023-07-31 19:41:45');
INSERT INTO `arch_role_fun_permission` VALUES (2372, 73, 86, '2023-07-31 19:41:45', '2023-07-31 19:41:45');
INSERT INTO `arch_role_fun_permission` VALUES (2373, 73, 87, '2023-07-31 19:41:46', '2023-07-31 19:41:46');
INSERT INTO `arch_role_fun_permission` VALUES (2374, 73, 88, '2023-07-31 19:41:46', '2023-07-31 19:41:46');
INSERT INTO `arch_role_fun_permission` VALUES (2375, 73, 181, '2023-07-31 19:41:46', '2023-07-31 19:41:46');
INSERT INTO `arch_role_fun_permission` VALUES (2376, 73, 89, '2023-07-31 19:41:46', '2023-07-31 19:41:46');
INSERT INTO `arch_role_fun_permission` VALUES (2377, 73, 90, '2023-07-31 19:41:46', '2023-07-31 19:41:46');
INSERT INTO `arch_role_fun_permission` VALUES (2378, 73, 91, '2023-07-31 19:41:47', '2023-07-31 19:41:47');
INSERT INTO `arch_role_fun_permission` VALUES (2379, 73, 92, '2023-07-31 19:41:47', '2023-07-31 19:41:47');
INSERT INTO `arch_role_fun_permission` VALUES (2380, 73, 93, '2023-07-31 19:41:47', '2023-07-31 19:41:47');
INSERT INTO `arch_role_fun_permission` VALUES (2381, 73, 94, '2023-07-31 19:41:47', '2023-07-31 19:41:47');
INSERT INTO `arch_role_fun_permission` VALUES (2382, 73, 95, '2023-07-31 19:41:47', '2023-07-31 19:41:47');
INSERT INTO `arch_role_fun_permission` VALUES (2383, 73, 96, '2023-07-31 19:41:48', '2023-07-31 19:41:48');
INSERT INTO `arch_role_fun_permission` VALUES (2384, 73, 97, '2023-07-31 19:41:48', '2023-07-31 19:41:48');
INSERT INTO `arch_role_fun_permission` VALUES (2385, 73, 98, '2023-07-31 19:41:48', '2023-07-31 19:41:48');
INSERT INTO `arch_role_fun_permission` VALUES (2386, 73, 99, '2023-07-31 19:41:48', '2023-07-31 19:41:48');
INSERT INTO `arch_role_fun_permission` VALUES (2387, 73, 100, '2023-07-31 19:41:48', '2023-07-31 19:41:48');
INSERT INTO `arch_role_fun_permission` VALUES (2388, 73, 101, '2023-07-31 19:41:48', '2023-07-31 19:41:48');
INSERT INTO `arch_role_fun_permission` VALUES (2389, 73, 102, '2023-07-31 19:41:49', '2023-07-31 19:41:49');
INSERT INTO `arch_role_fun_permission` VALUES (2390, 73, 103, '2023-07-31 19:41:49', '2023-07-31 19:41:49');
INSERT INTO `arch_role_fun_permission` VALUES (2391, 73, 104, '2023-07-31 19:41:49', '2023-07-31 19:41:49');
INSERT INTO `arch_role_fun_permission` VALUES (2392, 73, 182, '2023-07-31 19:41:49', '2023-07-31 19:41:49');
INSERT INTO `arch_role_fun_permission` VALUES (2393, 73, 105, '2023-07-31 19:41:49', '2023-07-31 19:41:49');
INSERT INTO `arch_role_fun_permission` VALUES (2394, 73, 106, '2023-07-31 19:41:50', '2023-07-31 19:41:50');
INSERT INTO `arch_role_fun_permission` VALUES (2395, 73, 107, '2023-07-31 19:41:50', '2023-07-31 19:41:50');
INSERT INTO `arch_role_fun_permission` VALUES (2396, 73, 108, '2023-07-31 19:41:50', '2023-07-31 19:41:50');
INSERT INTO `arch_role_fun_permission` VALUES (2397, 73, 109, '2023-07-31 19:41:50', '2023-07-31 19:41:50');
INSERT INTO `arch_role_fun_permission` VALUES (2398, 73, 110, '2023-07-31 19:41:50', '2023-07-31 19:41:50');
INSERT INTO `arch_role_fun_permission` VALUES (2399, 73, 111, '2023-07-31 19:41:51', '2023-07-31 19:41:51');
INSERT INTO `arch_role_fun_permission` VALUES (2400, 73, 112, '2023-07-31 19:41:51', '2023-07-31 19:41:51');
INSERT INTO `arch_role_fun_permission` VALUES (2401, 73, 113, '2023-07-31 19:41:51', '2023-07-31 19:41:51');
INSERT INTO `arch_role_fun_permission` VALUES (2402, 73, 114, '2023-07-31 19:41:51', '2023-07-31 19:41:51');
INSERT INTO `arch_role_fun_permission` VALUES (2403, 73, 115, '2023-07-31 19:41:51', '2023-07-31 19:41:51');
INSERT INTO `arch_role_fun_permission` VALUES (2404, 73, 116, '2023-07-31 19:41:51', '2023-07-31 19:41:51');
INSERT INTO `arch_role_fun_permission` VALUES (2405, 73, 117, '2023-07-31 19:41:52', '2023-07-31 19:41:52');
INSERT INTO `arch_role_fun_permission` VALUES (2406, 73, 152, '2023-07-31 19:41:52', '2023-07-31 19:41:52');
INSERT INTO `arch_role_fun_permission` VALUES (2407, 73, 153, '2023-07-31 19:41:52', '2023-07-31 19:41:52');
INSERT INTO `arch_role_fun_permission` VALUES (2408, 73, 154, '2023-07-31 19:41:52', '2023-07-31 19:41:52');
INSERT INTO `arch_role_fun_permission` VALUES (2409, 73, 180, '2023-07-31 19:41:53', '2023-07-31 19:41:53');
INSERT INTO `arch_role_fun_permission` VALUES (2410, 73, 155, '2023-07-31 19:41:53', '2023-07-31 19:41:53');
INSERT INTO `arch_role_fun_permission` VALUES (2411, 73, 156, '2023-07-31 19:41:53', '2023-07-31 19:41:53');
INSERT INTO `arch_role_fun_permission` VALUES (2412, 73, 157, '2023-07-31 19:41:54', '2023-07-31 19:41:54');
INSERT INTO `arch_role_fun_permission` VALUES (2413, 73, 158, '2023-07-31 19:41:54', '2023-07-31 19:41:54');
INSERT INTO `arch_role_fun_permission` VALUES (2414, 73, 159, '2023-07-31 19:41:54', '2023-07-31 19:41:54');
INSERT INTO `arch_role_fun_permission` VALUES (2415, 73, 160, '2023-07-31 19:41:54', '2023-07-31 19:41:54');
INSERT INTO `arch_role_fun_permission` VALUES (2416, 73, 161, '2023-07-31 19:41:55', '2023-07-31 19:41:55');
INSERT INTO `arch_role_fun_permission` VALUES (2417, 73, 162, '2023-07-31 19:41:55', '2023-07-31 19:41:55');
INSERT INTO `arch_role_fun_permission` VALUES (2418, 73, 163, '2023-07-31 19:41:55', '2023-07-31 19:41:55');
INSERT INTO `arch_role_fun_permission` VALUES (2419, 73, 164, '2023-07-31 19:41:55', '2023-07-31 19:41:55');
INSERT INTO `arch_role_fun_permission` VALUES (2420, 73, 165, '2023-07-31 19:41:56', '2023-07-31 19:41:56');
INSERT INTO `arch_role_fun_permission` VALUES (2421, 73, 166, '2023-07-31 19:41:56', '2023-07-31 19:41:56');
INSERT INTO `arch_role_fun_permission` VALUES (2422, 73, 176, '2023-07-31 19:41:56', '2023-07-31 19:41:56');
INSERT INTO `arch_role_fun_permission` VALUES (2423, 73, 177, '2023-07-31 19:41:56', '2023-07-31 19:41:56');
INSERT INTO `arch_role_fun_permission` VALUES (2424, 73, 178, '2023-07-31 19:41:56', '2023-07-31 19:41:56');
INSERT INTO `arch_role_fun_permission` VALUES (2425, 73, 179, '2023-07-31 19:41:57', '2023-07-31 19:41:57');
INSERT INTO `arch_role_fun_permission` VALUES (2426, 73, 167, '2023-07-31 19:41:57', '2023-07-31 19:41:57');
INSERT INTO `arch_role_fun_permission` VALUES (2427, 73, 168, '2023-07-31 19:41:57', '2023-07-31 19:41:57');
INSERT INTO `arch_role_fun_permission` VALUES (2428, 73, 169, '2023-07-31 19:41:57', '2023-07-31 19:41:57');
INSERT INTO `arch_role_fun_permission` VALUES (2429, 73, 170, '2023-07-31 19:41:57', '2023-07-31 19:41:57');
INSERT INTO `arch_role_fun_permission` VALUES (2430, 73, 171, '2023-07-31 19:41:57', '2023-07-31 19:41:57');
INSERT INTO `arch_role_fun_permission` VALUES (2431, 73, 172, '2023-07-31 19:41:58', '2023-07-31 19:41:58');
INSERT INTO `arch_role_fun_permission` VALUES (2432, 73, 173, '2023-07-31 19:41:58', '2023-07-31 19:41:58');
INSERT INTO `arch_role_fun_permission` VALUES (2433, 73, 174, '2023-07-31 19:41:58', '2023-07-31 19:41:58');
INSERT INTO `arch_role_fun_permission` VALUES (2434, 73, 175, '2023-07-31 19:41:58', '2023-07-31 19:41:58');
INSERT INTO `arch_role_fun_permission` VALUES (2446, 72, 118, '2023-08-07 15:21:50', '2023-08-07 15:21:50');
INSERT INTO `arch_role_fun_permission` VALUES (2447, 72, 119, '2023-08-07 15:21:51', '2023-08-07 15:21:51');
INSERT INTO `arch_role_fun_permission` VALUES (2448, 72, 120, '2023-08-07 15:21:51', '2023-08-07 15:21:51');
INSERT INTO `arch_role_fun_permission` VALUES (2449, 72, 121, '2023-08-07 15:21:51', '2023-08-07 15:21:51');
INSERT INTO `arch_role_fun_permission` VALUES (2450, 72, 122, '2023-08-07 15:21:51', '2023-08-07 15:21:51');
INSERT INTO `arch_role_fun_permission` VALUES (2451, 72, 123, '2023-08-07 15:21:52', '2023-08-07 15:21:52');
INSERT INTO `arch_role_fun_permission` VALUES (2452, 72, 124, '2023-08-07 15:21:52', '2023-08-07 15:21:52');
INSERT INTO `arch_role_fun_permission` VALUES (2453, 72, 125, '2023-08-07 15:21:52', '2023-08-07 15:21:52');
INSERT INTO `arch_role_fun_permission` VALUES (2454, 72, 126, '2023-08-07 15:21:52', '2023-08-07 15:21:52');
INSERT INTO `arch_role_fun_permission` VALUES (2455, 72, 127, '2023-08-07 15:21:53', '2023-08-07 15:21:53');
INSERT INTO `arch_role_fun_permission` VALUES (2456, 72, 128, '2023-08-07 15:21:53', '2023-08-07 15:21:53');
INSERT INTO `arch_role_fun_permission` VALUES (2457, 72, 129, '2023-08-07 15:21:53', '2023-08-07 15:21:53');
INSERT INTO `arch_role_fun_permission` VALUES (2458, 72, 130, '2023-08-07 15:21:53', '2023-08-07 15:21:53');
INSERT INTO `arch_role_fun_permission` VALUES (2459, 72, 131, '2023-08-07 15:21:53', '2023-08-07 15:21:53');
INSERT INTO `arch_role_fun_permission` VALUES (2460, 72, 132, '2023-08-07 15:21:53', '2023-08-07 15:21:53');
INSERT INTO `arch_role_fun_permission` VALUES (2461, 72, 133, '2023-08-07 15:21:54', '2023-08-07 15:21:54');
INSERT INTO `arch_role_fun_permission` VALUES (2462, 72, 134, '2023-08-07 15:21:54', '2023-08-07 15:21:54');
INSERT INTO `arch_role_fun_permission` VALUES (2463, 72, 135, '2023-08-07 15:21:54', '2023-08-07 15:21:54');
INSERT INTO `arch_role_fun_permission` VALUES (2464, 72, 136, '2023-08-07 15:21:54', '2023-08-07 15:21:54');
INSERT INTO `arch_role_fun_permission` VALUES (2465, 72, 137, '2023-08-07 15:21:54', '2023-08-07 15:21:54');
INSERT INTO `arch_role_fun_permission` VALUES (2466, 72, 138, '2023-08-07 15:21:54', '2023-08-07 15:21:54');
INSERT INTO `arch_role_fun_permission` VALUES (2467, 72, 139, '2023-08-07 15:21:55', '2023-08-07 15:21:55');
INSERT INTO `arch_role_fun_permission` VALUES (2468, 72, 140, '2023-08-07 15:21:55', '2023-08-07 15:21:55');
INSERT INTO `arch_role_fun_permission` VALUES (2469, 72, 141, '2023-08-07 15:21:55', '2023-08-07 15:21:55');
INSERT INTO `arch_role_fun_permission` VALUES (2470, 72, 142, '2023-08-07 15:21:55', '2023-08-07 15:21:55');
INSERT INTO `arch_role_fun_permission` VALUES (2473, 72, 185, '2023-08-07 15:21:56', '2023-08-07 15:21:56');
INSERT INTO `arch_role_fun_permission` VALUES (2475, 72, 143, '2023-08-07 15:21:56', '2023-08-07 15:21:56');
INSERT INTO `arch_role_fun_permission` VALUES (2476, 72, 144, '2023-08-07 15:21:56', '2023-08-07 15:21:56');
INSERT INTO `arch_role_fun_permission` VALUES (2477, 72, 145, '2023-08-07 15:21:56', '2023-08-07 15:21:56');
INSERT INTO `arch_role_fun_permission` VALUES (2478, 72, 146, '2023-08-07 15:21:57', '2023-08-07 15:21:57');
INSERT INTO `arch_role_fun_permission` VALUES (2479, 72, 147, '2023-08-07 15:21:57', '2023-08-07 15:21:57');
INSERT INTO `arch_role_fun_permission` VALUES (2480, 72, 148, '2023-08-07 15:21:57', '2023-08-07 15:21:57');
INSERT INTO `arch_role_fun_permission` VALUES (2481, 72, 149, '2023-08-07 15:21:57', '2023-08-07 15:21:57');
INSERT INTO `arch_role_fun_permission` VALUES (2482, 72, 150, '2023-08-07 15:21:57', '2023-08-07 15:21:57');
INSERT INTO `arch_role_fun_permission` VALUES (2483, 72, 151, '2023-08-07 15:21:57', '2023-08-07 15:21:57');
INSERT INTO `arch_role_fun_permission` VALUES (2491, 76, 188, '2023-11-01 14:34:35', '2023-11-01 14:34:35');
INSERT INTO `arch_role_fun_permission` VALUES (2492, 76, 187, '2023-11-01 14:34:35', '2023-11-01 14:34:35');
INSERT INTO `arch_role_fun_permission` VALUES (2493, 78, 181, '2023-11-01 18:53:01', '2023-11-01 18:53:01');

-- ----------------------------
-- Table structure for arch_role_lib_permission
-- ----------------------------
DROP TABLE IF EXISTS `arch_role_lib_permission`;
CREATE TABLE `arch_role_lib_permission`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ROLE_ID` int NULL DEFAULT NULL,
  `LIB_ID` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690138873400`(`ID` ASC) USING BTREE,
  INDEX `LIB_ID2023`(`LIB_ID` ASC) USING BTREE,
  INDEX `ROLE_ID2023`(`ROLE_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2559 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色档案库权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_role_lib_permission
-- ----------------------------
INSERT INTO `arch_role_lib_permission` VALUES (1, 16, 2729, '2022-08-09 11:30:25', '2022-08-09 11:30:25');
INSERT INTO `arch_role_lib_permission` VALUES (6, 1, 6243, '2023-01-12 17:56:50', '2023-01-12 17:56:50');
INSERT INTO `arch_role_lib_permission` VALUES (7, 1, 6244, '2023-01-12 17:56:50', '2023-01-12 17:56:50');
INSERT INTO `arch_role_lib_permission` VALUES (8, 1, 6245, '2023-01-12 17:56:50', '2023-01-12 17:56:50');
INSERT INTO `arch_role_lib_permission` VALUES (12, 7, 6243, '2023-01-12 18:02:56', '2023-01-12 18:02:56');
INSERT INTO `arch_role_lib_permission` VALUES (13, 7, 6244, '2023-01-12 18:02:56', '2023-01-12 18:02:56');
INSERT INTO `arch_role_lib_permission` VALUES (14, 7, 6245, '2023-01-12 18:02:56', '2023-01-12 18:02:56');
INSERT INTO `arch_role_lib_permission` VALUES (15, 7, 6508, '2023-01-12 18:02:56', '2023-01-12 18:02:56');
INSERT INTO `arch_role_lib_permission` VALUES (16, 7, 6509, '2023-01-12 18:02:56', '2023-01-12 18:02:56');
INSERT INTO `arch_role_lib_permission` VALUES (17, 7, 6510, '2023-01-12 18:02:56', '2023-01-12 18:02:56');
INSERT INTO `arch_role_lib_permission` VALUES (18, 7, 6246, '2023-01-12 18:03:41', '2023-01-12 18:03:41');
INSERT INTO `arch_role_lib_permission` VALUES (19, 7, 6247, '2023-01-12 18:03:41', '2023-01-12 18:03:41');
INSERT INTO `arch_role_lib_permission` VALUES (20, 7, 6248, '2023-01-12 18:03:41', '2023-01-12 18:03:41');
INSERT INTO `arch_role_lib_permission` VALUES (21, 7, 6250, '2023-01-12 18:04:55', '2023-01-12 18:04:55');
INSERT INTO `arch_role_lib_permission` VALUES (22, 7, 6251, '2023-01-12 18:04:55', '2023-01-12 18:04:55');
INSERT INTO `arch_role_lib_permission` VALUES (23, 7, 6256, '2023-01-12 18:04:55', '2023-01-12 18:04:55');
INSERT INTO `arch_role_lib_permission` VALUES (24, 7, 6438, '2023-01-12 18:04:55', '2023-01-12 18:04:55');
INSERT INTO `arch_role_lib_permission` VALUES (25, 7, 6452, '2023-01-12 18:04:55', '2023-01-12 18:04:55');
INSERT INTO `arch_role_lib_permission` VALUES (26, 7, 6252, '2023-01-12 18:04:55', '2023-01-12 18:04:55');
INSERT INTO `arch_role_lib_permission` VALUES (27, 7, 6325, '2023-01-12 18:04:55', '2023-01-12 18:04:55');
INSERT INTO `arch_role_lib_permission` VALUES (28, 7, 6371, '2023-01-12 18:04:55', '2023-01-12 18:04:55');
INSERT INTO `arch_role_lib_permission` VALUES (29, 7, 6378, '2023-01-12 18:04:55', '2023-01-12 18:04:55');
INSERT INTO `arch_role_lib_permission` VALUES (30, 7, 6385, '2023-01-12 18:04:56', '2023-01-12 18:04:56');
INSERT INTO `arch_role_lib_permission` VALUES (31, 7, 6253, '2023-01-12 18:07:01', '2023-01-12 18:07:01');
INSERT INTO `arch_role_lib_permission` VALUES (32, 7, 6254, '2023-01-12 18:07:01', '2023-01-12 18:07:01');
INSERT INTO `arch_role_lib_permission` VALUES (33, 7, 6318, '2023-01-12 18:07:01', '2023-01-12 18:07:01');
INSERT INTO `arch_role_lib_permission` VALUES (34, 7, 6332, '2023-01-12 18:07:01', '2023-01-12 18:07:01');
INSERT INTO `arch_role_lib_permission` VALUES (35, 7, 6255, '2023-01-12 18:07:01', '2023-01-12 18:07:01');
INSERT INTO `arch_role_lib_permission` VALUES (36, 7, 6392, '2023-01-12 18:07:02', '2023-01-12 18:07:02');
INSERT INTO `arch_role_lib_permission` VALUES (37, 7, 6399, '2023-01-12 18:07:02', '2023-01-12 18:07:02');
INSERT INTO `arch_role_lib_permission` VALUES (64, 3, 6508, '2023-01-12 20:37:37', '2023-01-12 20:37:37');
INSERT INTO `arch_role_lib_permission` VALUES (65, 3, 6509, '2023-01-12 20:37:37', '2023-01-12 20:37:37');
INSERT INTO `arch_role_lib_permission` VALUES (66, 3, 6510, '2023-01-12 20:37:37', '2023-01-12 20:37:37');
INSERT INTO `arch_role_lib_permission` VALUES (67, 12, 6244, '2023-06-15 15:36:49', '2023-06-15 15:36:49');
INSERT INTO `arch_role_lib_permission` VALUES (68, 12, 6518, '2023-06-15 15:36:49', '2023-06-15 15:36:49');
INSERT INTO `arch_role_lib_permission` VALUES (69, 12, 7378, '2023-06-15 15:36:50', '2023-06-15 15:36:50');
INSERT INTO `arch_role_lib_permission` VALUES (70, 15, 6243, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (71, 15, 6244, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (72, 15, 6518, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (73, 15, 7378, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (74, 15, 6245, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (75, 15, 7352, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (76, 15, 6246, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (77, 15, 6247, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (78, 15, 7313, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (79, 15, 7326, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (80, 15, 6248, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (81, 15, 7371, '2023-06-15 18:07:14', '2023-06-15 18:07:14');
INSERT INTO `arch_role_lib_permission` VALUES (105, 15, 6250, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (106, 15, 6251, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (107, 15, 6256, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (108, 15, 6252, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (109, 15, 6325, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (110, 15, 6371, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (111, 15, 6378, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (112, 15, 6385, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (113, 15, 6253, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (114, 15, 6254, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (115, 15, 6318, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (116, 15, 6332, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (117, 15, 6255, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (118, 15, 6392, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (119, 15, 6399, '2023-06-16 10:18:40', '2023-06-16 10:18:40');
INSERT INTO `arch_role_lib_permission` VALUES (120, 12, 6243, '2023-06-16 16:01:39', '2023-06-16 16:01:39');
INSERT INTO `arch_role_lib_permission` VALUES (121, 17, 6243, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (122, 17, 6244, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (123, 17, 6518, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (124, 17, 7378, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (125, 17, 6245, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (126, 17, 7352, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (127, 17, 6246, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (128, 17, 6247, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (129, 17, 7313, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (130, 17, 7326, '2023-06-16 17:30:44', '2023-06-16 17:30:44');
INSERT INTO `arch_role_lib_permission` VALUES (131, 17, 6248, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (132, 17, 7371, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (133, 17, 6250, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (134, 17, 6251, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (135, 17, 6256, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (136, 17, 6252, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (137, 17, 6325, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (138, 17, 6371, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (139, 17, 6378, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (140, 17, 6385, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (141, 17, 6253, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (142, 17, 6254, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (143, 17, 6318, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (144, 17, 6332, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (145, 17, 6255, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (146, 17, 6392, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (147, 17, 6399, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (148, 17, 6264, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (149, 17, 6265, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (150, 17, 6311, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (151, 17, 6266, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (152, 17, 6497, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (153, 17, 6511, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (154, 17, 6267, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (155, 17, 6268, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (156, 17, 6284, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (157, 17, 6291, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (158, 17, 6269, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (159, 17, 16914, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (160, 17, 6278, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (161, 17, 6279, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (162, 17, 6409, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (163, 17, 6280, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (164, 17, 9405, '2023-06-16 17:30:45', '2023-06-16 17:30:45');
INSERT INTO `arch_role_lib_permission` VALUES (165, 17, 9446, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (166, 17, 9503, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (167, 17, 6281, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (168, 17, 6282, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (169, 17, 6484, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (170, 17, 6283, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (171, 17, 48709, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (172, 17, 48710, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (173, 17, 48711, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (174, 17, 48784, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (175, 17, 48857, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (176, 17, 48930, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (177, 17, 49003, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (178, 17, 49076, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (179, 17, 49149, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (180, 17, 49222, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (181, 17, 49295, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (182, 17, 49368, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (183, 17, 49441, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (184, 17, 49514, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (185, 17, 49587, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (186, 17, 49660, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (187, 17, 49733, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (188, 17, 49806, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (189, 17, 49879, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (190, 17, 49952, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (191, 17, 50025, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (192, 17, 50098, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (193, 17, 50171, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (194, 17, 50244, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (195, 17, 50317, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (196, 17, 50390, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (197, 17, 50463, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (198, 17, 50536, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (199, 17, 50609, '2023-06-16 17:30:46', '2023-06-16 17:30:46');
INSERT INTO `arch_role_lib_permission` VALUES (200, 17, 50682, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (201, 17, 50755, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (202, 17, 50828, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (203, 17, 50829, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (204, 17, 50902, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (205, 17, 50975, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (206, 17, 51048, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (207, 17, 51121, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (208, 17, 51194, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (209, 17, 51267, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (210, 17, 51340, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (211, 17, 51413, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (212, 17, 51486, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (213, 17, 51559, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (214, 17, 51632, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (215, 17, 51705, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (216, 17, 51778, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (217, 17, 51851, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (218, 17, 51924, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (219, 17, 51997, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (220, 17, 52070, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (221, 17, 52143, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (222, 17, 52216, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (223, 17, 52289, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (224, 17, 52362, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (225, 17, 52435, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (226, 17, 52508, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (227, 17, 52581, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (228, 17, 52654, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (229, 17, 52727, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (230, 17, 52800, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (231, 17, 52873, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (232, 17, 44472, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (233, 17, 44473, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (234, 17, 44474, '2023-06-16 17:30:47', '2023-06-16 17:30:47');
INSERT INTO `arch_role_lib_permission` VALUES (235, 17, 44547, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (236, 17, 44620, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (237, 17, 44693, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (238, 17, 44766, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (239, 17, 44839, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (240, 17, 44912, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (241, 17, 44985, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (242, 17, 45058, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (243, 17, 45131, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (244, 17, 45204, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (245, 17, 45277, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (246, 17, 45350, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (247, 17, 45423, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (248, 17, 45496, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (249, 17, 45569, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (250, 17, 45642, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (251, 17, 45715, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (252, 17, 45788, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (253, 17, 45861, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (254, 17, 45934, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (255, 17, 46007, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (256, 17, 46080, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (257, 17, 46153, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (258, 17, 46226, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (259, 17, 46299, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (260, 17, 46372, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (261, 17, 46445, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (262, 17, 46518, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (263, 17, 46591, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (264, 17, 46592, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (265, 17, 46665, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (266, 17, 46738, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (267, 17, 46811, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (268, 17, 46884, '2023-06-16 17:30:48', '2023-06-16 17:30:48');
INSERT INTO `arch_role_lib_permission` VALUES (269, 17, 46957, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (270, 17, 47030, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (271, 17, 47103, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (272, 17, 47176, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (273, 17, 47249, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (274, 17, 47322, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (275, 17, 47395, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (276, 17, 47468, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (277, 17, 47541, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (278, 17, 47614, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (279, 17, 47687, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (280, 17, 47760, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (281, 17, 47833, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (282, 17, 47906, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (283, 17, 47979, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (284, 17, 48052, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (285, 17, 48125, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (286, 17, 48198, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (287, 17, 48271, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (288, 17, 48344, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (289, 17, 48417, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (290, 17, 48490, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (291, 17, 48563, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (292, 17, 48636, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (293, 17, 32364, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (294, 17, 32367, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (295, 17, 32370, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (296, 17, 32576, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (297, 17, 32782, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (298, 17, 32989, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (299, 17, 33200, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (300, 17, 33409, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (301, 17, 33616, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (302, 17, 33829, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (303, 17, 34040, '2023-06-16 17:30:49', '2023-06-16 17:30:49');
INSERT INTO `arch_role_lib_permission` VALUES (304, 17, 34261, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (305, 17, 34481, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (306, 17, 34696, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (307, 17, 34907, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (308, 17, 35112, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (309, 17, 35320, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (310, 17, 35527, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (311, 17, 35740, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (312, 17, 35961, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (313, 17, 36169, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (314, 17, 36394, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (315, 17, 36603, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (316, 17, 36812, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (317, 17, 37021, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (318, 17, 37232, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (319, 17, 37447, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (320, 17, 37660, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (321, 17, 37872, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (322, 17, 38084, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (323, 17, 38308, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (324, 17, 38517, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (325, 17, 38519, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (326, 17, 38734, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (327, 17, 38948, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (328, 17, 39163, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (329, 17, 39370, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (330, 17, 39589, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (331, 17, 39800, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (332, 17, 40017, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (333, 17, 40230, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (334, 17, 40439, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (335, 17, 40645, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (336, 17, 40850, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (337, 17, 41054, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (338, 17, 41267, '2023-06-16 17:30:50', '2023-06-16 17:30:50');
INSERT INTO `arch_role_lib_permission` VALUES (339, 17, 41478, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (340, 17, 41691, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (341, 17, 41902, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (342, 17, 42120, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (343, 17, 42329, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (344, 17, 42539, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (345, 17, 42754, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (346, 17, 42974, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (347, 17, 43181, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (348, 17, 43391, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (349, 17, 43608, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (350, 17, 43815, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (351, 17, 43990, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (352, 17, 44133, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (353, 17, 44274, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (354, 17, 31879, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (355, 17, 31882, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (356, 17, 31885, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (357, 17, 32110, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (358, 17, 32334, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (359, 17, 32563, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (360, 17, 32803, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (361, 17, 33025, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (362, 17, 33248, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (363, 17, 33472, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (364, 17, 33703, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (365, 17, 33917, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (366, 17, 34136, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (367, 17, 34362, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (368, 17, 34583, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (369, 17, 34812, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (370, 17, 35041, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (371, 17, 35268, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (372, 17, 35500, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (373, 17, 35716, '2023-06-16 17:30:51', '2023-06-16 17:30:51');
INSERT INTO `arch_role_lib_permission` VALUES (374, 17, 35933, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (375, 17, 36158, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (376, 17, 36370, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (377, 17, 36590, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (378, 17, 36814, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (379, 17, 37040, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (380, 17, 37260, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (381, 17, 37481, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (382, 17, 37705, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (383, 17, 37926, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (384, 17, 38150, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (385, 17, 38363, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (386, 17, 38365, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (387, 17, 38587, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (388, 17, 38813, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (389, 17, 39036, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (390, 17, 39260, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (391, 17, 39480, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (392, 17, 39703, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (393, 17, 39927, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (394, 17, 40150, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (395, 17, 40373, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (396, 17, 40596, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (397, 17, 40811, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (398, 17, 41039, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (399, 17, 41263, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (400, 17, 41486, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (401, 17, 41709, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (402, 17, 41931, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (403, 17, 42152, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (404, 17, 42374, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (405, 17, 42599, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (406, 17, 42820, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (407, 17, 43043, '2023-06-16 17:30:52', '2023-06-16 17:30:52');
INSERT INTO `arch_role_lib_permission` VALUES (408, 17, 43269, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (409, 17, 43487, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (410, 17, 43708, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (411, 17, 43929, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (412, 17, 44078, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (413, 17, 44230, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (414, 17, 44381, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (415, 17, 31008, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (416, 17, 31011, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (417, 17, 31014, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (418, 17, 31241, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (419, 17, 31458, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (420, 17, 31677, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (421, 17, 31899, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (422, 17, 32121, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (423, 17, 32348, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (424, 17, 32568, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (425, 17, 32785, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (426, 17, 33009, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (427, 17, 33237, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (428, 17, 33459, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (429, 17, 33680, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (430, 17, 33909, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (431, 17, 34131, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (432, 17, 34343, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (433, 17, 34563, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (434, 17, 34777, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (435, 17, 35000, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (436, 17, 35221, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (437, 17, 35441, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (438, 17, 35671, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (439, 17, 35889, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (440, 17, 36112, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (441, 17, 36340, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (442, 17, 36561, '2023-06-16 17:30:53', '2023-06-16 17:30:53');
INSERT INTO `arch_role_lib_permission` VALUES (443, 17, 36785, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (444, 17, 37009, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (445, 17, 37231, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (446, 17, 37454, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (447, 17, 37457, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (448, 17, 37680, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (449, 17, 37903, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (450, 17, 38124, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (451, 17, 38348, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (452, 17, 38571, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (453, 17, 38788, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (454, 17, 39010, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (455, 17, 39232, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (456, 17, 39451, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (457, 17, 39674, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (458, 17, 39892, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (459, 17, 40115, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (460, 17, 40335, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (461, 17, 40565, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (462, 17, 40803, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (463, 17, 41028, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (464, 17, 41250, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (465, 17, 41472, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (466, 17, 41695, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (467, 17, 41918, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (468, 17, 42136, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (469, 17, 42363, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (470, 17, 42586, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (471, 17, 42807, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (472, 17, 43026, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (473, 17, 43246, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (474, 17, 43474, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (475, 17, 43695, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (476, 17, 19947, '2023-06-16 17:30:54', '2023-06-16 17:30:54');
INSERT INTO `arch_role_lib_permission` VALUES (477, 17, 19950, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (478, 17, 19953, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (479, 17, 20171, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (480, 17, 20386, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (481, 17, 20598, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (482, 17, 20806, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (483, 17, 21015, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (484, 17, 21230, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (485, 17, 21495, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (486, 17, 21730, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (487, 17, 21949, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (488, 17, 22160, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (489, 17, 22370, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (490, 17, 22579, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (491, 17, 22778, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (492, 17, 22991, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (493, 17, 23207, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (494, 17, 23422, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (495, 17, 23631, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (496, 17, 23845, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (497, 17, 24056, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (498, 17, 24272, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (499, 17, 24493, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (500, 17, 24700, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (501, 17, 24912, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (502, 17, 25127, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (503, 17, 25339, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (504, 17, 25549, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (505, 17, 25759, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (506, 17, 25969, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (507, 17, 26178, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (508, 17, 26181, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (509, 17, 26398, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (510, 17, 26615, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (511, 17, 26825, '2023-06-16 17:30:55', '2023-06-16 17:30:55');
INSERT INTO `arch_role_lib_permission` VALUES (512, 17, 27050, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (513, 17, 27269, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (514, 17, 27477, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (515, 17, 27680, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (516, 17, 27886, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (517, 17, 28095, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (518, 17, 28300, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (519, 17, 28519, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (520, 17, 28728, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (521, 17, 28939, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (522, 17, 29157, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (523, 17, 29362, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (524, 17, 29591, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (525, 17, 29813, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (526, 17, 30021, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (527, 17, 30229, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (528, 17, 30455, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (529, 17, 30664, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (530, 17, 30876, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (531, 17, 31088, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (532, 17, 31294, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (533, 17, 31511, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (534, 17, 31730, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (535, 17, 31948, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (536, 17, 32157, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (537, 17, 19269, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (538, 17, 19271, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (539, 17, 19273, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (540, 17, 19422, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (541, 17, 19570, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (542, 17, 19717, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (543, 17, 19863, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (544, 17, 20043, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (545, 17, 20263, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (546, 17, 20487, '2023-06-16 17:30:56', '2023-06-16 17:30:56');
INSERT INTO `arch_role_lib_permission` VALUES (547, 17, 20716, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (548, 17, 20936, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (549, 17, 21159, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (550, 17, 21417, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (551, 17, 21671, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (552, 17, 21890, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (553, 17, 22107, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (554, 17, 22332, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (555, 17, 22555, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (556, 17, 22770, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (557, 17, 22992, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (558, 17, 23211, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (559, 17, 23424, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (560, 17, 23658, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (561, 17, 23890, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (562, 17, 24110, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (563, 17, 24333, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (564, 17, 24553, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (565, 17, 24771, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (566, 17, 24985, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (567, 17, 25211, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (568, 17, 25427, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (569, 17, 25430, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (570, 17, 25660, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (571, 17, 25885, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (572, 17, 26104, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (573, 17, 26325, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (574, 17, 26544, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (575, 17, 26764, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (576, 17, 26982, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (577, 17, 27198, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (578, 17, 27429, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (579, 17, 27658, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (580, 17, 27882, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (581, 17, 28108, '2023-06-16 17:30:57', '2023-06-16 17:30:57');
INSERT INTO `arch_role_lib_permission` VALUES (582, 17, 28329, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (583, 17, 28548, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (584, 17, 28775, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (585, 17, 28996, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (586, 17, 29210, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (587, 17, 29433, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (588, 17, 29659, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (589, 17, 29884, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (590, 17, 30102, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (591, 17, 30325, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (592, 17, 30541, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (593, 17, 30767, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (594, 17, 30995, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (595, 17, 31217, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (596, 17, 31436, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (597, 17, 31661, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (598, 17, 18974, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (599, 17, 18975, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (600, 17, 18976, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (601, 17, 19049, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (602, 17, 19122, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (603, 17, 19195, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (604, 17, 19270, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (605, 17, 19413, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (606, 17, 19558, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (607, 17, 19702, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (608, 17, 19848, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (609, 17, 20021, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (610, 17, 20240, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (611, 17, 20460, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (612, 17, 20678, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (613, 17, 20905, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (614, 17, 21128, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (615, 17, 21386, '2023-06-16 17:30:58', '2023-06-16 17:30:58');
INSERT INTO `arch_role_lib_permission` VALUES (616, 17, 21650, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (617, 17, 21866, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (618, 17, 22096, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (619, 17, 22319, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (620, 17, 22540, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (621, 17, 22789, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (622, 17, 23011, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (623, 17, 23234, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (624, 17, 23458, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (625, 17, 23675, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (626, 17, 23889, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (627, 17, 24109, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (628, 17, 24331, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (629, 17, 24548, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (630, 17, 24551, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (631, 17, 24794, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (632, 17, 25012, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (633, 17, 25230, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (634, 17, 25460, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (635, 17, 25680, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (636, 17, 25902, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (637, 17, 26133, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (638, 17, 26355, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (639, 17, 26572, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (640, 17, 26800, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (641, 17, 27014, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (642, 17, 27236, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (643, 17, 27455, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (644, 17, 27681, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (645, 17, 27908, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (646, 17, 28130, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (647, 17, 28364, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (648, 17, 28583, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (649, 17, 28806, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (650, 17, 29033, '2023-06-16 17:30:59', '2023-06-16 17:30:59');
INSERT INTO `arch_role_lib_permission` VALUES (651, 17, 29254, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (652, 17, 29462, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (653, 17, 29676, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (654, 17, 29903, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (655, 17, 30128, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (656, 17, 30348, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (657, 17, 30569, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (658, 17, 30789, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (659, 17, 18408, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (660, 17, 18409, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (661, 17, 18410, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (662, 17, 18459, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (663, 17, 18508, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (664, 17, 18557, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (665, 17, 18606, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (666, 17, 18655, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (667, 17, 18656, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (668, 17, 18705, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (669, 17, 18754, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (670, 17, 18803, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (671, 17, 18852, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (672, 17, 17473, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (673, 17, 17475, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (674, 17, 17478, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (675, 17, 17577, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (676, 17, 17681, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (677, 17, 17784, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (678, 17, 17888, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (679, 17, 17992, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (680, 17, 17995, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (681, 17, 18103, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (682, 17, 18214, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (683, 17, 18310, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (684, 17, 18359, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (685, 17, 17421, '2023-06-16 17:31:00', '2023-06-16 17:31:00');
INSERT INTO `arch_role_lib_permission` VALUES (686, 17, 17422, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (687, 17, 17423, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (688, 17, 17474, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (689, 17, 17571, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (690, 17, 17663, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (691, 17, 17757, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (692, 17, 17849, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (693, 17, 17851, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (694, 17, 17944, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (695, 17, 18035, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (696, 17, 18125, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (697, 17, 18211, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (698, 17, 16928, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (699, 17, 16929, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (700, 17, 16930, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (701, 17, 16979, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (702, 17, 17028, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (703, 17, 17077, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (704, 17, 17126, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (705, 17, 17175, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (706, 17, 17176, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (707, 17, 17225, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (708, 17, 17274, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (709, 17, 17323, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (710, 17, 17372, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (711, 17, 16304, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (712, 17, 16306, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (713, 17, 16308, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (714, 17, 16404, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (715, 17, 16498, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (716, 17, 16570, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (717, 17, 16619, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (718, 17, 16668, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (719, 17, 16669, '2023-06-16 17:31:01', '2023-06-16 17:31:01');
INSERT INTO `arch_role_lib_permission` VALUES (720, 17, 16718, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (721, 17, 16767, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (722, 17, 16816, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (723, 17, 16865, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (724, 17, 15521, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (725, 17, 15523, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (726, 17, 15525, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (727, 17, 15627, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (728, 17, 15729, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (729, 17, 15832, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (730, 17, 15934, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (731, 17, 16037, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (732, 17, 16039, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (733, 17, 16141, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (734, 17, 16242, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (735, 17, 16344, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (736, 17, 16445, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (737, 17, 15358, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (738, 17, 15360, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (739, 17, 15362, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (740, 17, 15455, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (741, 17, 15549, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (742, 17, 15644, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (743, 17, 15737, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (744, 17, 15831, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (745, 17, 15833, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (746, 17, 15927, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (747, 17, 16021, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (748, 17, 16115, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (749, 17, 16210, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (750, 17, 14941, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (751, 17, 14942, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (752, 17, 14943, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (753, 17, 14992, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (754, 17, 15041, '2023-06-16 17:31:02', '2023-06-16 17:31:02');
INSERT INTO `arch_role_lib_permission` VALUES (755, 17, 15090, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (756, 17, 15139, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (757, 17, 15188, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (758, 17, 15189, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (759, 17, 15238, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (760, 17, 15287, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (761, 17, 15336, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (762, 17, 15418, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (763, 17, 13234, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (764, 17, 13237, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (765, 17, 13241, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (766, 17, 13436, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (767, 17, 13629, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (768, 17, 13824, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (769, 17, 14013, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (770, 17, 14207, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (771, 17, 14211, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (772, 17, 14396, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (773, 17, 14543, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (774, 17, 14691, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (775, 17, 14837, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (776, 17, 13178, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (777, 17, 13183, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (778, 17, 13187, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (779, 17, 13381, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (780, 17, 13576, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (781, 17, 13771, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (782, 17, 13965, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (783, 17, 14161, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (784, 17, 14165, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (785, 17, 14358, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (786, 17, 14508, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (787, 17, 14655, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (788, 17, 14803, '2023-06-16 17:31:03', '2023-06-16 17:31:03');
INSERT INTO `arch_role_lib_permission` VALUES (789, 17, 13092, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (790, 17, 13096, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (791, 17, 13100, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (792, 17, 13299, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (793, 17, 13494, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (794, 17, 13689, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (795, 17, 13883, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (796, 17, 14079, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (797, 17, 14083, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (798, 17, 14280, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (799, 17, 14449, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (800, 17, 14596, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (801, 17, 14743, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (802, 17, 12212, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (803, 17, 12217, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (804, 17, 12222, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (805, 17, 12472, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (806, 17, 12721, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (807, 17, 12963, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (808, 17, 13161, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (809, 17, 13360, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (810, 17, 13364, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (811, 17, 13567, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (812, 17, 13768, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (813, 17, 13971, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (814, 17, 14170, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (815, 17, 10867, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (816, 17, 10872, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (817, 17, 10877, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (818, 17, 11116, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (819, 17, 11360, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (820, 17, 11606, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (821, 17, 11850, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (822, 17, 12093, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (823, 17, 12098, '2023-06-16 17:31:04', '2023-06-16 17:31:04');
INSERT INTO `arch_role_lib_permission` VALUES (824, 17, 12340, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (825, 17, 12582, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (826, 17, 12824, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (827, 17, 13041, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (828, 17, 10797, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (829, 17, 10800, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (830, 17, 10804, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (831, 17, 11035, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (832, 17, 11278, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (833, 17, 11520, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (834, 17, 11764, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (835, 17, 12007, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (836, 17, 12012, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (837, 17, 12260, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (838, 17, 12505, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (839, 17, 12751, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (840, 17, 12984, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (841, 17, 10724, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (842, 17, 10727, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (843, 17, 10730, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (844, 17, 10917, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (845, 17, 11162, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (846, 17, 11407, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (847, 17, 11653, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (848, 17, 11900, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (849, 17, 11905, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (850, 17, 12148, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (851, 17, 12394, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (852, 17, 12642, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (853, 17, 12885, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (854, 17, 10666, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (855, 17, 10667, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (856, 17, 10669, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (857, 17, 10788, '2023-06-16 17:31:05', '2023-06-16 17:31:05');
INSERT INTO `arch_role_lib_permission` VALUES (858, 17, 11009, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (859, 17, 11247, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (860, 17, 11490, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (861, 17, 11730, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (862, 17, 11735, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (863, 17, 11976, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (864, 17, 12214, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (865, 17, 12456, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (866, 17, 12698, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (867, 17, 10325, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (868, 17, 10327, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (869, 17, 10329, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (870, 17, 10430, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (871, 17, 10530, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (872, 17, 10632, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (873, 17, 10740, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (874, 17, 10943, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (875, 17, 10948, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (876, 17, 11205, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (877, 17, 11457, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (878, 17, 11707, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (879, 17, 11958, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (880, 17, 10006, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (881, 17, 10007, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (882, 17, 10008, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (883, 17, 10057, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (884, 17, 10106, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (885, 17, 10155, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (886, 17, 10204, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (887, 17, 10253, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (888, 17, 10254, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (889, 17, 10303, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (890, 17, 10381, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (891, 17, 10476, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (892, 17, 10571, '2023-06-16 17:31:06', '2023-06-16 17:31:06');
INSERT INTO `arch_role_lib_permission` VALUES (893, 17, 9352, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (894, 17, 9353, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (895, 17, 9354, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (896, 17, 9379, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (897, 17, 9380, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (898, 17, 9299, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (899, 17, 9300, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (900, 17, 9301, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (901, 17, 9326, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (902, 17, 9327, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (903, 17, 9245, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (904, 17, 9246, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (905, 17, 9247, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (906, 17, 9272, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (907, 17, 9273, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (908, 17, 9192, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (909, 17, 9193, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (910, 17, 9194, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (911, 17, 9219, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (912, 17, 9220, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (913, 17, 9138, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (914, 17, 9139, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (915, 17, 9140, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (916, 17, 9165, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (917, 17, 9166, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (918, 17, 9085, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (919, 17, 9086, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (920, 17, 9087, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (921, 17, 9112, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (922, 17, 9113, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (923, 17, 9031, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (924, 17, 9032, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (925, 17, 9033, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (926, 17, 9058, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (927, 17, 9059, '2023-06-16 17:31:07', '2023-06-16 17:31:07');
INSERT INTO `arch_role_lib_permission` VALUES (928, 17, 8961, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (929, 17, 8963, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (930, 17, 8965, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (931, 17, 9005, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (932, 17, 9006, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (933, 17, 8924, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (934, 17, 8925, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (935, 17, 8926, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (936, 17, 8951, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (937, 17, 8952, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (938, 17, 8871, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (939, 17, 8872, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (940, 17, 8873, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (941, 17, 8898, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (942, 17, 8899, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (943, 17, 8712, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (944, 17, 8713, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (945, 17, 8714, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (946, 17, 8721, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (947, 17, 8722, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (948, 17, 8695, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (949, 17, 8696, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (950, 17, 8697, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (951, 17, 8704, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (952, 17, 8741, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (953, 17, 8767, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (954, 17, 8545, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (955, 17, 8546, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (956, 17, 8547, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (957, 17, 8566, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (958, 17, 8585, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (959, 17, 8604, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (960, 17, 8605, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (961, 17, 8624, '2023-06-16 17:31:08', '2023-06-16 17:31:08');
INSERT INTO `arch_role_lib_permission` VALUES (962, 17, 8643, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (963, 17, 8391, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (964, 17, 8393, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (965, 17, 8395, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (966, 17, 8487, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (967, 17, 8774, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (968, 17, 8310, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (969, 17, 8311, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (970, 17, 8312, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (971, 17, 8331, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (972, 17, 8350, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (973, 17, 8369, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (974, 17, 8370, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (975, 17, 8390, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (976, 17, 8426, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (977, 17, 8193, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (978, 17, 8194, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (979, 17, 8195, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (980, 17, 8214, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (981, 17, 8233, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (982, 17, 8252, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (983, 17, 8253, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (984, 17, 8272, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (985, 17, 8681, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (986, 17, 8163, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (987, 17, 8164, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (988, 17, 8165, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (989, 17, 8178, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (990, 17, 8754, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (991, 17, 8134, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (992, 17, 8135, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (993, 17, 8136, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (994, 17, 8149, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (995, 17, 8104, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (996, 17, 8105, '2023-06-16 17:31:09', '2023-06-16 17:31:09');
INSERT INTO `arch_role_lib_permission` VALUES (997, 17, 8106, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (998, 17, 8119, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (999, 17, 8120, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1000, 17, 8075, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1001, 17, 8076, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1002, 17, 8077, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1003, 17, 8090, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1004, 17, 8043, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1005, 17, 8044, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1006, 17, 8045, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1007, 17, 8052, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1008, 17, 8059, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1009, 17, 8060, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1010, 17, 8067, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1011, 17, 8012, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1012, 17, 8013, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1013, 17, 8014, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1014, 17, 8021, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1015, 17, 8028, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1016, 17, 8036, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1017, 17, 7956, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1018, 17, 7957, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1019, 17, 7958, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1020, 17, 7971, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1021, 17, 7927, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1022, 17, 7928, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1023, 17, 7929, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1024, 17, 7942, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1025, 17, 7884, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1026, 17, 7885, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1027, 17, 7886, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1028, 17, 7899, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1029, 17, 7900, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1030, 17, 7855, '2023-06-16 17:31:10', '2023-06-16 17:31:10');
INSERT INTO `arch_role_lib_permission` VALUES (1031, 17, 7856, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1032, 17, 7857, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1033, 17, 7870, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1034, 17, 7799, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1035, 17, 7800, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1036, 17, 7801, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1037, 17, 7814, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1038, 17, 7815, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1039, 17, 7770, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1040, 17, 7771, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1041, 17, 7772, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1042, 17, 7828, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1043, 17, 7841, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1044, 17, 7785, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1045, 17, 7786, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1046, 17, 7738, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1047, 17, 7739, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1048, 17, 7740, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1049, 17, 7747, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1050, 17, 7754, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1051, 17, 7755, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1052, 17, 7762, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1053, 17, 7707, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1054, 17, 7708, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1055, 17, 7709, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1056, 17, 7716, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1057, 17, 7723, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1058, 17, 7724, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1059, 17, 7731, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1060, 17, 7675, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1061, 17, 7676, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1062, 17, 7677, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1063, 17, 7684, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1064, 17, 7691, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1065, 17, 7692, '2023-06-16 17:31:11', '2023-06-16 17:31:11');
INSERT INTO `arch_role_lib_permission` VALUES (1066, 17, 7699, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1067, 17, 7644, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1068, 17, 7645, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1069, 17, 7646, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1070, 17, 7653, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1071, 17, 7660, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1072, 17, 7661, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1073, 17, 7668, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1074, 17, 7612, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1075, 17, 7613, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1076, 17, 7614, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1077, 17, 7621, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1078, 17, 7628, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1079, 17, 7629, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1080, 17, 7636, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1081, 17, 7581, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1082, 17, 7582, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1083, 17, 7583, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1084, 17, 7590, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1085, 17, 7597, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1086, 17, 7598, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1087, 17, 7605, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1088, 17, 7549, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1089, 17, 7550, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1090, 17, 7551, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1091, 17, 7558, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1092, 17, 7565, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1093, 17, 7566, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1094, 17, 7573, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1095, 17, 7518, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1096, 17, 7519, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1097, 17, 7520, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1098, 17, 7527, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1099, 17, 7534, '2023-06-16 17:31:12', '2023-06-16 17:31:12');
INSERT INTO `arch_role_lib_permission` VALUES (1100, 17, 7535, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1101, 17, 7542, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1102, 17, 7486, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1103, 17, 7487, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1104, 17, 7488, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1105, 17, 7495, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1106, 17, 7502, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1107, 17, 7503, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1108, 17, 7510, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1109, 17, 7455, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1110, 17, 7456, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1111, 17, 7457, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1112, 17, 7464, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1113, 17, 7471, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1114, 17, 7472, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1115, 17, 7479, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1116, 17, 7170, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1117, 17, 7171, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1118, 17, 7172, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1119, 17, 7191, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1120, 17, 7210, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1121, 17, 7229, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1122, 17, 7230, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1123, 17, 7249, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1124, 17, 7268, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1125, 17, 7053, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1126, 17, 7054, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1127, 17, 7055, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1128, 17, 7074, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1129, 17, 7093, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1130, 17, 7112, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1131, 17, 7113, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1132, 17, 7132, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1133, 17, 7151, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1134, 17, 7023, '2023-06-16 17:31:13', '2023-06-16 17:31:13');
INSERT INTO `arch_role_lib_permission` VALUES (1135, 17, 7024, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1136, 17, 7025, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1137, 17, 7038, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1138, 17, 7039, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1139, 17, 6974, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1140, 17, 6976, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1141, 17, 6978, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1142, 17, 7005, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1143, 17, 7007, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1144, 17, 6964, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1145, 17, 6965, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1146, 17, 6966, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1147, 17, 6987, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1148, 17, 6989, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1149, 17, 6935, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1150, 17, 6936, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1151, 17, 6937, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1152, 17, 6950, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1153, 17, 6951, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1154, 17, 6798, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1155, 17, 6799, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1156, 17, 6800, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1157, 17, 6819, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1158, 17, 6838, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1159, 17, 6857, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1160, 17, 6858, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1161, 17, 6877, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1162, 17, 6896, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1163, 17, 6681, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1164, 17, 6682, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1165, 17, 6683, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1166, 17, 21279, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1167, 17, 6740, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1168, 17, 6741, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1169, 17, 6760, '2023-06-16 17:31:14', '2023-06-16 17:31:14');
INSERT INTO `arch_role_lib_permission` VALUES (1170, 17, 6779, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1171, 17, 6645, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1172, 17, 6646, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1173, 17, 6647, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1174, 17, 6660, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1175, 17, 6661, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1176, 17, 6616, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1177, 17, 6617, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1178, 17, 6618, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1179, 17, 6631, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1180, 17, 6632, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1181, 17, 6557, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1182, 17, 6558, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1183, 17, 6559, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1184, 17, 6566, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1185, 17, 6573, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1186, 17, 6574, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1187, 17, 6581, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1188, 17, 6526, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1189, 17, 6527, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1190, 17, 6528, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1191, 17, 6542, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1192, 17, 7441, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1193, 17, 6508, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1194, 17, 6509, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1195, 17, 9760, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1196, 17, 6510, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1197, 17, 6505, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1198, 17, 6506, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1199, 17, 9858, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1200, 17, 9907, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1201, 17, 6507, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1202, 17, 6347, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1203, 17, 6348, '2023-06-16 17:31:15', '2023-06-16 17:31:15');
INSERT INTO `arch_role_lib_permission` VALUES (1204, 17, 9711, '2023-06-16 17:31:16', '2023-06-16 17:31:16');
INSERT INTO `arch_role_lib_permission` VALUES (1205, 17, 6349, '2023-06-16 17:31:16', '2023-06-16 17:31:16');
INSERT INTO `arch_role_lib_permission` VALUES (1206, 17, 6344, '2023-06-16 17:31:16', '2023-06-16 17:31:16');
INSERT INTO `arch_role_lib_permission` VALUES (1207, 17, 6345, '2023-06-16 17:31:16', '2023-06-16 17:31:16');
INSERT INTO `arch_role_lib_permission` VALUES (1208, 17, 9613, '2023-06-16 17:31:16', '2023-06-16 17:31:16');
INSERT INTO `arch_role_lib_permission` VALUES (1209, 17, 9662, '2023-06-16 17:31:16', '2023-06-16 17:31:16');
INSERT INTO `arch_role_lib_permission` VALUES (1210, 17, 9956, '2023-06-16 17:31:16', '2023-06-16 17:31:16');
INSERT INTO `arch_role_lib_permission` VALUES (1211, 17, 6346, '2023-06-16 17:31:16', '2023-06-16 17:31:16');
INSERT INTO `arch_role_lib_permission` VALUES (1212, 17, 9809, '2023-06-16 17:31:16', '2023-06-16 17:31:16');
INSERT INTO `arch_role_lib_permission` VALUES (1213, 74, 6243, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1214, 74, 6244, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1215, 74, 6518, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1216, 74, 7378, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1217, 74, 6245, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1218, 74, 7352, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1219, 74, 6246, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1220, 74, 6247, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1221, 74, 7313, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1222, 74, 7326, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1223, 74, 6248, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1224, 74, 7371, '2023-06-16 18:46:35', '2023-06-16 18:46:35');
INSERT INTO `arch_role_lib_permission` VALUES (1225, 75, 6243, '2023-06-16 19:02:21', '2023-06-16 19:02:21');
INSERT INTO `arch_role_lib_permission` VALUES (1226, 75, 6244, '2023-06-16 19:02:21', '2023-06-16 19:02:21');
INSERT INTO `arch_role_lib_permission` VALUES (1227, 75, 6518, '2023-06-16 19:02:21', '2023-06-16 19:02:21');
INSERT INTO `arch_role_lib_permission` VALUES (1228, 75, 7378, '2023-06-16 19:02:21', '2023-06-16 19:02:21');
INSERT INTO `arch_role_lib_permission` VALUES (1229, 75, 6245, '2023-06-16 19:02:21', '2023-06-16 19:02:21');
INSERT INTO `arch_role_lib_permission` VALUES (1230, 75, 7352, '2023-06-16 19:02:22', '2023-06-16 19:02:22');
INSERT INTO `arch_role_lib_permission` VALUES (1231, 75, 6246, '2023-06-16 19:02:22', '2023-06-16 19:02:22');
INSERT INTO `arch_role_lib_permission` VALUES (1232, 75, 6247, '2023-06-16 19:02:22', '2023-06-16 19:02:22');
INSERT INTO `arch_role_lib_permission` VALUES (1233, 75, 7313, '2023-06-16 19:02:22', '2023-06-16 19:02:22');
INSERT INTO `arch_role_lib_permission` VALUES (1234, 75, 7326, '2023-06-16 19:02:22', '2023-06-16 19:02:22');
INSERT INTO `arch_role_lib_permission` VALUES (1235, 75, 6248, '2023-06-16 19:02:22', '2023-06-16 19:02:22');
INSERT INTO `arch_role_lib_permission` VALUES (1236, 75, 7371, '2023-06-16 19:02:22', '2023-06-16 19:02:22');
INSERT INTO `arch_role_lib_permission` VALUES (1237, 75, 6250, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1238, 75, 6251, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1239, 75, 6256, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1240, 75, 6252, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1241, 75, 6325, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1242, 75, 6371, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1243, 75, 6378, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1244, 75, 6385, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1245, 75, 6253, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1246, 75, 6254, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1247, 75, 6318, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1248, 75, 6332, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1249, 75, 6255, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1250, 75, 6392, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1251, 75, 6399, '2023-06-16 19:03:54', '2023-06-16 19:03:54');
INSERT INTO `arch_role_lib_permission` VALUES (1275, 69, 6243, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1276, 69, 6244, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1277, 69, 6518, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1278, 69, 7378, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1279, 69, 6245, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1280, 69, 7352, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1281, 69, 6246, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1282, 69, 6247, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1283, 69, 7313, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1284, 69, 7326, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1285, 69, 6248, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1286, 69, 7371, '2023-06-16 19:34:43', '2023-06-16 19:34:43');
INSERT INTO `arch_role_lib_permission` VALUES (1287, 73, 138241, '2023-07-03 15:01:03', '2023-07-03 15:01:03');
INSERT INTO `arch_role_lib_permission` VALUES (1288, 73, 138242, '2023-07-03 15:01:03', '2023-07-03 15:01:03');
INSERT INTO `arch_role_lib_permission` VALUES (1289, 73, 138243, '2023-07-03 15:01:04', '2023-07-03 15:01:04');
INSERT INTO `arch_role_lib_permission` VALUES (1290, 73, 138268, '2023-07-03 15:01:04', '2023-07-03 15:01:04');
INSERT INTO `arch_role_lib_permission` VALUES (1291, 73, 138293, '2023-07-03 15:01:04', '2023-07-03 15:01:04');
INSERT INTO `arch_role_lib_permission` VALUES (1292, 73, 138318, '2023-07-03 15:01:04', '2023-07-03 15:01:04');
INSERT INTO `arch_role_lib_permission` VALUES (1293, 73, 138343, '2023-07-03 15:01:04', '2023-07-03 15:01:04');
INSERT INTO `arch_role_lib_permission` VALUES (1294, 73, 138368, '2023-07-03 15:01:04', '2023-07-03 15:01:04');
INSERT INTO `arch_role_lib_permission` VALUES (1295, 73, 138369, '2023-07-03 15:01:05', '2023-07-03 15:01:05');
INSERT INTO `arch_role_lib_permission` VALUES (1296, 73, 138394, '2023-07-03 15:01:05', '2023-07-03 15:01:05');
INSERT INTO `arch_role_lib_permission` VALUES (1297, 73, 138419, '2023-07-03 15:01:05', '2023-07-03 15:01:05');
INSERT INTO `arch_role_lib_permission` VALUES (1298, 73, 138444, '2023-07-03 15:01:05', '2023-07-03 15:01:05');
INSERT INTO `arch_role_lib_permission` VALUES (1299, 73, 138469, '2023-07-03 15:01:05', '2023-07-03 15:01:05');
INSERT INTO `arch_role_lib_permission` VALUES (1300, 73, 137988, '2023-07-03 15:01:05', '2023-07-03 15:01:05');
INSERT INTO `arch_role_lib_permission` VALUES (1301, 73, 137989, '2023-07-03 15:01:06', '2023-07-03 15:01:06');
INSERT INTO `arch_role_lib_permission` VALUES (1302, 73, 137990, '2023-07-03 15:01:06', '2023-07-03 15:01:06');
INSERT INTO `arch_role_lib_permission` VALUES (1303, 73, 138015, '2023-07-03 15:01:06', '2023-07-03 15:01:06');
INSERT INTO `arch_role_lib_permission` VALUES (1304, 73, 138040, '2023-07-03 15:01:06', '2023-07-03 15:01:06');
INSERT INTO `arch_role_lib_permission` VALUES (1305, 73, 138065, '2023-07-03 15:01:06', '2023-07-03 15:01:06');
INSERT INTO `arch_role_lib_permission` VALUES (1306, 73, 138090, '2023-07-03 15:01:06', '2023-07-03 15:01:06');
INSERT INTO `arch_role_lib_permission` VALUES (1307, 73, 138090, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1308, 73, 138494, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1309, 73, 138115, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1310, 73, 138115, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1311, 73, 138116, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1312, 73, 138116, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1313, 73, 138141, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1314, 73, 138141, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1315, 73, 138166, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1316, 73, 138166, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1317, 73, 138191, '2023-07-03 15:01:07', '2023-07-03 15:01:07');
INSERT INTO `arch_role_lib_permission` VALUES (1318, 73, 138216, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1319, 73, 138216, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1320, 73, 137734, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1321, 73, 137734, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1322, 73, 137735, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1323, 73, 137735, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1324, 73, 137736, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1325, 73, 137736, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1326, 73, 137761, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1327, 73, 137761, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1328, 73, 137786, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1329, 73, 137786, '2023-07-03 15:01:08', '2023-07-03 15:01:08');
INSERT INTO `arch_role_lib_permission` VALUES (1330, 73, 137811, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1331, 73, 137811, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1332, 73, 137836, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1333, 73, 137836, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1334, 73, 137861, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1335, 73, 137861, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1336, 73, 137862, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1337, 73, 137862, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1338, 73, 137887, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1339, 73, 137887, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1340, 73, 137912, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1341, 73, 137912, '2023-07-03 15:01:09', '2023-07-03 15:01:09');
INSERT INTO `arch_role_lib_permission` VALUES (1342, 73, 137937, '2023-07-03 15:01:10', '2023-07-03 15:01:10');
INSERT INTO `arch_role_lib_permission` VALUES (1343, 73, 137937, '2023-07-03 15:01:10', '2023-07-03 15:01:10');
INSERT INTO `arch_role_lib_permission` VALUES (1344, 73, 137962, '2023-07-03 15:01:10', '2023-07-03 15:01:10');
INSERT INTO `arch_role_lib_permission` VALUES (1345, 73, 137962, '2023-07-03 15:01:10', '2023-07-03 15:01:10');
INSERT INTO `arch_role_lib_permission` VALUES (1346, 73, 137481, '2023-07-03 15:01:10', '2023-07-03 15:01:10');
INSERT INTO `arch_role_lib_permission` VALUES (1347, 73, 137481, '2023-07-03 15:01:10', '2023-07-03 15:01:10');
INSERT INTO `arch_role_lib_permission` VALUES (1348, 73, 137482, '2023-07-03 15:01:11', '2023-07-03 15:01:11');
INSERT INTO `arch_role_lib_permission` VALUES (1349, 73, 137482, '2023-07-03 15:01:11', '2023-07-03 15:01:11');
INSERT INTO `arch_role_lib_permission` VALUES (1350, 73, 137483, '2023-07-03 15:01:11', '2023-07-03 15:01:11');
INSERT INTO `arch_role_lib_permission` VALUES (1351, 73, 137483, '2023-07-03 15:01:11', '2023-07-03 15:01:11');
INSERT INTO `arch_role_lib_permission` VALUES (1352, 73, 137508, '2023-07-03 15:01:11', '2023-07-03 15:01:11');
INSERT INTO `arch_role_lib_permission` VALUES (1353, 73, 137508, '2023-07-03 15:01:11', '2023-07-03 15:01:11');
INSERT INTO `arch_role_lib_permission` VALUES (1354, 73, 137533, '2023-07-03 15:01:12', '2023-07-03 15:01:12');
INSERT INTO `arch_role_lib_permission` VALUES (1355, 73, 137533, '2023-07-03 15:01:12', '2023-07-03 15:01:12');
INSERT INTO `arch_role_lib_permission` VALUES (1356, 73, 137558, '2023-07-03 15:01:12', '2023-07-03 15:01:12');
INSERT INTO `arch_role_lib_permission` VALUES (1357, 73, 137558, '2023-07-03 15:01:12', '2023-07-03 15:01:12');
INSERT INTO `arch_role_lib_permission` VALUES (1358, 73, 137583, '2023-07-03 15:01:12', '2023-07-03 15:01:12');
INSERT INTO `arch_role_lib_permission` VALUES (1359, 73, 137583, '2023-07-03 15:01:12', '2023-07-03 15:01:12');
INSERT INTO `arch_role_lib_permission` VALUES (1360, 73, 137608, '2023-07-03 15:01:12', '2023-07-03 15:01:12');
INSERT INTO `arch_role_lib_permission` VALUES (1361, 73, 137608, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1362, 73, 137609, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1363, 73, 137609, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1364, 73, 137634, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1365, 73, 137634, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1366, 73, 137659, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1367, 73, 137684, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1368, 73, 137684, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1369, 73, 137709, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1370, 73, 137709, '2023-07-03 15:01:13', '2023-07-03 15:01:13');
INSERT INTO `arch_role_lib_permission` VALUES (1371, 73, 6243, '2023-07-03 15:09:33', '2023-07-03 15:09:33');
INSERT INTO `arch_role_lib_permission` VALUES (1372, 73, 6244, '2023-07-03 15:09:33', '2023-07-03 15:09:33');
INSERT INTO `arch_role_lib_permission` VALUES (1373, 73, 6518, '2023-07-03 15:09:33', '2023-07-03 15:09:33');
INSERT INTO `arch_role_lib_permission` VALUES (1374, 73, 7378, '2023-07-03 15:09:33', '2023-07-03 15:09:33');
INSERT INTO `arch_role_lib_permission` VALUES (1375, 73, 133593, '2023-07-03 15:09:33', '2023-07-03 15:09:33');
INSERT INTO `arch_role_lib_permission` VALUES (1376, 73, 6245, '2023-07-03 15:09:33', '2023-07-03 15:09:33');
INSERT INTO `arch_role_lib_permission` VALUES (1377, 73, 7352, '2023-07-03 15:09:34', '2023-07-03 15:09:34');
INSERT INTO `arch_role_lib_permission` VALUES (1378, 73, 102281, '2023-07-03 15:09:34', '2023-07-03 15:09:34');
INSERT INTO `arch_role_lib_permission` VALUES (1379, 73, 132248, '2023-07-03 15:09:34', '2023-07-03 15:09:34');
INSERT INTO `arch_role_lib_permission` VALUES (1380, 73, 6246, '2023-07-03 15:09:34', '2023-07-03 15:09:34');
INSERT INTO `arch_role_lib_permission` VALUES (1381, 73, 6247, '2023-07-03 15:09:34', '2023-07-03 15:09:34');
INSERT INTO `arch_role_lib_permission` VALUES (1382, 73, 135748, '2023-07-03 15:09:34', '2023-07-03 15:09:34');
INSERT INTO `arch_role_lib_permission` VALUES (1383, 73, 6248, '2023-07-03 15:09:35', '2023-07-03 15:09:35');
INSERT INTO `arch_role_lib_permission` VALUES (1384, 73, 7313, '2023-07-03 15:09:35', '2023-07-03 15:09:35');
INSERT INTO `arch_role_lib_permission` VALUES (1385, 73, 7326, '2023-07-03 15:09:35', '2023-07-03 15:09:35');
INSERT INTO `arch_role_lib_permission` VALUES (1386, 73, 135723, '2023-07-03 15:09:35', '2023-07-03 15:09:35');
INSERT INTO `arch_role_lib_permission` VALUES (1387, 73, 6250, '2023-07-03 15:09:35', '2023-07-03 15:09:35');
INSERT INTO `arch_role_lib_permission` VALUES (1388, 73, 6251, '2023-07-03 15:09:36', '2023-07-03 15:09:36');
INSERT INTO `arch_role_lib_permission` VALUES (1389, 73, 135283, '2023-07-03 15:09:36', '2023-07-03 15:09:36');
INSERT INTO `arch_role_lib_permission` VALUES (1390, 73, 6252, '2023-07-03 15:09:36', '2023-07-03 15:09:36');
INSERT INTO `arch_role_lib_permission` VALUES (1391, 73, 6256, '2023-07-03 15:09:36', '2023-07-03 15:09:36');
INSERT INTO `arch_role_lib_permission` VALUES (1392, 73, 6253, '2023-07-03 15:09:36', '2023-07-03 15:09:36');
INSERT INTO `arch_role_lib_permission` VALUES (1393, 73, 6254, '2023-07-03 15:09:37', '2023-07-03 15:09:37');
INSERT INTO `arch_role_lib_permission` VALUES (1394, 73, 6318, '2023-07-03 15:09:37', '2023-07-03 15:09:37');
INSERT INTO `arch_role_lib_permission` VALUES (1395, 73, 6332, '2023-07-03 15:09:37', '2023-07-03 15:09:37');
INSERT INTO `arch_role_lib_permission` VALUES (1396, 73, 6255, '2023-07-03 15:09:37', '2023-07-03 15:09:37');
INSERT INTO `arch_role_lib_permission` VALUES (1397, 73, 6392, '2023-07-03 15:09:37', '2023-07-03 15:09:37');
INSERT INTO `arch_role_lib_permission` VALUES (1398, 73, 6399, '2023-07-03 15:09:37', '2023-07-03 15:09:37');
INSERT INTO `arch_role_lib_permission` VALUES (1399, 73, 7170, '2023-07-03 15:09:38', '2023-07-03 15:09:38');
INSERT INTO `arch_role_lib_permission` VALUES (1400, 73, 7171, '2023-07-03 15:09:38', '2023-07-03 15:09:38');
INSERT INTO `arch_role_lib_permission` VALUES (1401, 73, 7172, '2023-07-03 15:09:38', '2023-07-03 15:09:38');
INSERT INTO `arch_role_lib_permission` VALUES (1402, 73, 7191, '2023-07-03 15:09:38', '2023-07-03 15:09:38');
INSERT INTO `arch_role_lib_permission` VALUES (1403, 73, 7210, '2023-07-03 15:09:38', '2023-07-03 15:09:38');
INSERT INTO `arch_role_lib_permission` VALUES (1404, 73, 7229, '2023-07-03 15:09:39', '2023-07-03 15:09:39');
INSERT INTO `arch_role_lib_permission` VALUES (1405, 73, 7230, '2023-07-03 15:09:39', '2023-07-03 15:09:39');
INSERT INTO `arch_role_lib_permission` VALUES (1406, 73, 7249, '2023-07-03 15:09:39', '2023-07-03 15:09:39');
INSERT INTO `arch_role_lib_permission` VALUES (1407, 73, 7268, '2023-07-03 15:09:39', '2023-07-03 15:09:39');
INSERT INTO `arch_role_lib_permission` VALUES (1408, 73, 7455, '2023-07-03 15:09:39', '2023-07-03 15:09:39');
INSERT INTO `arch_role_lib_permission` VALUES (1409, 73, 7456, '2023-07-03 15:09:40', '2023-07-03 15:09:40');
INSERT INTO `arch_role_lib_permission` VALUES (1410, 73, 7457, '2023-07-03 15:09:40', '2023-07-03 15:09:40');
INSERT INTO `arch_role_lib_permission` VALUES (1411, 73, 7464, '2023-07-03 15:09:40', '2023-07-03 15:09:40');
INSERT INTO `arch_role_lib_permission` VALUES (1412, 73, 7471, '2023-07-03 15:09:41', '2023-07-03 15:09:41');
INSERT INTO `arch_role_lib_permission` VALUES (1413, 73, 7472, '2023-07-03 15:09:41', '2023-07-03 15:09:41');
INSERT INTO `arch_role_lib_permission` VALUES (1414, 73, 7479, '2023-07-03 15:09:41', '2023-07-03 15:09:41');
INSERT INTO `arch_role_lib_permission` VALUES (1415, 73, 7486, '2023-07-03 15:09:41', '2023-07-03 15:09:41');
INSERT INTO `arch_role_lib_permission` VALUES (1416, 73, 7487, '2023-07-03 15:09:41', '2023-07-03 15:09:41');
INSERT INTO `arch_role_lib_permission` VALUES (1417, 73, 7488, '2023-07-03 15:09:41', '2023-07-03 15:09:41');
INSERT INTO `arch_role_lib_permission` VALUES (1418, 73, 7495, '2023-07-03 15:09:42', '2023-07-03 15:09:42');
INSERT INTO `arch_role_lib_permission` VALUES (1419, 73, 7502, '2023-07-03 15:09:42', '2023-07-03 15:09:42');
INSERT INTO `arch_role_lib_permission` VALUES (1420, 73, 7503, '2023-07-03 15:09:42', '2023-07-03 15:09:42');
INSERT INTO `arch_role_lib_permission` VALUES (1421, 73, 7510, '2023-07-03 15:09:42', '2023-07-03 15:09:42');
INSERT INTO `arch_role_lib_permission` VALUES (1422, 73, 7581, '2023-07-03 15:09:42', '2023-07-03 15:09:42');
INSERT INTO `arch_role_lib_permission` VALUES (1423, 73, 7582, '2023-07-03 15:09:43', '2023-07-03 15:09:43');
INSERT INTO `arch_role_lib_permission` VALUES (1424, 73, 7583, '2023-07-03 15:09:43', '2023-07-03 15:09:43');
INSERT INTO `arch_role_lib_permission` VALUES (1425, 73, 7590, '2023-07-03 15:09:43', '2023-07-03 15:09:43');
INSERT INTO `arch_role_lib_permission` VALUES (1426, 73, 7597, '2023-07-03 15:09:43', '2023-07-03 15:09:43');
INSERT INTO `arch_role_lib_permission` VALUES (1427, 73, 7598, '2023-07-03 15:09:43', '2023-07-03 15:09:43');
INSERT INTO `arch_role_lib_permission` VALUES (1428, 73, 7605, '2023-07-03 15:09:43', '2023-07-03 15:09:43');
INSERT INTO `arch_role_lib_permission` VALUES (1429, 73, 7612, '2023-07-03 15:09:44', '2023-07-03 15:09:44');
INSERT INTO `arch_role_lib_permission` VALUES (1430, 73, 7613, '2023-07-03 15:09:44', '2023-07-03 15:09:44');
INSERT INTO `arch_role_lib_permission` VALUES (1431, 73, 7614, '2023-07-03 15:09:44', '2023-07-03 15:09:44');
INSERT INTO `arch_role_lib_permission` VALUES (1432, 73, 7621, '2023-07-03 15:09:44', '2023-07-03 15:09:44');
INSERT INTO `arch_role_lib_permission` VALUES (1433, 73, 7628, '2023-07-03 15:09:44', '2023-07-03 15:09:44');
INSERT INTO `arch_role_lib_permission` VALUES (1434, 73, 7629, '2023-07-03 15:09:44', '2023-07-03 15:09:44');
INSERT INTO `arch_role_lib_permission` VALUES (1435, 73, 7636, '2023-07-03 15:09:45', '2023-07-03 15:09:45');
INSERT INTO `arch_role_lib_permission` VALUES (1436, 73, 7518, '2023-07-03 15:09:45', '2023-07-03 15:09:45');
INSERT INTO `arch_role_lib_permission` VALUES (1437, 73, 7519, '2023-07-03 15:09:45', '2023-07-03 15:09:45');
INSERT INTO `arch_role_lib_permission` VALUES (1438, 73, 7520, '2023-07-03 15:09:45', '2023-07-03 15:09:45');
INSERT INTO `arch_role_lib_permission` VALUES (1439, 73, 7527, '2023-07-03 15:09:45', '2023-07-03 15:09:45');
INSERT INTO `arch_role_lib_permission` VALUES (1440, 73, 7534, '2023-07-03 15:09:46', '2023-07-03 15:09:46');
INSERT INTO `arch_role_lib_permission` VALUES (1441, 73, 7535, '2023-07-03 15:09:46', '2023-07-03 15:09:46');
INSERT INTO `arch_role_lib_permission` VALUES (1442, 73, 7542, '2023-07-03 15:09:46', '2023-07-03 15:09:46');
INSERT INTO `arch_role_lib_permission` VALUES (1443, 73, 7549, '2023-07-03 15:09:46', '2023-07-03 15:09:46');
INSERT INTO `arch_role_lib_permission` VALUES (1444, 73, 7550, '2023-07-03 15:09:46', '2023-07-03 15:09:46');
INSERT INTO `arch_role_lib_permission` VALUES (1445, 73, 7551, '2023-07-03 15:09:46', '2023-07-03 15:09:46');
INSERT INTO `arch_role_lib_permission` VALUES (1446, 73, 7558, '2023-07-03 15:09:47', '2023-07-03 15:09:47');
INSERT INTO `arch_role_lib_permission` VALUES (1447, 73, 7565, '2023-07-03 15:09:47', '2023-07-03 15:09:47');
INSERT INTO `arch_role_lib_permission` VALUES (1448, 73, 7566, '2023-07-03 15:09:47', '2023-07-03 15:09:47');
INSERT INTO `arch_role_lib_permission` VALUES (1449, 73, 7573, '2023-07-03 15:09:47', '2023-07-03 15:09:47');
INSERT INTO `arch_role_lib_permission` VALUES (1450, 73, 6264, '2023-07-03 15:09:47', '2023-07-03 15:09:47');
INSERT INTO `arch_role_lib_permission` VALUES (1451, 73, 6265, '2023-07-03 15:09:47', '2023-07-03 15:09:47');
INSERT INTO `arch_role_lib_permission` VALUES (1452, 73, 6311, '2023-07-03 15:09:48', '2023-07-03 15:09:48');
INSERT INTO `arch_role_lib_permission` VALUES (1453, 73, 6266, '2023-07-03 15:09:48', '2023-07-03 15:09:48');
INSERT INTO `arch_role_lib_permission` VALUES (1454, 73, 6497, '2023-07-03 15:09:48', '2023-07-03 15:09:48');
INSERT INTO `arch_role_lib_permission` VALUES (1455, 73, 6511, '2023-07-03 15:09:48', '2023-07-03 15:09:48');
INSERT INTO `arch_role_lib_permission` VALUES (1456, 73, 6278, '2023-07-03 15:09:48', '2023-07-03 15:09:48');
INSERT INTO `arch_role_lib_permission` VALUES (1457, 73, 6279, '2023-07-03 15:09:49', '2023-07-03 15:09:49');
INSERT INTO `arch_role_lib_permission` VALUES (1458, 73, 6409, '2023-07-03 15:09:49', '2023-07-03 15:09:49');
INSERT INTO `arch_role_lib_permission` VALUES (1459, 73, 6280, '2023-07-03 15:09:49', '2023-07-03 15:09:49');
INSERT INTO `arch_role_lib_permission` VALUES (1460, 73, 9405, '2023-07-03 15:09:49', '2023-07-03 15:09:49');
INSERT INTO `arch_role_lib_permission` VALUES (1461, 73, 9446, '2023-07-03 15:09:49', '2023-07-03 15:09:49');
INSERT INTO `arch_role_lib_permission` VALUES (1462, 73, 9503, '2023-07-03 15:09:49', '2023-07-03 15:09:49');
INSERT INTO `arch_role_lib_permission` VALUES (1463, 73, 6281, '2023-07-03 15:09:50', '2023-07-03 15:09:50');
INSERT INTO `arch_role_lib_permission` VALUES (1464, 73, 6282, '2023-07-03 15:09:50', '2023-07-03 15:09:50');
INSERT INTO `arch_role_lib_permission` VALUES (1465, 73, 6484, '2023-07-03 15:09:50', '2023-07-03 15:09:50');
INSERT INTO `arch_role_lib_permission` VALUES (1466, 73, 6283, '2023-07-03 15:09:50', '2023-07-03 15:09:50');
INSERT INTO `arch_role_lib_permission` VALUES (1467, 73, 132377, '2023-07-03 15:09:50', '2023-07-03 15:09:50');
INSERT INTO `arch_role_lib_permission` VALUES (1468, 73, 6344, '2023-07-03 15:09:50', '2023-07-03 15:09:50');
INSERT INTO `arch_role_lib_permission` VALUES (1469, 73, 6345, '2023-07-03 15:09:51', '2023-07-03 15:09:51');
INSERT INTO `arch_role_lib_permission` VALUES (1470, 73, 9662, '2023-07-03 15:09:51', '2023-07-03 15:09:51');
INSERT INTO `arch_role_lib_permission` VALUES (1471, 73, 9956, '2023-07-03 15:09:51', '2023-07-03 15:09:51');
INSERT INTO `arch_role_lib_permission` VALUES (1472, 73, 6346, '2023-07-03 15:09:51', '2023-07-03 15:09:51');
INSERT INTO `arch_role_lib_permission` VALUES (1473, 73, 9613, '2023-07-03 15:09:51', '2023-07-03 15:09:51');
INSERT INTO `arch_role_lib_permission` VALUES (1474, 73, 6347, '2023-07-03 15:09:51', '2023-07-03 15:09:51');
INSERT INTO `arch_role_lib_permission` VALUES (1475, 73, 6348, '2023-07-03 15:09:52', '2023-07-03 15:09:52');
INSERT INTO `arch_role_lib_permission` VALUES (1476, 73, 9711, '2023-07-03 15:09:52', '2023-07-03 15:09:52');
INSERT INTO `arch_role_lib_permission` VALUES (1477, 73, 6349, '2023-07-03 15:09:52', '2023-07-03 15:09:52');
INSERT INTO `arch_role_lib_permission` VALUES (1478, 73, 6505, '2023-07-03 15:09:52', '2023-07-03 15:09:52');
INSERT INTO `arch_role_lib_permission` VALUES (1479, 73, 6506, '2023-07-03 15:09:52', '2023-07-03 15:09:52');
INSERT INTO `arch_role_lib_permission` VALUES (1480, 73, 9858, '2023-07-03 15:09:52', '2023-07-03 15:09:52');
INSERT INTO `arch_role_lib_permission` VALUES (1481, 73, 9907, '2023-07-03 15:09:53', '2023-07-03 15:09:53');
INSERT INTO `arch_role_lib_permission` VALUES (1482, 73, 102451, '2023-07-03 15:09:53', '2023-07-03 15:09:53');
INSERT INTO `arch_role_lib_permission` VALUES (1483, 73, 6507, '2023-07-03 15:09:53', '2023-07-03 15:09:53');
INSERT INTO `arch_role_lib_permission` VALUES (1484, 73, 6508, '2023-07-03 15:09:53', '2023-07-03 15:09:53');
INSERT INTO `arch_role_lib_permission` VALUES (1485, 73, 6509, '2023-07-03 15:09:53', '2023-07-03 15:09:53');
INSERT INTO `arch_role_lib_permission` VALUES (1486, 73, 9760, '2023-07-03 15:09:53', '2023-07-03 15:09:53');
INSERT INTO `arch_role_lib_permission` VALUES (1487, 73, 6510, '2023-07-03 15:09:54', '2023-07-03 15:09:54');
INSERT INTO `arch_role_lib_permission` VALUES (1488, 73, 6526, '2023-07-03 15:09:54', '2023-07-03 15:09:54');
INSERT INTO `arch_role_lib_permission` VALUES (1489, 73, 6527, '2023-07-03 15:09:54', '2023-07-03 15:09:54');
INSERT INTO `arch_role_lib_permission` VALUES (1490, 73, 6528, '2023-07-03 15:09:54', '2023-07-03 15:09:54');
INSERT INTO `arch_role_lib_permission` VALUES (1491, 73, 6542, '2023-07-03 15:09:54', '2023-07-03 15:09:54');
INSERT INTO `arch_role_lib_permission` VALUES (1492, 73, 7441, '2023-07-03 15:09:55', '2023-07-03 15:09:55');
INSERT INTO `arch_role_lib_permission` VALUES (1493, 73, 6557, '2023-07-03 15:09:55', '2023-07-03 15:09:55');
INSERT INTO `arch_role_lib_permission` VALUES (1494, 73, 6558, '2023-07-03 15:09:55', '2023-07-03 15:09:55');
INSERT INTO `arch_role_lib_permission` VALUES (1495, 73, 6559, '2023-07-03 15:09:55', '2023-07-03 15:09:55');
INSERT INTO `arch_role_lib_permission` VALUES (1496, 73, 6566, '2023-07-03 15:09:55', '2023-07-03 15:09:55');
INSERT INTO `arch_role_lib_permission` VALUES (1497, 73, 6573, '2023-07-03 15:09:56', '2023-07-03 15:09:56');
INSERT INTO `arch_role_lib_permission` VALUES (1498, 73, 6574, '2023-07-03 15:09:56', '2023-07-03 15:09:56');
INSERT INTO `arch_role_lib_permission` VALUES (1499, 73, 6581, '2023-07-03 15:09:56', '2023-07-03 15:09:56');
INSERT INTO `arch_role_lib_permission` VALUES (1500, 73, 6616, '2023-07-03 15:09:56', '2023-07-03 15:09:56');
INSERT INTO `arch_role_lib_permission` VALUES (1501, 73, 6617, '2023-07-03 15:09:56', '2023-07-03 15:09:56');
INSERT INTO `arch_role_lib_permission` VALUES (1502, 73, 134498, '2023-07-03 15:09:56', '2023-07-03 15:09:56');
INSERT INTO `arch_role_lib_permission` VALUES (1503, 73, 134851, '2023-07-03 15:09:57', '2023-07-03 15:09:57');
INSERT INTO `arch_role_lib_permission` VALUES (1504, 73, 134914, '2023-07-03 15:09:57', '2023-07-03 15:09:57');
INSERT INTO `arch_role_lib_permission` VALUES (1505, 73, 6631, '2023-07-03 15:09:57', '2023-07-03 15:09:57');
INSERT INTO `arch_role_lib_permission` VALUES (1506, 73, 6618, '2023-07-03 15:09:57', '2023-07-03 15:09:57');
INSERT INTO `arch_role_lib_permission` VALUES (1507, 73, 134561, '2023-07-03 15:09:57', '2023-07-03 15:09:57');
INSERT INTO `arch_role_lib_permission` VALUES (1508, 73, 134889, '2023-07-03 15:09:57', '2023-07-03 15:09:57');
INSERT INTO `arch_role_lib_permission` VALUES (1509, 73, 7644, '2023-07-03 15:09:58', '2023-07-03 15:09:58');
INSERT INTO `arch_role_lib_permission` VALUES (1510, 73, 7645, '2023-07-03 15:09:58', '2023-07-03 15:09:58');
INSERT INTO `arch_role_lib_permission` VALUES (1511, 73, 7646, '2023-07-03 15:09:58', '2023-07-03 15:09:58');
INSERT INTO `arch_role_lib_permission` VALUES (1512, 73, 7653, '2023-07-03 15:09:58', '2023-07-03 15:09:58');
INSERT INTO `arch_role_lib_permission` VALUES (1513, 73, 7660, '2023-07-03 15:09:58', '2023-07-03 15:09:58');
INSERT INTO `arch_role_lib_permission` VALUES (1514, 73, 7661, '2023-07-03 15:09:58', '2023-07-03 15:09:58');
INSERT INTO `arch_role_lib_permission` VALUES (1515, 73, 7668, '2023-07-03 15:09:59', '2023-07-03 15:09:59');
INSERT INTO `arch_role_lib_permission` VALUES (1516, 73, 7675, '2023-07-03 15:09:59', '2023-07-03 15:09:59');
INSERT INTO `arch_role_lib_permission` VALUES (1517, 73, 7676, '2023-07-03 15:09:59', '2023-07-03 15:09:59');
INSERT INTO `arch_role_lib_permission` VALUES (1518, 73, 7677, '2023-07-03 15:09:59', '2023-07-03 15:09:59');
INSERT INTO `arch_role_lib_permission` VALUES (1519, 73, 7684, '2023-07-03 15:10:00', '2023-07-03 15:10:00');
INSERT INTO `arch_role_lib_permission` VALUES (1520, 73, 7691, '2023-07-03 15:10:00', '2023-07-03 15:10:00');
INSERT INTO `arch_role_lib_permission` VALUES (1521, 73, 7692, '2023-07-03 15:10:00', '2023-07-03 15:10:00');
INSERT INTO `arch_role_lib_permission` VALUES (1522, 73, 7699, '2023-07-03 15:10:00', '2023-07-03 15:10:00');
INSERT INTO `arch_role_lib_permission` VALUES (1523, 73, 7738, '2023-07-03 15:10:00', '2023-07-03 15:10:00');
INSERT INTO `arch_role_lib_permission` VALUES (1524, 73, 7739, '2023-07-03 15:10:01', '2023-07-03 15:10:01');
INSERT INTO `arch_role_lib_permission` VALUES (1525, 73, 7740, '2023-07-03 15:10:01', '2023-07-03 15:10:01');
INSERT INTO `arch_role_lib_permission` VALUES (1526, 73, 7747, '2023-07-03 15:10:01', '2023-07-03 15:10:01');
INSERT INTO `arch_role_lib_permission` VALUES (1527, 73, 7754, '2023-07-03 15:10:01', '2023-07-03 15:10:01');
INSERT INTO `arch_role_lib_permission` VALUES (1528, 73, 7755, '2023-07-03 15:10:02', '2023-07-03 15:10:02');
INSERT INTO `arch_role_lib_permission` VALUES (1529, 73, 7762, '2023-07-03 15:10:02', '2023-07-03 15:10:02');
INSERT INTO `arch_role_lib_permission` VALUES (1530, 73, 7770, '2023-07-03 15:10:02', '2023-07-03 15:10:02');
INSERT INTO `arch_role_lib_permission` VALUES (1531, 73, 7771, '2023-07-03 15:10:02', '2023-07-03 15:10:02');
INSERT INTO `arch_role_lib_permission` VALUES (1532, 73, 7772, '2023-07-03 15:10:02', '2023-07-03 15:10:02');
INSERT INTO `arch_role_lib_permission` VALUES (1533, 73, 7828, '2023-07-03 15:10:03', '2023-07-03 15:10:03');
INSERT INTO `arch_role_lib_permission` VALUES (1534, 73, 7841, '2023-07-03 15:10:03', '2023-07-03 15:10:03');
INSERT INTO `arch_role_lib_permission` VALUES (1535, 73, 7785, '2023-07-03 15:10:03', '2023-07-03 15:10:03');
INSERT INTO `arch_role_lib_permission` VALUES (1536, 73, 7786, '2023-07-03 15:10:03', '2023-07-03 15:10:03');
INSERT INTO `arch_role_lib_permission` VALUES (1537, 73, 7799, '2023-07-03 15:10:04', '2023-07-03 15:10:04');
INSERT INTO `arch_role_lib_permission` VALUES (1538, 73, 7800, '2023-07-03 15:10:04', '2023-07-03 15:10:04');
INSERT INTO `arch_role_lib_permission` VALUES (1539, 73, 7801, '2023-07-03 15:10:04', '2023-07-03 15:10:04');
INSERT INTO `arch_role_lib_permission` VALUES (1540, 73, 7814, '2023-07-03 15:10:04', '2023-07-03 15:10:04');
INSERT INTO `arch_role_lib_permission` VALUES (1541, 73, 7815, '2023-07-03 15:10:04', '2023-07-03 15:10:04');
INSERT INTO `arch_role_lib_permission` VALUES (1542, 73, 7855, '2023-07-03 15:10:04', '2023-07-03 15:10:04');
INSERT INTO `arch_role_lib_permission` VALUES (1543, 73, 7856, '2023-07-03 15:10:05', '2023-07-03 15:10:05');
INSERT INTO `arch_role_lib_permission` VALUES (1544, 73, 7857, '2023-07-03 15:10:05', '2023-07-03 15:10:05');
INSERT INTO `arch_role_lib_permission` VALUES (1545, 73, 7870, '2023-07-03 15:10:05', '2023-07-03 15:10:05');
INSERT INTO `arch_role_lib_permission` VALUES (1546, 73, 7884, '2023-07-03 15:10:05', '2023-07-03 15:10:05');
INSERT INTO `arch_role_lib_permission` VALUES (1547, 73, 7885, '2023-07-03 15:10:05', '2023-07-03 15:10:05');
INSERT INTO `arch_role_lib_permission` VALUES (1548, 73, 7886, '2023-07-03 15:10:06', '2023-07-03 15:10:06');
INSERT INTO `arch_role_lib_permission` VALUES (1549, 73, 7899, '2023-07-03 15:10:06', '2023-07-03 15:10:06');
INSERT INTO `arch_role_lib_permission` VALUES (1550, 73, 7900, '2023-07-03 15:10:06', '2023-07-03 15:10:06');
INSERT INTO `arch_role_lib_permission` VALUES (1551, 73, 136148, '2023-07-03 15:10:06', '2023-07-03 15:10:06');
INSERT INTO `arch_role_lib_permission` VALUES (1552, 73, 136152, '2023-07-03 15:10:06', '2023-07-03 15:10:06');
INSERT INTO `arch_role_lib_permission` VALUES (1553, 73, 136156, '2023-07-03 15:10:07', '2023-07-03 15:10:07');
INSERT INTO `arch_role_lib_permission` VALUES (1554, 73, 136250, '2023-07-03 15:10:07', '2023-07-03 15:10:07');
INSERT INTO `arch_role_lib_permission` VALUES (1555, 73, 136349, '2023-07-03 15:10:07', '2023-07-03 15:10:07');
INSERT INTO `arch_role_lib_permission` VALUES (1556, 73, 136440, '2023-07-03 15:10:07', '2023-07-03 15:10:07');
INSERT INTO `arch_role_lib_permission` VALUES (1557, 73, 136540, '2023-07-03 15:10:07', '2023-07-03 15:10:07');
INSERT INTO `arch_role_lib_permission` VALUES (1558, 73, 136636, '2023-07-03 15:10:07', '2023-07-03 15:10:07');
INSERT INTO `arch_role_lib_permission` VALUES (1559, 73, 136640, '2023-07-03 15:10:08', '2023-07-03 15:10:08');
INSERT INTO `arch_role_lib_permission` VALUES (1560, 73, 136737, '2023-07-03 15:10:08', '2023-07-03 15:10:08');
INSERT INTO `arch_role_lib_permission` VALUES (1561, 73, 136825, '2023-07-03 15:10:08', '2023-07-03 15:10:08');
INSERT INTO `arch_role_lib_permission` VALUES (1562, 73, 136897, '2023-07-03 15:10:08', '2023-07-03 15:10:08');
INSERT INTO `arch_role_lib_permission` VALUES (1563, 73, 136969, '2023-07-03 15:10:09', '2023-07-03 15:10:09');
INSERT INTO `arch_role_lib_permission` VALUES (1564, 73, 136136, '2023-07-03 15:10:09', '2023-07-03 15:10:09');
INSERT INTO `arch_role_lib_permission` VALUES (1565, 73, 136139, '2023-07-03 15:10:09', '2023-07-03 15:10:09');
INSERT INTO `arch_role_lib_permission` VALUES (1566, 73, 136142, '2023-07-03 15:10:09', '2023-07-03 15:10:09');
INSERT INTO `arch_role_lib_permission` VALUES (1567, 73, 136257, '2023-07-03 15:10:09', '2023-07-03 15:10:09');
INSERT INTO `arch_role_lib_permission` VALUES (1568, 73, 136358, '2023-07-03 15:10:10', '2023-07-03 15:10:10');
INSERT INTO `arch_role_lib_permission` VALUES (1569, 73, 136461, '2023-07-03 15:10:10', '2023-07-03 15:10:10');
INSERT INTO `arch_role_lib_permission` VALUES (1570, 73, 136564, '2023-07-03 15:10:11', '2023-07-03 15:10:11');
INSERT INTO `arch_role_lib_permission` VALUES (1571, 73, 136665, '2023-07-03 15:10:11', '2023-07-03 15:10:11');
INSERT INTO `arch_role_lib_permission` VALUES (1572, 73, 136669, '2023-07-03 15:10:12', '2023-07-03 15:10:12');
INSERT INTO `arch_role_lib_permission` VALUES (1573, 73, 136770, '2023-07-03 15:10:12', '2023-07-03 15:10:12');
INSERT INTO `arch_role_lib_permission` VALUES (1574, 73, 136853, '2023-07-03 15:10:13', '2023-07-03 15:10:13');
INSERT INTO `arch_role_lib_permission` VALUES (1575, 73, 136932, '2023-07-03 15:10:14', '2023-07-03 15:10:14');
INSERT INTO `arch_role_lib_permission` VALUES (1576, 73, 137003, '2023-07-03 15:10:14', '2023-07-03 15:10:14');
INSERT INTO `arch_role_lib_permission` VALUES (1665, 77, 143040, '2023-07-11 17:18:43', '2023-07-11 17:18:43');
INSERT INTO `arch_role_lib_permission` VALUES (1666, 77, 143041, '2023-07-11 17:18:43', '2023-07-11 17:18:43');
INSERT INTO `arch_role_lib_permission` VALUES (1667, 77, 143048, '2023-07-11 17:18:43', '2023-07-11 17:18:43');
INSERT INTO `arch_role_lib_permission` VALUES (1669, 77, 143080, '2023-07-11 17:18:44', '2023-07-11 17:18:44');
INSERT INTO `arch_role_lib_permission` VALUES (1671, 77, 143055, '2023-07-11 17:18:44', '2023-07-11 17:18:44');
INSERT INTO `arch_role_lib_permission` VALUES (1672, 77, 143131, '2023-07-11 17:18:44', '2023-07-11 17:18:44');
INSERT INTO `arch_role_lib_permission` VALUES (1676, 77, 143057, '2023-07-11 17:18:45', '2023-07-11 17:18:45');
INSERT INTO `arch_role_lib_permission` VALUES (1677, 77, 143058, '2023-07-11 17:18:45', '2023-07-11 17:18:45');
INSERT INTO `arch_role_lib_permission` VALUES (1678, 77, 143065, '2023-07-11 17:18:46', '2023-07-11 17:18:46');
INSERT INTO `arch_role_lib_permission` VALUES (1679, 77, 143166, '2023-07-11 17:18:46', '2023-07-11 17:18:46');
INSERT INTO `arch_role_lib_permission` VALUES (1680, 77, 147652, '2023-07-11 17:18:46', '2023-07-11 17:18:46');
INSERT INTO `arch_role_lib_permission` VALUES (1689, 77, 143191, '2023-07-11 17:18:48', '2023-07-11 17:18:48');
INSERT INTO `arch_role_lib_permission` VALUES (1690, 77, 143192, '2023-07-11 17:18:48', '2023-07-11 17:18:48');
INSERT INTO `arch_role_lib_permission` VALUES (1691, 77, 143193, '2023-07-11 17:18:48', '2023-07-11 17:18:48');
INSERT INTO `arch_role_lib_permission` VALUES (1692, 77, 143200, '2023-07-11 17:18:48', '2023-07-11 17:18:48');
INSERT INTO `arch_role_lib_permission` VALUES (1693, 77, 143207, '2023-07-11 17:18:48', '2023-07-11 17:18:48');
INSERT INTO `arch_role_lib_permission` VALUES (1694, 77, 143216, '2023-07-11 17:18:48', '2023-07-11 17:18:48');
INSERT INTO `arch_role_lib_permission` VALUES (1695, 77, 143217, '2023-07-11 17:18:49', '2023-07-11 17:18:49');
INSERT INTO `arch_role_lib_permission` VALUES (1696, 77, 143218, '2023-07-11 17:18:49', '2023-07-11 17:18:49');
INSERT INTO `arch_role_lib_permission` VALUES (1697, 77, 143249, '2023-07-11 17:18:49', '2023-07-11 17:18:49');
INSERT INTO `arch_role_lib_permission` VALUES (1698, 77, 143280, '2023-07-11 17:18:49', '2023-07-11 17:18:49');
INSERT INTO `arch_role_lib_permission` VALUES (1699, 77, 143311, '2023-07-11 17:18:49', '2023-07-11 17:18:49');
INSERT INTO `arch_role_lib_permission` VALUES (1700, 77, 143342, '2023-07-11 17:18:49', '2023-07-11 17:18:49');
INSERT INTO `arch_role_lib_permission` VALUES (1701, 77, 143373, '2023-07-11 17:18:50', '2023-07-11 17:18:50');
INSERT INTO `arch_role_lib_permission` VALUES (1702, 77, 143404, '2023-07-11 17:18:50', '2023-07-11 17:18:50');
INSERT INTO `arch_role_lib_permission` VALUES (1703, 77, 143435, '2023-07-11 17:18:50', '2023-07-11 17:18:50');
INSERT INTO `arch_role_lib_permission` VALUES (1704, 77, 143466, '2023-07-11 17:18:50', '2023-07-11 17:18:50');
INSERT INTO `arch_role_lib_permission` VALUES (1705, 77, 143497, '2023-07-11 17:18:50', '2023-07-11 17:18:50');
INSERT INTO `arch_role_lib_permission` VALUES (1706, 77, 143780, '2023-07-11 17:18:50', '2023-07-11 17:18:50');
INSERT INTO `arch_role_lib_permission` VALUES (1707, 77, 143781, '2023-07-11 17:18:50', '2023-07-11 17:18:50');
INSERT INTO `arch_role_lib_permission` VALUES (1708, 77, 143790, '2023-07-11 17:18:51', '2023-07-11 17:18:51');
INSERT INTO `arch_role_lib_permission` VALUES (1709, 77, 143798, '2023-07-11 17:18:51', '2023-07-11 17:18:51');
INSERT INTO `arch_role_lib_permission` VALUES (1710, 77, 143810, '2023-07-11 17:18:51', '2023-07-11 17:18:51');
INSERT INTO `arch_role_lib_permission` VALUES (1711, 77, 143824, '2023-07-11 17:18:51', '2023-07-11 17:18:51');
INSERT INTO `arch_role_lib_permission` VALUES (1712, 77, 143966, '2023-07-11 17:18:51', '2023-07-11 17:18:51');
INSERT INTO `arch_role_lib_permission` VALUES (1713, 77, 143498, '2023-07-11 17:18:51', '2023-07-11 17:18:51');
INSERT INTO `arch_role_lib_permission` VALUES (1714, 77, 143499, '2023-07-11 17:18:52', '2023-07-11 17:18:52');
INSERT INTO `arch_role_lib_permission` VALUES (1715, 77, 143500, '2023-07-11 17:18:52', '2023-07-11 17:18:52');
INSERT INTO `arch_role_lib_permission` VALUES (1716, 77, 143531, '2023-07-11 17:18:52', '2023-07-11 17:18:52');
INSERT INTO `arch_role_lib_permission` VALUES (1717, 77, 143562, '2023-07-11 17:18:52', '2023-07-11 17:18:52');
INSERT INTO `arch_role_lib_permission` VALUES (1718, 77, 143593, '2023-07-11 17:18:53', '2023-07-11 17:18:53');
INSERT INTO `arch_role_lib_permission` VALUES (1719, 77, 143624, '2023-07-11 17:18:53', '2023-07-11 17:18:53');
INSERT INTO `arch_role_lib_permission` VALUES (1720, 77, 143655, '2023-07-11 17:18:53', '2023-07-11 17:18:53');
INSERT INTO `arch_role_lib_permission` VALUES (1721, 77, 143686, '2023-07-11 17:18:53', '2023-07-11 17:18:53');
INSERT INTO `arch_role_lib_permission` VALUES (1722, 77, 143717, '2023-07-11 17:18:53', '2023-07-11 17:18:53');
INSERT INTO `arch_role_lib_permission` VALUES (1723, 77, 143748, '2023-07-11 17:18:53', '2023-07-11 17:18:53');
INSERT INTO `arch_role_lib_permission` VALUES (1724, 77, 143779, '2023-07-11 17:18:53', '2023-07-11 17:18:53');
INSERT INTO `arch_role_lib_permission` VALUES (1725, 77, 144034, '2023-07-11 17:18:54', '2023-07-11 17:18:54');
INSERT INTO `arch_role_lib_permission` VALUES (1726, 77, 144035, '2023-07-11 17:18:54', '2023-07-11 17:18:54');
INSERT INTO `arch_role_lib_permission` VALUES (1727, 77, 144036, '2023-07-11 17:18:54', '2023-07-11 17:18:54');
INSERT INTO `arch_role_lib_permission` VALUES (1728, 77, 144097, '2023-07-11 17:18:54', '2023-07-11 17:18:54');
INSERT INTO `arch_role_lib_permission` VALUES (1729, 77, 144158, '2023-07-11 17:18:54', '2023-07-11 17:18:54');
INSERT INTO `arch_role_lib_permission` VALUES (1730, 77, 144219, '2023-07-11 17:18:54', '2023-07-11 17:18:54');
INSERT INTO `arch_role_lib_permission` VALUES (1731, 77, 144280, '2023-07-11 17:18:55', '2023-07-11 17:18:55');
INSERT INTO `arch_role_lib_permission` VALUES (1732, 77, 144341, '2023-07-11 17:18:55', '2023-07-11 17:18:55');
INSERT INTO `arch_role_lib_permission` VALUES (1733, 77, 144402, '2023-07-11 17:18:55', '2023-07-11 17:18:55');
INSERT INTO `arch_role_lib_permission` VALUES (1734, 77, 144463, '2023-07-11 17:18:55', '2023-07-11 17:18:55');
INSERT INTO `arch_role_lib_permission` VALUES (1735, 77, 144524, '2023-07-11 17:18:55', '2023-07-11 17:18:55');
INSERT INTO `arch_role_lib_permission` VALUES (1736, 77, 144585, '2023-07-11 17:18:56', '2023-07-11 17:18:56');
INSERT INTO `arch_role_lib_permission` VALUES (1737, 77, 145138, '2023-07-11 17:18:56', '2023-07-11 17:18:56');
INSERT INTO `arch_role_lib_permission` VALUES (1738, 77, 145260, '2023-07-11 17:18:56', '2023-07-11 17:18:56');
INSERT INTO `arch_role_lib_permission` VALUES (1739, 77, 145321, '2023-07-11 17:18:56', '2023-07-11 17:18:56');
INSERT INTO `arch_role_lib_permission` VALUES (1740, 77, 145339, '2023-07-11 17:18:56', '2023-07-11 17:18:56');
INSERT INTO `arch_role_lib_permission` VALUES (1741, 77, 145341, '2023-07-11 17:18:56', '2023-07-11 17:18:56');
INSERT INTO `arch_role_lib_permission` VALUES (1742, 77, 145350, '2023-07-11 17:18:57', '2023-07-11 17:18:57');
INSERT INTO `arch_role_lib_permission` VALUES (1743, 77, 145366, '2023-07-11 17:18:57', '2023-07-11 17:18:57');
INSERT INTO `arch_role_lib_permission` VALUES (1744, 77, 145375, '2023-07-11 17:18:57', '2023-07-11 17:18:57');
INSERT INTO `arch_role_lib_permission` VALUES (1745, 77, 144586, '2023-07-11 17:18:57', '2023-07-11 17:18:57');
INSERT INTO `arch_role_lib_permission` VALUES (1746, 77, 144587, '2023-07-11 17:18:57', '2023-07-11 17:18:57');
INSERT INTO `arch_role_lib_permission` VALUES (1747, 77, 144588, '2023-07-11 17:18:58', '2023-07-11 17:18:58');
INSERT INTO `arch_role_lib_permission` VALUES (1748, 77, 144649, '2023-07-11 17:18:58', '2023-07-11 17:18:58');
INSERT INTO `arch_role_lib_permission` VALUES (1749, 77, 144710, '2023-07-11 17:18:58', '2023-07-11 17:18:58');
INSERT INTO `arch_role_lib_permission` VALUES (1750, 77, 144771, '2023-07-11 17:18:58', '2023-07-11 17:18:58');
INSERT INTO `arch_role_lib_permission` VALUES (1751, 77, 144832, '2023-07-11 17:18:58', '2023-07-11 17:18:58');
INSERT INTO `arch_role_lib_permission` VALUES (1752, 77, 144893, '2023-07-11 17:18:58', '2023-07-11 17:18:58');
INSERT INTO `arch_role_lib_permission` VALUES (1753, 77, 144954, '2023-07-11 17:18:58', '2023-07-11 17:18:58');
INSERT INTO `arch_role_lib_permission` VALUES (1754, 77, 145015, '2023-07-11 17:18:59', '2023-07-11 17:18:59');
INSERT INTO `arch_role_lib_permission` VALUES (1755, 77, 145137, '2023-07-11 17:18:59', '2023-07-11 17:18:59');
INSERT INTO `arch_role_lib_permission` VALUES (1756, 77, 145199, '2023-07-11 17:18:59', '2023-07-11 17:18:59');
INSERT INTO `arch_role_lib_permission` VALUES (1757, 77, 145748, '2023-07-11 17:18:59', '2023-07-11 17:18:59');
INSERT INTO `arch_role_lib_permission` VALUES (1758, 77, 145750, '2023-07-11 17:18:59', '2023-07-11 17:18:59');
INSERT INTO `arch_role_lib_permission` VALUES (1759, 77, 145758, '2023-07-11 17:19:00', '2023-07-11 17:19:00');
INSERT INTO `arch_role_lib_permission` VALUES (1760, 77, 145771, '2023-07-11 17:19:00', '2023-07-11 17:19:00');
INSERT INTO `arch_role_lib_permission` VALUES (1761, 77, 145784, '2023-07-11 17:19:00', '2023-07-11 17:19:00');
INSERT INTO `arch_role_lib_permission` VALUES (1762, 77, 145802, '2023-07-11 17:19:00', '2023-07-11 17:19:00');
INSERT INTO `arch_role_lib_permission` VALUES (1763, 77, 146175, '2023-07-11 17:19:00', '2023-07-11 17:19:00');
INSERT INTO `arch_role_lib_permission` VALUES (1764, 77, 146176, '2023-07-11 17:19:00', '2023-07-11 17:19:00');
INSERT INTO `arch_role_lib_permission` VALUES (1765, 77, 146241, '2023-07-11 17:19:01', '2023-07-11 17:19:01');
INSERT INTO `arch_role_lib_permission` VALUES (1766, 77, 146359, '2023-07-11 17:19:01', '2023-07-11 17:19:01');
INSERT INTO `arch_role_lib_permission` VALUES (1767, 77, 146360, '2023-07-11 17:19:01', '2023-07-11 17:19:01');
INSERT INTO `arch_role_lib_permission` VALUES (1768, 77, 146361, '2023-07-11 17:19:01', '2023-07-11 17:19:01');
INSERT INTO `arch_role_lib_permission` VALUES (1769, 77, 146422, '2023-07-11 17:19:01', '2023-07-11 17:19:01');
INSERT INTO `arch_role_lib_permission` VALUES (1770, 77, 146483, '2023-07-11 17:19:01', '2023-07-11 17:19:01');
INSERT INTO `arch_role_lib_permission` VALUES (1771, 77, 146544, '2023-07-11 17:19:01', '2023-07-11 17:19:01');
INSERT INTO `arch_role_lib_permission` VALUES (1777, 77, 146910, '2023-07-11 17:19:03', '2023-07-11 17:19:03');
INSERT INTO `arch_role_lib_permission` VALUES (1779, 77, 146911, '2023-07-11 17:19:03', '2023-07-11 17:19:03');
INSERT INTO `arch_role_lib_permission` VALUES (1780, 77, 146912, '2023-07-11 17:19:03', '2023-07-11 17:19:03');
INSERT INTO `arch_role_lib_permission` VALUES (1781, 77, 146913, '2023-07-11 17:19:03', '2023-07-11 17:19:03');
INSERT INTO `arch_role_lib_permission` VALUES (1782, 77, 146913, '2023-07-11 17:19:03', '2023-07-11 17:19:03');
INSERT INTO `arch_role_lib_permission` VALUES (1783, 77, 146974, '2023-07-11 17:19:03', '2023-07-11 17:19:03');
INSERT INTO `arch_role_lib_permission` VALUES (1784, 77, 146974, '2023-07-11 17:19:03', '2023-07-11 17:19:03');
INSERT INTO `arch_role_lib_permission` VALUES (1785, 77, 147035, '2023-07-11 17:19:03', '2023-07-11 17:19:03');
INSERT INTO `arch_role_lib_permission` VALUES (1786, 77, 147035, '2023-07-11 17:19:03', '2023-07-11 17:19:03');
INSERT INTO `arch_role_lib_permission` VALUES (1787, 77, 147096, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1788, 77, 147096, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1789, 77, 147157, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1790, 77, 147157, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1791, 77, 147218, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1792, 77, 147218, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1793, 77, 147279, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1794, 77, 147279, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1795, 77, 147340, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1796, 77, 147340, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1797, 77, 147401, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1798, 77, 147401, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1799, 77, 147401, '2023-07-11 17:19:04', '2023-07-11 17:19:04');
INSERT INTO `arch_role_lib_permission` VALUES (1800, 77, 147462, '2023-07-11 17:19:05', '2023-07-11 17:19:05');
INSERT INTO `arch_role_lib_permission` VALUES (1801, 77, 147462, '2023-07-11 17:19:05', '2023-07-11 17:19:05');
INSERT INTO `arch_role_lib_permission` VALUES (1803, 78, 143040, '2023-07-13 08:21:40', '2023-07-13 08:21:40');
INSERT INTO `arch_role_lib_permission` VALUES (1804, 78, 143041, '2023-07-13 08:21:40', '2023-07-13 08:21:40');
INSERT INTO `arch_role_lib_permission` VALUES (1805, 78, 143048, '2023-07-13 08:21:41', '2023-07-13 08:21:41');
INSERT INTO `arch_role_lib_permission` VALUES (1807, 78, 143080, '2023-07-13 08:21:41', '2023-07-13 08:21:41');
INSERT INTO `arch_role_lib_permission` VALUES (1809, 78, 143055, '2023-07-13 08:21:41', '2023-07-13 08:21:41');
INSERT INTO `arch_role_lib_permission` VALUES (1810, 78, 143131, '2023-07-13 08:21:42', '2023-07-13 08:21:42');
INSERT INTO `arch_role_lib_permission` VALUES (1814, 78, 143057, '2023-07-13 08:21:42', '2023-07-13 08:21:42');
INSERT INTO `arch_role_lib_permission` VALUES (1815, 78, 143058, '2023-07-13 08:21:43', '2023-07-13 08:21:43');
INSERT INTO `arch_role_lib_permission` VALUES (1816, 78, 143065, '2023-07-13 08:21:43', '2023-07-13 08:21:43');
INSERT INTO `arch_role_lib_permission` VALUES (1817, 78, 143166, '2023-07-13 08:21:43', '2023-07-13 08:21:43');
INSERT INTO `arch_role_lib_permission` VALUES (1818, 78, 147652, '2023-07-13 08:21:43', '2023-07-13 08:21:43');
INSERT INTO `arch_role_lib_permission` VALUES (1819, 78, 147713, '2023-07-13 08:21:43', '2023-07-13 08:21:43');
INSERT INTO `arch_role_lib_permission` VALUES (1821, 78, 143174, '2023-07-13 08:21:43', '2023-07-13 08:21:43');
INSERT INTO `arch_role_lib_permission` VALUES (1822, 78, 143175, '2023-07-13 08:21:44', '2023-07-13 08:21:44');
INSERT INTO `arch_role_lib_permission` VALUES (1823, 78, 143176, '2023-07-13 08:21:44', '2023-07-13 08:21:44');
INSERT INTO `arch_role_lib_permission` VALUES (1824, 78, 143183, '2023-07-13 08:21:44', '2023-07-13 08:21:44');
INSERT INTO `arch_role_lib_permission` VALUES (1825, 78, 143190, '2023-07-13 08:21:44', '2023-07-13 08:21:44');
INSERT INTO `arch_role_lib_permission` VALUES (1826, 78, 143208, '2023-07-13 08:21:44', '2023-07-13 08:21:44');
INSERT INTO `arch_role_lib_permission` VALUES (1827, 78, 143216, '2023-07-13 08:21:44', '2023-07-13 08:21:44');
INSERT INTO `arch_role_lib_permission` VALUES (1828, 78, 143217, '2023-07-13 08:21:45', '2023-07-13 08:21:45');
INSERT INTO `arch_role_lib_permission` VALUES (1829, 78, 143218, '2023-07-13 08:21:45', '2023-07-13 08:21:45');
INSERT INTO `arch_role_lib_permission` VALUES (1830, 78, 143249, '2023-07-13 08:21:45', '2023-07-13 08:21:45');
INSERT INTO `arch_role_lib_permission` VALUES (1831, 78, 143280, '2023-07-13 08:21:45', '2023-07-13 08:21:45');
INSERT INTO `arch_role_lib_permission` VALUES (1832, 78, 143280, '2023-07-13 08:21:45', '2023-07-13 08:21:45');
INSERT INTO `arch_role_lib_permission` VALUES (1833, 78, 143311, '2023-07-13 08:21:45', '2023-07-13 08:21:45');
INSERT INTO `arch_role_lib_permission` VALUES (1834, 78, 143311, '2023-07-13 08:21:45', '2023-07-13 08:21:45');
INSERT INTO `arch_role_lib_permission` VALUES (1835, 78, 143342, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1836, 78, 143342, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1837, 78, 143373, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1838, 78, 143373, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1839, 78, 143404, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1840, 78, 143404, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1841, 78, 143435, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1842, 78, 143435, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1843, 78, 143466, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1844, 78, 143466, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1845, 78, 143497, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1846, 78, 143497, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1847, 78, 143780, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1848, 78, 143780, '2023-07-13 08:21:46', '2023-07-13 08:21:46');
INSERT INTO `arch_role_lib_permission` VALUES (1849, 78, 143781, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1850, 78, 143781, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1851, 78, 143790, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1852, 78, 143790, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1853, 78, 143798, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1854, 78, 143798, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1855, 78, 143810, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1856, 78, 143810, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1857, 78, 143824, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1858, 78, 143824, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1859, 78, 143966, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1860, 78, 143191, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1861, 78, 143191, '2023-07-13 08:21:47', '2023-07-13 08:21:47');
INSERT INTO `arch_role_lib_permission` VALUES (1862, 78, 143192, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1863, 78, 143192, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1864, 78, 143193, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1865, 78, 143193, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1866, 78, 143200, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1867, 78, 143200, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1868, 78, 143207, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1869, 78, 143207, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1870, 78, 143498, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1871, 78, 143498, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1872, 78, 143499, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1873, 78, 143499, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1874, 78, 143500, '2023-07-13 08:21:48', '2023-07-13 08:21:48');
INSERT INTO `arch_role_lib_permission` VALUES (1875, 78, 143500, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1876, 78, 143531, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1877, 78, 143531, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1878, 78, 143562, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1879, 78, 143562, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1880, 78, 143593, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1881, 78, 143593, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1882, 78, 143624, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1883, 78, 143624, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1884, 78, 143655, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1885, 78, 143655, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1886, 78, 143686, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1887, 78, 143686, '2023-07-13 08:21:49', '2023-07-13 08:21:49');
INSERT INTO `arch_role_lib_permission` VALUES (1888, 78, 143717, '2023-07-13 08:21:50', '2023-07-13 08:21:50');
INSERT INTO `arch_role_lib_permission` VALUES (1889, 78, 143717, '2023-07-13 08:21:50', '2023-07-13 08:21:50');
INSERT INTO `arch_role_lib_permission` VALUES (1890, 78, 143748, '2023-07-13 08:21:50', '2023-07-13 08:21:50');
INSERT INTO `arch_role_lib_permission` VALUES (1891, 78, 143748, '2023-07-13 08:21:50', '2023-07-13 08:21:50');
INSERT INTO `arch_role_lib_permission` VALUES (1892, 78, 143779, '2023-07-13 08:21:50', '2023-07-13 08:21:50');
INSERT INTO `arch_role_lib_permission` VALUES (1893, 78, 143779, '2023-07-13 08:21:50', '2023-07-13 08:21:50');
INSERT INTO `arch_role_lib_permission` VALUES (1894, 78, 144034, '2023-07-13 08:21:50', '2023-07-13 08:21:50');
INSERT INTO `arch_role_lib_permission` VALUES (1895, 78, 144034, '2023-07-13 08:21:50', '2023-07-13 08:21:50');
INSERT INTO `arch_role_lib_permission` VALUES (1896, 78, 144035, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1897, 78, 144035, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1898, 78, 144036, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1899, 78, 144036, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1900, 78, 144097, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1901, 78, 144097, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1902, 78, 144158, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1903, 78, 144158, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1904, 78, 144219, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1905, 78, 144219, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1906, 78, 144280, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1907, 78, 144280, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1908, 78, 144341, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1909, 78, 144341, '2023-07-13 08:21:51', '2023-07-13 08:21:51');
INSERT INTO `arch_role_lib_permission` VALUES (1910, 78, 144402, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1911, 78, 144402, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1912, 78, 144463, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1913, 78, 144463, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1914, 78, 144524, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1915, 78, 144524, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1916, 78, 144585, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1917, 78, 144585, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1918, 78, 145138, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1919, 78, 145138, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1920, 78, 145260, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1921, 78, 145260, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1922, 78, 145321, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1923, 78, 145321, '2023-07-13 08:21:52', '2023-07-13 08:21:52');
INSERT INTO `arch_role_lib_permission` VALUES (1924, 78, 145339, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1925, 78, 145339, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1926, 78, 145341, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1927, 78, 145341, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1928, 78, 145350, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1929, 78, 145350, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1930, 78, 145366, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1931, 78, 145366, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1932, 78, 145375, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1933, 78, 145375, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1934, 78, 144586, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1935, 78, 144586, '2023-07-13 08:21:53', '2023-07-13 08:21:53');
INSERT INTO `arch_role_lib_permission` VALUES (1936, 78, 144587, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1937, 78, 144587, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1938, 78, 144588, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1939, 78, 144588, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1940, 78, 144649, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1941, 78, 144649, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1942, 78, 144710, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1943, 78, 144710, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1944, 78, 144771, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1945, 78, 144771, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1946, 78, 144832, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1947, 78, 144832, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1948, 78, 144893, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1949, 78, 144893, '2023-07-13 08:21:54', '2023-07-13 08:21:54');
INSERT INTO `arch_role_lib_permission` VALUES (1950, 78, 144954, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1951, 78, 144954, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1952, 78, 145015, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1953, 78, 145015, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1954, 78, 145137, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1955, 78, 145137, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1956, 78, 145199, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1957, 78, 145199, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1958, 78, 145748, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1959, 78, 145748, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1960, 78, 145750, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1961, 78, 145750, '2023-07-13 08:21:55', '2023-07-13 08:21:55');
INSERT INTO `arch_role_lib_permission` VALUES (1962, 78, 145758, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1963, 78, 145771, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1964, 78, 145758, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1965, 78, 145784, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1966, 78, 145802, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1967, 78, 145802, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1968, 78, 146175, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1969, 78, 146175, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1970, 78, 146176, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1971, 78, 146176, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1972, 78, 146241, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1973, 78, 146241, '2023-07-13 08:21:56', '2023-07-13 08:21:56');
INSERT INTO `arch_role_lib_permission` VALUES (1974, 78, 146359, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1975, 78, 146359, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1976, 78, 146360, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1977, 78, 146360, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1978, 78, 146361, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1979, 78, 146361, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1980, 78, 146422, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1981, 78, 146422, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1982, 78, 146483, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1983, 78, 146483, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1984, 78, 146544, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (1985, 78, 146544, '2023-07-13 08:21:57', '2023-07-13 08:21:57');
INSERT INTO `arch_role_lib_permission` VALUES (2000, 78, 146910, '2023-07-13 08:21:58', '2023-07-13 08:21:58');
INSERT INTO `arch_role_lib_permission` VALUES (2001, 78, 146910, '2023-07-13 08:21:58', '2023-07-13 08:21:58');
INSERT INTO `arch_role_lib_permission` VALUES (2002, 78, 146910, '2023-07-13 08:21:58', '2023-07-13 08:21:58');
INSERT INTO `arch_role_lib_permission` VALUES (2006, 78, 146911, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2007, 78, 146911, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2008, 78, 146911, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2009, 78, 146912, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2010, 78, 146912, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2011, 78, 146912, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2012, 78, 146913, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2013, 78, 146913, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2014, 78, 146913, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2015, 78, 146974, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2016, 78, 146974, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2017, 78, 146974, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2018, 78, 147035, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2019, 78, 147035, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2020, 78, 147096, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2021, 78, 147096, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2022, 78, 147096, '2023-07-13 08:21:59', '2023-07-13 08:21:59');
INSERT INTO `arch_role_lib_permission` VALUES (2023, 78, 147157, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2024, 78, 147157, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2025, 78, 147157, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2026, 78, 147218, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2027, 78, 147218, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2028, 78, 147218, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2029, 78, 147279, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2030, 78, 147279, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2031, 78, 147279, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2032, 78, 147340, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2033, 78, 147340, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2034, 78, 147340, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2035, 78, 147401, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2036, 78, 147401, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2037, 78, 147401, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2038, 78, 147462, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2039, 78, 147462, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2040, 78, 147462, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2041, 78, 147464, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2042, 78, 147464, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2043, 78, 147464, '2023-07-13 08:22:00', '2023-07-13 08:22:00');
INSERT INTO `arch_role_lib_permission` VALUES (2044, 78, 147465, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2045, 78, 147465, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2046, 78, 147465, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2047, 78, 147466, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2048, 78, 147466, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2049, 78, 147466, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2050, 78, 147479, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2051, 78, 147479, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2052, 78, 147479, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2053, 78, 147492, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2054, 78, 147492, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2055, 78, 147505, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2056, 78, 147505, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2057, 78, 147518, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2058, 78, 147518, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2059, 78, 147531, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2060, 78, 147531, '2023-07-13 08:22:01', '2023-07-13 08:22:01');
INSERT INTO `arch_role_lib_permission` VALUES (2061, 78, 147544, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2062, 78, 147544, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2063, 78, 147557, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2064, 78, 147557, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2065, 78, 147558, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2066, 78, 147558, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2067, 78, 147559, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2068, 78, 147559, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2069, 78, 147560, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2070, 78, 147560, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2071, 78, 147573, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2072, 78, 147573, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2073, 78, 147586, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2074, 78, 147586, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2075, 78, 147586, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2076, 78, 147599, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2077, 78, 147599, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2078, 78, 147599, '2023-07-13 08:22:02', '2023-07-13 08:22:02');
INSERT INTO `arch_role_lib_permission` VALUES (2079, 78, 147612, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2080, 78, 147612, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2081, 78, 147612, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2082, 78, 147625, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2083, 78, 147625, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2084, 78, 147625, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2085, 78, 147638, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2086, 78, 147638, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2087, 78, 147638, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2088, 78, 147651, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2089, 78, 147651, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2090, 78, 147651, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2091, 78, 147942, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2092, 78, 147942, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2093, 78, 147942, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2094, 78, 147943, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2095, 78, 147943, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2096, 78, 147943, '2023-07-13 08:22:03', '2023-07-13 08:22:03');
INSERT INTO `arch_role_lib_permission` VALUES (2097, 78, 147944, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2098, 78, 147944, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2099, 78, 147944, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2100, 78, 148005, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2101, 78, 148005, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2102, 78, 148066, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2103, 78, 148066, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2104, 78, 148127, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2105, 78, 148127, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2106, 78, 148188, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2107, 78, 148188, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2108, 78, 148249, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2109, 78, 148249, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2110, 78, 148249, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2111, 78, 148310, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2112, 78, 148310, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2113, 78, 148310, '2023-07-13 08:22:04', '2023-07-13 08:22:04');
INSERT INTO `arch_role_lib_permission` VALUES (2114, 78, 148432, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2115, 78, 148432, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2116, 78, 148432, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2117, 78, 148493, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2118, 78, 148493, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2119, 78, 148493, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2120, 78, 148494, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2121, 78, 148494, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2122, 78, 148495, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2123, 78, 148495, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2124, 78, 148496, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2125, 78, 148496, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2126, 78, 148557, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2127, 78, 148557, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2128, 78, 148618, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2129, 78, 148618, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2130, 78, 148618, '2023-07-13 08:22:05', '2023-07-13 08:22:05');
INSERT INTO `arch_role_lib_permission` VALUES (2131, 78, 148679, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2132, 78, 148679, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2133, 78, 148679, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2134, 78, 148740, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2135, 78, 148740, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2136, 78, 148740, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2137, 78, 148801, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2138, 78, 148801, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2139, 78, 148801, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2140, 78, 148862, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2141, 78, 148862, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2142, 78, 148862, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2143, 78, 148923, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2144, 78, 148923, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2145, 78, 148923, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2146, 78, 148984, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2147, 78, 148984, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2148, 78, 148984, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2149, 78, 149045, '2023-07-13 08:22:06', '2023-07-13 08:22:06');
INSERT INTO `arch_role_lib_permission` VALUES (2150, 78, 149045, '2023-07-13 08:22:07', '2023-07-13 08:22:07');
INSERT INTO `arch_role_lib_permission` VALUES (2151, 78, 149045, '2023-07-13 08:22:07', '2023-07-13 08:22:07');
INSERT INTO `arch_role_lib_permission` VALUES (2152, 77, 147464, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2153, 77, 147465, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2154, 77, 147466, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2155, 77, 147479, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2156, 77, 147492, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2157, 77, 147505, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2158, 77, 147518, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2159, 77, 147531, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2160, 77, 147544, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2161, 77, 147557, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2162, 77, 147558, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2163, 77, 147559, '2023-07-13 10:17:41', '2023-07-13 10:17:41');
INSERT INTO `arch_role_lib_permission` VALUES (2164, 77, 147560, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2165, 77, 147573, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2166, 77, 147586, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2167, 77, 147599, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2168, 77, 147612, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2169, 77, 147625, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2170, 77, 147638, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2171, 77, 147651, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2172, 77, 147942, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2173, 77, 147943, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2174, 77, 147944, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2175, 77, 148005, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2176, 77, 148066, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2177, 77, 148127, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2178, 77, 148188, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2179, 77, 148249, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2180, 77, 148310, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2181, 77, 148432, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2182, 77, 148493, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2183, 77, 148494, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2184, 77, 148495, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2185, 77, 148496, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2186, 77, 148557, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2187, 77, 148618, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2188, 77, 148679, '2023-07-13 10:17:42', '2023-07-13 10:17:42');
INSERT INTO `arch_role_lib_permission` VALUES (2189, 77, 148740, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2190, 77, 148801, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2191, 77, 148862, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2192, 77, 148923, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2193, 77, 148984, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2194, 77, 149045, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2195, 77, 149697, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2196, 77, 149698, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2197, 77, 149699, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2198, 77, 149760, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2199, 77, 149821, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2200, 77, 149882, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2201, 77, 149943, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2202, 77, 150004, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2203, 77, 150065, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2204, 77, 150126, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2205, 77, 150187, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2206, 77, 150248, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2207, 77, 149145, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2208, 77, 149146, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2209, 77, 149147, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2210, 77, 149208, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2211, 77, 149269, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2212, 77, 149330, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2213, 77, 149391, '2023-07-13 10:17:43', '2023-07-13 10:17:43');
INSERT INTO `arch_role_lib_permission` VALUES (2214, 77, 149452, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2215, 77, 149513, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2216, 77, 149574, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2217, 77, 149635, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2218, 77, 150273, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2219, 77, 149696, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2220, 77, 150335, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2221, 77, 150336, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2222, 77, 150337, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2223, 77, 150398, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2224, 77, 150459, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2225, 77, 150520, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2226, 77, 150581, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2227, 77, 150642, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2228, 77, 150703, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2229, 77, 150764, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2230, 77, 150825, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2231, 77, 150886, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2232, 77, 150887, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2233, 77, 150888, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2234, 77, 150889, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2235, 77, 150950, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2236, 77, 151011, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2237, 77, 151072, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2238, 77, 151133, '2023-07-13 10:17:44', '2023-07-13 10:17:44');
INSERT INTO `arch_role_lib_permission` VALUES (2239, 77, 151194, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2240, 77, 151255, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2241, 77, 151316, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2242, 77, 151377, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2243, 77, 151438, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2244, 77, 151458, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2245, 77, 151459, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2246, 77, 151498, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2247, 77, 151517, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2248, 77, 151536, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2251, 77, 151555, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2252, 77, 151460, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2253, 77, 151479, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2254, 77, 151654, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2255, 77, 151556, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2256, 77, 151557, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2257, 77, 151558, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2258, 77, 151577, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2259, 77, 151596, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2260, 77, 151615, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2261, 77, 151634, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2262, 77, 151653, '2023-07-13 10:17:45', '2023-07-13 10:17:45');
INSERT INTO `arch_role_lib_permission` VALUES (2263, 76, 143039, '2023-07-13 10:42:52', '2023-07-13 10:42:52');
INSERT INTO `arch_role_lib_permission` VALUES (2264, 76, 143040, '2023-07-13 10:42:52', '2023-07-13 10:42:52');
INSERT INTO `arch_role_lib_permission` VALUES (2265, 76, 143041, '2023-07-13 10:42:52', '2023-07-13 10:42:52');
INSERT INTO `arch_role_lib_permission` VALUES (2266, 76, 143048, '2023-07-13 10:42:52', '2023-07-13 10:42:52');
INSERT INTO `arch_role_lib_permission` VALUES (2267, 76, 143080, '2023-07-13 10:42:52', '2023-07-13 10:42:52');
INSERT INTO `arch_role_lib_permission` VALUES (2268, 76, 143055, '2023-07-13 10:42:52', '2023-07-13 10:42:52');
INSERT INTO `arch_role_lib_permission` VALUES (2269, 76, 143131, '2023-07-13 10:42:52', '2023-07-13 10:42:52');
INSERT INTO `arch_role_lib_permission` VALUES (2402, 76, 154210, '2023-07-14 09:48:00', '2023-07-14 09:48:00');
INSERT INTO `arch_role_lib_permission` VALUES (2403, 76, 143056, '2023-07-14 11:40:37', '2023-07-14 11:40:37');
INSERT INTO `arch_role_lib_permission` VALUES (2404, 76, 143057, '2023-07-14 11:40:37', '2023-07-14 11:40:37');
INSERT INTO `arch_role_lib_permission` VALUES (2405, 76, 143058, '2023-07-14 11:40:37', '2023-07-14 11:40:37');
INSERT INTO `arch_role_lib_permission` VALUES (2406, 76, 143065, '2023-07-14 11:40:37', '2023-07-14 11:40:37');
INSERT INTO `arch_role_lib_permission` VALUES (2407, 76, 143166, '2023-07-14 11:40:37', '2023-07-14 11:40:37');
INSERT INTO `arch_role_lib_permission` VALUES (2408, 76, 147652, '2023-07-14 11:40:37', '2023-07-14 11:40:37');
INSERT INTO `arch_role_lib_permission` VALUES (2409, 76, 147713, '2023-07-14 11:40:38', '2023-07-14 11:40:38');
INSERT INTO `arch_role_lib_permission` VALUES (2410, 76, 143072, '2023-07-14 11:40:38', '2023-07-14 11:40:38');
INSERT INTO `arch_role_lib_permission` VALUES (2411, 76, 143174, '2023-07-14 13:55:28', '2023-07-14 13:55:28');
INSERT INTO `arch_role_lib_permission` VALUES (2412, 76, 143175, '2023-07-14 13:55:28', '2023-07-14 13:55:28');
INSERT INTO `arch_role_lib_permission` VALUES (2413, 76, 143176, '2023-07-14 13:55:28', '2023-07-14 13:55:28');
INSERT INTO `arch_role_lib_permission` VALUES (2414, 76, 143183, '2023-07-14 13:55:28', '2023-07-14 13:55:28');
INSERT INTO `arch_role_lib_permission` VALUES (2415, 76, 143190, '2023-07-14 13:55:28', '2023-07-14 13:55:28');
INSERT INTO `arch_role_lib_permission` VALUES (2416, 76, 143208, '2023-07-14 13:55:28', '2023-07-14 13:55:28');
INSERT INTO `arch_role_lib_permission` VALUES (2417, 76, 143191, '2023-07-14 13:55:28', '2023-07-14 13:55:28');
INSERT INTO `arch_role_lib_permission` VALUES (2418, 76, 143192, '2023-07-14 13:55:29', '2023-07-14 13:55:29');
INSERT INTO `arch_role_lib_permission` VALUES (2419, 76, 143193, '2023-07-14 13:55:29', '2023-07-14 13:55:29');
INSERT INTO `arch_role_lib_permission` VALUES (2420, 76, 143200, '2023-07-14 13:55:29', '2023-07-14 13:55:29');
INSERT INTO `arch_role_lib_permission` VALUES (2421, 76, 143207, '2023-07-14 13:55:29', '2023-07-14 13:55:29');
INSERT INTO `arch_role_lib_permission` VALUES (2422, 76, 155458, '2023-07-14 14:04:15', '2023-07-14 14:04:15');
INSERT INTO `arch_role_lib_permission` VALUES (2423, 76, 155459, '2023-07-14 14:04:15', '2023-07-14 14:04:15');
INSERT INTO `arch_role_lib_permission` VALUES (2424, 76, 155460, '2023-07-14 14:04:15', '2023-07-14 14:04:15');
INSERT INTO `arch_role_lib_permission` VALUES (2425, 76, 155467, '2023-07-14 14:04:15', '2023-07-14 14:04:15');
INSERT INTO `arch_role_lib_permission` VALUES (2426, 76, 155474, '2023-07-14 14:04:15', '2023-07-14 14:04:15');
INSERT INTO `arch_role_lib_permission` VALUES (2427, 78, 153208, '2023-07-18 14:13:12', '2023-07-18 14:13:12');
INSERT INTO `arch_role_lib_permission` VALUES (2428, 78, 153498, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2429, 78, 153499, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2430, 78, 153575, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2431, 78, 153600, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2432, 78, 153500, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2433, 78, 153525, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2434, 78, 153550, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2435, 78, 153601, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2436, 78, 153602, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2437, 78, 153603, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2438, 78, 153628, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2439, 78, 153653, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2440, 78, 153678, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2441, 78, 153703, '2023-07-18 14:13:13', '2023-07-18 14:13:13');
INSERT INTO `arch_role_lib_permission` VALUES (2442, 77, 155963, '2023-07-19 15:23:29', '2023-07-19 15:23:29');
INSERT INTO `arch_role_lib_permission` VALUES (2443, 77, 155964, '2023-07-19 15:23:29', '2023-07-19 15:23:29');
INSERT INTO `arch_role_lib_permission` VALUES (2444, 77, 156116, '2023-07-19 15:23:29', '2023-07-19 15:23:29');
INSERT INTO `arch_role_lib_permission` VALUES (2445, 77, 156065, '2023-07-19 15:23:30', '2023-07-19 15:23:30');
INSERT INTO `arch_role_lib_permission` VALUES (2446, 77, 155965, '2023-07-19 15:23:30', '2023-07-19 15:23:30');
INSERT INTO `arch_role_lib_permission` VALUES (2449, 77, 143039, '2023-07-19 16:26:24', '2023-07-19 16:26:24');
INSERT INTO `arch_role_lib_permission` VALUES (2450, 77, 154210, '2023-07-19 16:26:36', '2023-07-19 16:26:36');
INSERT INTO `arch_role_lib_permission` VALUES (2451, 77, 156185, '2023-07-19 16:26:36', '2023-07-19 16:26:36');
INSERT INTO `arch_role_lib_permission` VALUES (2452, 77, 143056, '2023-07-19 16:26:36', '2023-07-19 16:26:36');
INSERT INTO `arch_role_lib_permission` VALUES (2455, 77, 143072, '2023-07-19 16:26:37', '2023-07-19 16:26:37');
INSERT INTO `arch_role_lib_permission` VALUES (2456, 78, 143056, '2023-07-27 14:42:04', '2023-07-27 14:42:04');
INSERT INTO `arch_role_lib_permission` VALUES (2457, 72, 146911, '2023-08-07 15:19:48', '2023-08-07 15:19:48');
INSERT INTO `arch_role_lib_permission` VALUES (2458, 72, 146912, '2023-08-07 15:19:48', '2023-08-07 15:19:48');
INSERT INTO `arch_role_lib_permission` VALUES (2459, 72, 146913, '2023-08-07 15:19:49', '2023-08-07 15:19:49');
INSERT INTO `arch_role_lib_permission` VALUES (2460, 72, 146974, '2023-08-07 15:19:49', '2023-08-07 15:19:49');
INSERT INTO `arch_role_lib_permission` VALUES (2461, 72, 147035, '2023-08-07 15:19:49', '2023-08-07 15:19:49');
INSERT INTO `arch_role_lib_permission` VALUES (2462, 72, 147096, '2023-08-07 15:19:49', '2023-08-07 15:19:49');
INSERT INTO `arch_role_lib_permission` VALUES (2463, 72, 147157, '2023-08-07 15:19:49', '2023-08-07 15:19:49');
INSERT INTO `arch_role_lib_permission` VALUES (2464, 72, 147218, '2023-08-07 15:19:50', '2023-08-07 15:19:50');
INSERT INTO `arch_role_lib_permission` VALUES (2465, 72, 147279, '2023-08-07 15:19:50', '2023-08-07 15:19:50');
INSERT INTO `arch_role_lib_permission` VALUES (2466, 72, 147340, '2023-08-07 15:19:50', '2023-08-07 15:19:50');
INSERT INTO `arch_role_lib_permission` VALUES (2467, 72, 147401, '2023-08-07 15:19:50', '2023-08-07 15:19:50');
INSERT INTO `arch_role_lib_permission` VALUES (2468, 72, 147462, '2023-08-07 15:19:50', '2023-08-07 15:19:50');
INSERT INTO `arch_role_lib_permission` VALUES (2469, 72, 147464, '2023-08-07 15:19:51', '2023-08-07 15:19:51');
INSERT INTO `arch_role_lib_permission` VALUES (2470, 72, 147465, '2023-08-07 15:19:51', '2023-08-07 15:19:51');
INSERT INTO `arch_role_lib_permission` VALUES (2471, 72, 147466, '2023-08-07 15:19:51', '2023-08-07 15:19:51');
INSERT INTO `arch_role_lib_permission` VALUES (2472, 72, 147479, '2023-08-07 15:19:51', '2023-08-07 15:19:51');
INSERT INTO `arch_role_lib_permission` VALUES (2473, 72, 147492, '2023-08-07 15:19:51', '2023-08-07 15:19:51');
INSERT INTO `arch_role_lib_permission` VALUES (2474, 72, 147505, '2023-08-07 15:19:51', '2023-08-07 15:19:51');
INSERT INTO `arch_role_lib_permission` VALUES (2475, 72, 147518, '2023-08-07 15:19:52', '2023-08-07 15:19:52');
INSERT INTO `arch_role_lib_permission` VALUES (2476, 72, 147531, '2023-08-07 15:19:52', '2023-08-07 15:19:52');
INSERT INTO `arch_role_lib_permission` VALUES (2477, 72, 147544, '2023-08-07 15:19:52', '2023-08-07 15:19:52');
INSERT INTO `arch_role_lib_permission` VALUES (2478, 72, 147557, '2023-08-07 15:19:52', '2023-08-07 15:19:52');
INSERT INTO `arch_role_lib_permission` VALUES (2479, 72, 147558, '2023-08-07 15:19:52', '2023-08-07 15:19:52');
INSERT INTO `arch_role_lib_permission` VALUES (2480, 72, 147559, '2023-08-07 15:19:53', '2023-08-07 15:19:53');
INSERT INTO `arch_role_lib_permission` VALUES (2481, 72, 147560, '2023-08-07 15:19:53', '2023-08-07 15:19:53');
INSERT INTO `arch_role_lib_permission` VALUES (2482, 72, 147573, '2023-08-07 15:19:53', '2023-08-07 15:19:53');
INSERT INTO `arch_role_lib_permission` VALUES (2483, 72, 147586, '2023-08-07 15:19:53', '2023-08-07 15:19:53');
INSERT INTO `arch_role_lib_permission` VALUES (2484, 72, 147599, '2023-08-07 15:19:53', '2023-08-07 15:19:53');
INSERT INTO `arch_role_lib_permission` VALUES (2485, 72, 147612, '2023-08-07 15:19:53', '2023-08-07 15:19:53');
INSERT INTO `arch_role_lib_permission` VALUES (2486, 72, 147625, '2023-08-07 15:19:54', '2023-08-07 15:19:54');
INSERT INTO `arch_role_lib_permission` VALUES (2487, 72, 147638, '2023-08-07 15:19:54', '2023-08-07 15:19:54');
INSERT INTO `arch_role_lib_permission` VALUES (2488, 72, 147651, '2023-08-07 15:19:54', '2023-08-07 15:19:54');
INSERT INTO `arch_role_lib_permission` VALUES (2489, 72, 147942, '2023-08-07 15:19:54', '2023-08-07 15:19:54');
INSERT INTO `arch_role_lib_permission` VALUES (2490, 72, 147943, '2023-08-07 15:19:54', '2023-08-07 15:19:54');
INSERT INTO `arch_role_lib_permission` VALUES (2491, 72, 147944, '2023-08-07 15:19:54', '2023-08-07 15:19:54');
INSERT INTO `arch_role_lib_permission` VALUES (2492, 72, 148005, '2023-08-07 15:19:55', '2023-08-07 15:19:55');
INSERT INTO `arch_role_lib_permission` VALUES (2493, 72, 148066, '2023-08-07 15:19:55', '2023-08-07 15:19:55');
INSERT INTO `arch_role_lib_permission` VALUES (2494, 72, 148127, '2023-08-07 15:19:55', '2023-08-07 15:19:55');
INSERT INTO `arch_role_lib_permission` VALUES (2495, 72, 148188, '2023-08-07 15:19:55', '2023-08-07 15:19:55');
INSERT INTO `arch_role_lib_permission` VALUES (2496, 72, 148249, '2023-08-07 15:19:55', '2023-08-07 15:19:55');
INSERT INTO `arch_role_lib_permission` VALUES (2497, 72, 148310, '2023-08-07 15:19:55', '2023-08-07 15:19:55');
INSERT INTO `arch_role_lib_permission` VALUES (2498, 72, 148432, '2023-08-07 15:19:56', '2023-08-07 15:19:56');
INSERT INTO `arch_role_lib_permission` VALUES (2499, 72, 148493, '2023-08-07 15:19:56', '2023-08-07 15:19:56');
INSERT INTO `arch_role_lib_permission` VALUES (2500, 72, 148494, '2023-08-07 15:19:56', '2023-08-07 15:19:56');
INSERT INTO `arch_role_lib_permission` VALUES (2501, 72, 148495, '2023-08-07 15:19:56', '2023-08-07 15:19:56');
INSERT INTO `arch_role_lib_permission` VALUES (2502, 72, 148496, '2023-08-07 15:19:56', '2023-08-07 15:19:56');
INSERT INTO `arch_role_lib_permission` VALUES (2503, 72, 148557, '2023-08-07 15:19:56', '2023-08-07 15:19:56');
INSERT INTO `arch_role_lib_permission` VALUES (2504, 72, 148618, '2023-08-07 15:19:57', '2023-08-07 15:19:57');
INSERT INTO `arch_role_lib_permission` VALUES (2505, 72, 148679, '2023-08-07 15:19:57', '2023-08-07 15:19:57');
INSERT INTO `arch_role_lib_permission` VALUES (2506, 72, 148740, '2023-08-07 15:19:57', '2023-08-07 15:19:57');
INSERT INTO `arch_role_lib_permission` VALUES (2507, 72, 148801, '2023-08-07 15:19:57', '2023-08-07 15:19:57');
INSERT INTO `arch_role_lib_permission` VALUES (2508, 72, 148862, '2023-08-07 15:19:57', '2023-08-07 15:19:57');
INSERT INTO `arch_role_lib_permission` VALUES (2509, 72, 148923, '2023-08-07 15:19:58', '2023-08-07 15:19:58');
INSERT INTO `arch_role_lib_permission` VALUES (2510, 72, 148984, '2023-08-07 15:19:58', '2023-08-07 15:19:58');
INSERT INTO `arch_role_lib_permission` VALUES (2511, 72, 149045, '2023-08-07 15:19:58', '2023-08-07 15:19:58');
INSERT INTO `arch_role_lib_permission` VALUES (2512, 77, 165032, '2023-09-24 17:36:56', '2023-09-24 17:36:56');
INSERT INTO `arch_role_lib_permission` VALUES (2513, 77, 165033, '2023-09-24 17:36:56', '2023-09-24 17:36:56');
INSERT INTO `arch_role_lib_permission` VALUES (2514, 77, 165145, '2023-09-24 17:36:56', '2023-09-24 17:36:56');
INSERT INTO `arch_role_lib_permission` VALUES (2515, 77, 165182, '2023-09-24 17:36:56', '2023-09-24 17:36:56');
INSERT INTO `arch_role_lib_permission` VALUES (2516, 77, 165219, '2023-09-24 17:36:56', '2023-09-24 17:36:56');
INSERT INTO `arch_role_lib_permission` VALUES (2517, 77, 165034, '2023-09-24 17:36:56', '2023-09-24 17:36:56');
INSERT INTO `arch_role_lib_permission` VALUES (2518, 77, 165071, '2023-09-24 17:36:56', '2023-09-24 17:36:56');
INSERT INTO `arch_role_lib_permission` VALUES (2519, 77, 165108, '2023-09-24 17:36:56', '2023-09-24 17:36:56');
INSERT INTO `arch_role_lib_permission` VALUES (2533, 77, 165793, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2534, 77, 165794, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2535, 77, 165795, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2536, 77, 165844, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2537, 77, 165893, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2538, 77, 165942, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2539, 77, 165991, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2540, 77, 166040, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2541, 77, 166089, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2542, 77, 166138, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2543, 77, 166187, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2544, 77, 166236, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2545, 77, 166285, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2546, 77, 166286, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2547, 77, 166287, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2548, 77, 166288, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2549, 77, 166337, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2550, 77, 166386, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2551, 77, 166435, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2552, 77, 166484, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2553, 77, 166533, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2554, 77, 166582, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2555, 77, 166631, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2556, 77, 166680, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2557, 77, 166729, '2023-12-20 16:25:36', '2023-12-20 16:25:36');
INSERT INTO `arch_role_lib_permission` VALUES (2558, 77, 166778, '2023-12-20 16:25:36', '2023-12-20 16:25:36');

-- ----------------------------
-- Table structure for arch_sms_alarm
-- ----------------------------
DROP TABLE IF EXISTS `arch_sms_alarm`;
CREATE TABLE `arch_sms_alarm`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ALARM_PHONE` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `ALARM_TYPE` tinyint NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690099191300`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '短信报警' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_sms_alarm
-- ----------------------------
INSERT INTO `arch_sms_alarm` VALUES (13, '15902152809', 1, '2022-07-22 19:27:12', '2022-08-26 21:24:43');
INSERT INTO `arch_sms_alarm` VALUES (14, '15902152809', 0, '2022-07-22 19:27:12', '2024-12-13 17:17:19');
INSERT INTO `arch_sms_alarm` VALUES (15, '549752824@qq.com', 2, '2022-08-26 21:08:23', '2024-12-13 17:17:11');
INSERT INTO `arch_sms_alarm` VALUES (16, '123123@qq.com', 3, '2022-08-26 21:08:31', '2022-08-29 09:39:53');

-- ----------------------------
-- Table structure for arch_sound
-- ----------------------------
DROP TABLE IF EXISTS `arch_sound`;
CREATE TABLE `arch_sound`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TYPE` int NULL DEFAULT NULL,
  `FRAME_ID` int NULL DEFAULT NULL,
  `FRAME_ALIAS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `GOODS_ALIAS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LOCAL_OPEN_DESC` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `LOCAL_CLOSE_DESC` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `REMOTE_OPEN_DESC` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `REMOTE_CLOSE_DESC` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `AREA_ID` int NULL DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690016370900`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '语音配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_sound
-- ----------------------------

-- ----------------------------
-- Table structure for arch_table_columns
-- ----------------------------
DROP TABLE IF EXISTS `arch_table_columns`;
CREATE TABLE `arch_table_columns`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TABLE_ID` int NULL DEFAULT NULL,
  `COLUMNS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784690000778200`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_table_columns
-- ----------------------------

-- ----------------------------
-- Table structure for arch_table_field
-- ----------------------------
DROP TABLE IF EXISTS `arch_table_field`;
CREATE TABLE `arch_table_field`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TABLE_ID` int NOT NULL,
  `TITLE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `WIDTH` int NULL DEFAULT NULL,
  `FIELD_NAME` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `FIELD_TYPE` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `MERGE_FLAG` tinyint NULL DEFAULT NULL,
  `STATISTIC_FLAG` tinyint NULL DEFAULT NULL,
  `DICT_ID` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689919032300`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字段表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_table_field
-- ----------------------------
INSERT INTO `arch_table_field` VALUES (9, 3, '档案名称', 200, 'NAME', 'varchar(255)', NULL, NULL, NULL, '2024-12-13 17:10:02', '2024-12-13 17:10:02');
INSERT INTO `arch_table_field` VALUES (10, 3, '档案条码', 200, 'SN', 'varchar(255)', NULL, NULL, NULL, '2024-12-13 17:10:03', '2024-12-13 17:10:03');
INSERT INTO `arch_table_field` VALUES (11, 3, '盒条码', 200, 'BOX_CODE', 'varchar(255)', NULL, NULL, NULL, '2024-12-13 17:10:03', '2024-12-13 17:10:03');
INSERT INTO `arch_table_field` VALUES (12, 3, '盒标题', 200, 'BOX_TITLE', 'varchar(255)', NULL, NULL, NULL, '2024-12-13 17:10:03', '2024-12-13 17:10:03');

-- ----------------------------
-- Table structure for arch_table_head
-- ----------------------------
DROP TABLE IF EXISTS `arch_table_head`;
CREATE TABLE `arch_table_head`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `FRAME_ID` int NOT NULL,
  `TABLE_NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `TYPE` tinyint NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689871891400`(`ID` ASC) USING BTREE,
  INDEX `table_head_frame_id`(`FRAME_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '库模板表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_table_head
-- ----------------------------
INSERT INTO `arch_table_head` VALUES (3, 1, '测试模板', 0, '2024-12-13 17:10:02', '2024-12-13 17:10:02');

-- ----------------------------
-- Table structure for arch_tag
-- ----------------------------
DROP TABLE IF EXISTS `arch_tag`;
CREATE TABLE `arch_tag`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `FRAME_ID` int NULL DEFAULT NULL,
  `POSITION` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CONTENT` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689825139500`(`ID` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '标签设置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_tag
-- ----------------------------

-- ----------------------------
-- Table structure for arch_task
-- ----------------------------
DROP TABLE IF EXISTS `arch_task`;
CREATE TABLE `arch_task`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TASK_TYPE` tinyint NULL DEFAULT NULL,
  `REPEAT_TIME` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `EXEC_TIME` timestamp NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `AREA` int NULL DEFAULT 0,
  `FRAME` int NULL DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689779371800`(`ID` ASC) USING BTREE,
  INDEX `task_exec_time`(`EXEC_TIME` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '任务管理表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_task
-- ----------------------------
INSERT INTO `arch_task` VALUES (24, 3, '星期三', '2024-06-19 18:17:00', '2023-06-03 15:01:33', '2024-06-19 18:17:44', 179169, 169519);
INSERT INTO `arch_task` VALUES (25, 4, '', '2024-06-20 17:00:16', '2023-08-04 17:01:02', '2024-06-19 18:17:44', 155474, 143173);

-- ----------------------------
-- Table structure for arch_unit
-- ----------------------------
DROP TABLE IF EXISTS `arch_unit`;
CREATE TABLE `arch_unit`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `UNIT_NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `UNIT_LOGO` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689740327000`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '单位配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_unit
-- ----------------------------
INSERT INTO `arch_unit` VALUES (1, '单位名称', '单位logo', '2022-07-22 10:50:11', '2022-07-22 10:50:11');
INSERT INTO `arch_unit` VALUES (2, '1212', '2022-07-22/英文换行_1658491164090.png', '2022-07-22 20:02:12', '2022-07-22 20:02:12');
INSERT INTO `arch_unit` VALUES (3, '12', '2022-07-22/test_1658491852679.jpg', '2022-07-22 20:10:55', '2022-07-22 20:10:55');
INSERT INTO `arch_unit` VALUES (4, 'tesr', '2022-07-22/下载_1658492384196.jpg', '2022-07-22 20:20:27', '2022-07-22 20:20:27');
INSERT INTO `arch_unit` VALUES (5, 'tesr', '2022-07-22/下载_1658492384196.jpg', '2022-07-22 20:20:39', '2022-07-22 20:20:39');
INSERT INTO `arch_unit` VALUES (6, '123456', '2022-07-22/test_1658492527346.jpg', '2022-07-22 20:22:09', '2022-07-22 20:22:09');
INSERT INTO `arch_unit` VALUES (7, '12', 'http://47.100.81.143/arch/2022-08-12/test_1660300813582.jpg', '2022-08-12 18:40:18', '2022-08-12 18:40:18');
INSERT INTO `arch_unit` VALUES (8, '江西科技师范大学', 'http://47.100.81.143/arch/http://47.100.81.143/arch/2022-11-01/psb (41)_1667291928767.jpg', '2022-11-01 16:38:51', '2022-11-01 16:38:51');
INSERT INTO `arch_unit` VALUES (9, '江西方德科技', 'http://192.168.1.103:8088/arch/http://192.168.0.123:8080/arch/2023-06-16/方德_1686906422895.png', '2023-06-16 17:07:10', '2023-06-16 17:07:10');
INSERT INTO `arch_unit` VALUES (10, '方德', 'http://192.168.1.103:8088/arch/http://192.168.0.123:8080/arch/2023-06-16/方德_1686906543380.png', '2023-06-16 17:09:14', '2023-06-16 17:09:14');
INSERT INTO `arch_unit` VALUES (11, '档案库房一体化管理系统平台', 'http://192.168.1.106:8088/arch/http://192.168.1.106:8088/arch/2023-08-04/模型_1691139754423.png', '2023-08-04 17:02:37', '2023-08-04 17:02:37');

-- ----------------------------
-- Table structure for arch_user
-- ----------------------------
DROP TABLE IF EXISTS `arch_user`;
CREATE TABLE `arch_user`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NUMBER` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PASSWORD` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ICON` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NOTE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PHONE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SEX` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689666425400`(`ID` ASC) USING BTREE,
  UNIQUE INDEX `INDEX_NUMBER`(`NUMBER` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 79 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_user
-- ----------------------------
INSERT INTO `arch_user` VALUES (48, 'hj', '123456', '5252', 'hj', 'hj', '10', '女', '2022-08-05 18:33:51', '2022-08-05 18:33:51');
INSERT INTO `arch_user` VALUES (73, 'admin', '123456', '', 'admin', 'admin', '', '男', '2023-07-04 10:59:12', '2024-12-13 14:52:35');
INSERT INTO `arch_user` VALUES (78, 'xkn', '123456', '', '1233', '肖康宁', '18773143494', '男', '2024-12-13 15:18:55', '2024-12-13 15:23:32');

-- ----------------------------
-- Table structure for arch_user_frame
-- ----------------------------
DROP TABLE IF EXISTS `arch_user_frame`;
CREATE TABLE `arch_user_frame`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `USER_ID` int NULL DEFAULT NULL,
  `FRAME_ID` int NULL DEFAULT NULL,
  `TYPE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT NULL,
  `UPDATE_TIME` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689619173500`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 123 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户架体配置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_user_frame
-- ----------------------------
INSERT INTO `arch_user_frame` VALUES (109, 48, 169520, '1', '2024-01-17 18:28:25', '2024-01-18 18:29:20');
INSERT INTO `arch_user_frame` VALUES (110, 48, 171038, '0', '2024-01-21 15:26:30', '2024-01-21 15:26:30');
INSERT INTO `arch_user_frame` VALUES (111, 48, 171948, '1', '2024-01-22 16:43:29', '2024-01-22 16:43:29');
INSERT INTO `arch_user_frame` VALUES (112, 48, 172002, '1', '2024-01-22 17:30:20', '2024-01-22 20:52:32');
INSERT INTO `arch_user_frame` VALUES (113, 48, 172091, '1', '2024-01-22 20:54:11', '2024-01-22 20:54:11');
INSERT INTO `arch_user_frame` VALUES (114, 48, 170873, '0', '2024-01-23 09:55:03', '2024-01-23 09:55:08');
INSERT INTO `arch_user_frame` VALUES (115, 48, 172113, '0', '2024-01-23 09:57:33', '2024-01-23 10:00:38');
INSERT INTO `arch_user_frame` VALUES (116, 48, 173218, '0', '2024-01-23 10:41:28', '2024-01-23 10:41:28');
INSERT INTO `arch_user_frame` VALUES (117, 48, 173810, '0', '2024-01-23 14:14:15', '2024-01-23 14:15:18');
INSERT INTO `arch_user_frame` VALUES (118, 48, 177675, '1', '2024-01-23 17:31:31', '2024-01-23 17:31:40');
INSERT INTO `arch_user_frame` VALUES (119, 48, 178596, '0', '2024-01-23 17:41:48', '2024-01-23 17:43:58');
INSERT INTO `arch_user_frame` VALUES (120, 48, 179168, '0', '2024-01-23 17:55:24', '2024-01-23 17:55:33');
INSERT INTO `arch_user_frame` VALUES (121, 48, 179303, '0', '2024-01-23 18:01:03', '2024-01-23 18:01:03');
INSERT INTO `arch_user_frame` VALUES (122, 48, 2, '1', '2024-12-13 15:39:59', '2024-12-13 15:40:30');

-- ----------------------------
-- Table structure for arch_user_group
-- ----------------------------
DROP TABLE IF EXISTS `arch_user_group`;
CREATE TABLE `arch_user_group`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NAME` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `DESCRIBE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SYSTEM_FLAG` tinyint NOT NULL DEFAULT 0,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689572940300`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 44 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户组表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_user_group
-- ----------------------------
INSERT INTO `arch_user_group` VALUES (22, '开发组', '开发组', 1, '2022-08-05 15:18:46', '2022-08-05 15:20:54');
INSERT INTO `arch_user_group` VALUES (41, 'admin0704', 'admin0704', 0, '2023-07-04 10:59:49', '2023-07-04 10:59:49');

-- ----------------------------
-- Table structure for arch_user_group_log
-- ----------------------------
DROP TABLE IF EXISTS `arch_user_group_log`;
CREATE TABLE `arch_user_group_log`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `GROUP_ID` int NULL DEFAULT NULL,
  `USER_ID` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT NULL,
  `UPDATE_TIME` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689535686600`(`ID` ASC) USING BTREE,
  UNIQUE INDEX `USERGROUP`(`USER_ID` ASC, `GROUP_ID` ASC) USING BTREE,
  INDEX `GROUP_ID`(`GROUP_ID` ASC) USING BTREE,
  INDEX `INDEX784689506590000`(`USER_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户小组表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_user_group_log
-- ----------------------------
INSERT INTO `arch_user_group_log` VALUES (15, 4, 1, '2022-08-01 20:04:00', '2022-08-01 20:04:00');
INSERT INTO `arch_user_group_log` VALUES (17, 4, 12, '2022-08-01 20:04:36', '2022-08-01 20:04:36');
INSERT INTO `arch_user_group_log` VALUES (19, 4, 4, '2022-08-01 20:04:59', '2022-08-01 20:04:59');
INSERT INTO `arch_user_group_log` VALUES (20, 5, 4, '2022-08-02 09:56:49', '2022-08-02 09:56:49');
INSERT INTO `arch_user_group_log` VALUES (22, 5, 12, '2022-08-02 09:57:07', '2022-08-02 09:57:07');
INSERT INTO `arch_user_group_log` VALUES (23, 6, 4, '2022-08-02 09:57:42', '2022-08-02 09:57:42');
INSERT INTO `arch_user_group_log` VALUES (24, 6, 12, '2022-08-02 09:57:55', '2022-08-02 09:57:55');
INSERT INTO `arch_user_group_log` VALUES (25, 8, 1, '2022-08-02 10:00:23', '2022-08-02 10:00:23');
INSERT INTO `arch_user_group_log` VALUES (28, 5, 2, '2022-08-03 15:37:46', '2022-08-03 15:37:46');
INSERT INTO `arch_user_group_log` VALUES (29, 5, 1, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (30, 5, 15, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (31, 5, 16, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (32, 5, 17, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (33, 5, 18, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (34, 5, 19, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (35, 5, 20, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (36, 5, 21, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (37, 5, 22, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (38, 5, 23, '2022-08-03 20:10:03', '2022-08-03 20:10:03');
INSERT INTO `arch_user_group_log` VALUES (39, 6, 44, '2022-08-04 16:49:09', '2022-08-04 16:49:09');
INSERT INTO `arch_user_group_log` VALUES (40, 7, 44, '2022-08-04 16:49:09', '2022-08-04 16:49:09');
INSERT INTO `arch_user_group_log` VALUES (41, 7, 42, '2022-08-04 17:02:01', '2022-08-04 17:02:01');
INSERT INTO `arch_user_group_log` VALUES (42, 8, 42, '2022-08-04 17:02:01', '2022-08-04 17:02:01');
INSERT INTO `arch_user_group_log` VALUES (43, 22, 46, '2022-08-05 15:19:03', '2022-08-05 15:19:03');
INSERT INTO `arch_user_group_log` VALUES (44, 22, 47, '2022-08-05 15:20:37', '2022-08-05 15:20:37');
INSERT INTO `arch_user_group_log` VALUES (45, 22, 45, '2022-08-05 15:49:36', '2022-08-05 15:49:36');
INSERT INTO `arch_user_group_log` VALUES (46, 22, 48, '2022-08-05 18:34:19', '2022-08-05 18:34:19');
INSERT INTO `arch_user_group_log` VALUES (47, 22, 49, '2022-08-05 19:06:48', '2022-08-05 19:06:48');
INSERT INTO `arch_user_group_log` VALUES (49, 8, 15, '2022-08-09 20:01:50', '2022-08-09 20:01:50');
INSERT INTO `arch_user_group_log` VALUES (50, 8, 16, '2022-08-09 20:01:50', '2022-08-09 20:01:50');
INSERT INTO `arch_user_group_log` VALUES (51, 8, 17, '2022-08-09 20:01:50', '2022-08-09 20:01:50');
INSERT INTO `arch_user_group_log` VALUES (53, 6, 49, '2022-08-11 16:57:01', '2022-08-11 16:57:01');
INSERT INTO `arch_user_group_log` VALUES (54, 7, 49, '2022-08-11 16:57:01', '2022-08-11 16:57:01');
INSERT INTO `arch_user_group_log` VALUES (55, 32, 52, '2022-08-12 11:11:11', '2022-08-12 11:11:11');
INSERT INTO `arch_user_group_log` VALUES (56, 6, 52, '2022-08-16 10:27:59', '2022-08-16 10:27:59');
INSERT INTO `arch_user_group_log` VALUES (57, 7, 52, '2022-08-16 10:27:59', '2022-08-16 10:27:59');
INSERT INTO `arch_user_group_log` VALUES (58, 8, 20, '2022-08-16 10:29:24', '2022-08-16 10:29:24');
INSERT INTO `arch_user_group_log` VALUES (59, 8, 21, '2022-08-16 10:29:24', '2022-08-16 10:29:24');
INSERT INTO `arch_user_group_log` VALUES (60, 8, 22, '2022-08-16 10:29:24', '2022-08-16 10:29:24');
INSERT INTO `arch_user_group_log` VALUES (65, 6, 53, '2022-08-16 12:04:06', '2022-08-16 12:04:06');
INSERT INTO `arch_user_group_log` VALUES (66, 7, 53, '2022-08-16 12:04:06', '2022-08-16 12:04:06');
INSERT INTO `arch_user_group_log` VALUES (67, 26, 53, '2022-08-16 12:04:06', '2022-08-16 12:04:06');
INSERT INTO `arch_user_group_log` VALUES (68, 6, 24, '2022-08-16 13:58:30', '2022-08-16 13:58:30');
INSERT INTO `arch_user_group_log` VALUES (69, 6, 25, '2022-08-16 13:58:30', '2022-08-16 13:58:30');
INSERT INTO `arch_user_group_log` VALUES (70, 22, 55, '2022-08-24 12:01:32', '2022-08-24 12:01:32');
INSERT INTO `arch_user_group_log` VALUES (72, 7, 56, '2022-08-30 16:27:35', '2022-08-30 16:27:35');
INSERT INTO `arch_user_group_log` VALUES (73, 6, 58, '2022-11-01 16:44:46', '2022-11-01 16:44:46');
INSERT INTO `arch_user_group_log` VALUES (74, 34, 57, '2022-11-21 15:33:46', '2022-11-21 15:33:46');
INSERT INTO `arch_user_group_log` VALUES (75, 34, 63, '2022-11-21 15:50:51', '2022-11-21 15:50:51');
INSERT INTO `arch_user_group_log` VALUES (76, 34, 64, '2022-11-21 15:51:01', '2022-11-21 15:51:01');
INSERT INTO `arch_user_group_log` VALUES (77, 37, 65, '2023-06-07 15:43:39', '2023-06-07 15:43:39');
INSERT INTO `arch_user_group_log` VALUES (78, 38, 66, '2023-06-12 10:28:23', '2023-06-12 10:28:23');
INSERT INTO `arch_user_group_log` VALUES (79, 38, 67, '2023-06-15 15:20:34', '2023-06-15 15:20:34');
INSERT INTO `arch_user_group_log` VALUES (80, 39, 68, '2023-06-16 09:38:25', '2023-06-16 09:38:25');
INSERT INTO `arch_user_group_log` VALUES (81, 40, 69, '2023-06-16 10:15:15', '2023-06-16 10:15:15');
INSERT INTO `arch_user_group_log` VALUES (82, 6, 70, '2023-06-16 17:42:15', '2023-06-16 17:42:15');
INSERT INTO `arch_user_group_log` VALUES (83, 6, 71, '2023-06-16 19:24:03', '2023-06-16 19:24:03');
INSERT INTO `arch_user_group_log` VALUES (84, 7, 71, '2023-06-16 19:24:03', '2023-06-16 19:24:03');
INSERT INTO `arch_user_group_log` VALUES (85, 8, 71, '2023-06-16 19:24:03', '2023-06-16 19:24:03');
INSERT INTO `arch_user_group_log` VALUES (86, 11, 71, '2023-06-16 19:24:03', '2023-06-16 19:24:03');
INSERT INTO `arch_user_group_log` VALUES (92, 42, 75, '2023-07-13 08:27:05', '2023-07-13 08:27:05');
INSERT INTO `arch_user_group_log` VALUES (93, 42, 74, '2023-07-13 08:29:55', '2023-07-13 08:29:55');
INSERT INTO `arch_user_group_log` VALUES (94, 6, 76, '2023-07-13 16:36:23', '2023-07-13 16:36:23');
INSERT INTO `arch_user_group_log` VALUES (95, 43, 21, '2023-07-13 16:37:34', '2023-07-13 16:37:34');
INSERT INTO `arch_user_group_log` VALUES (96, 39, 72, '2023-08-07 15:36:49', '2023-08-07 15:36:49');
INSERT INTO `arch_user_group_log` VALUES (97, 44, 77, '2023-11-01 11:34:25', '2023-11-01 11:34:25');
INSERT INTO `arch_user_group_log` VALUES (98, 44, 48, '2023-11-01 14:14:02', '2023-11-01 14:14:02');
INSERT INTO `arch_user_group_log` VALUES (99, 41, 73, '2023-11-01 14:31:26', '2023-11-01 14:31:26');
INSERT INTO `arch_user_group_log` VALUES (100, 22, 73, '2024-01-11 16:26:21', '2024-01-11 16:26:21');
INSERT INTO `arch_user_group_log` VALUES (101, 43, 48, '2024-12-13 15:18:17', '2024-12-13 15:18:17');
INSERT INTO `arch_user_group_log` VALUES (102, 43, 73, '2024-12-13 15:18:17', '2024-12-13 15:18:17');

-- ----------------------------
-- Table structure for arch_user_role_log
-- ----------------------------
DROP TABLE IF EXISTS `arch_user_role_log`;
CREATE TABLE `arch_user_role_log`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `USER_ID` int NULL DEFAULT NULL,
  `ROLE_ID` int NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT NULL,
  `UPDATE_TIME` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689467925400`(`ID` ASC) USING BTREE,
  UNIQUE INDEX `USERROLE`(`USER_ID` ASC, `ROLE_ID` ASC) USING BTREE,
  INDEX `ROLE_ID`(`ROLE_ID` ASC) USING BTREE,
  INDEX `USER_ID`(`USER_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_user_role_log
-- ----------------------------
INSERT INTO `arch_user_role_log` VALUES (1, 2, 1, '2022-08-03 15:46:56', '2022-08-03 15:46:56');
INSERT INTO `arch_user_role_log` VALUES (2, 44, 4, '2022-08-04 16:49:09', '2022-08-04 16:49:09');
INSERT INTO `arch_user_role_log` VALUES (3, 44, 5, '2022-08-04 16:49:09', '2022-08-04 16:49:09');
INSERT INTO `arch_user_role_log` VALUES (4, 42, 1, '2022-08-04 17:02:01', '2022-08-04 17:02:01');
INSERT INTO `arch_user_role_log` VALUES (5, 42, 3, '2022-08-04 17:02:01', '2022-08-04 17:02:01');
INSERT INTO `arch_user_role_log` VALUES (6, 49, 17, '2022-08-05 19:12:51', '2022-08-05 19:12:51');
INSERT INTO `arch_user_role_log` VALUES (7, 48, 1, '2022-08-05 19:13:01', '2022-08-05 19:13:01');
INSERT INTO `arch_user_role_log` VALUES (8, 43, 16, '2022-08-09 11:32:29', '2022-08-09 11:32:29');
INSERT INTO `arch_user_role_log` VALUES (9, 48, 18, '2022-08-09 12:24:22', '2022-08-09 12:24:22');
INSERT INTO `arch_user_role_log` VALUES (10, 48, 5, '2022-08-10 17:56:02', '2022-08-10 17:56:02');
INSERT INTO `arch_user_role_log` VALUES (11, 49, 3, '2022-08-11 16:57:10', '2022-08-11 16:57:10');
INSERT INTO `arch_user_role_log` VALUES (12, 49, 6, '2022-08-11 16:57:10', '2022-08-11 16:57:10');
INSERT INTO `arch_user_role_log` VALUES (13, 52, 18, '2022-08-12 11:11:21', '2022-08-12 11:11:21');
INSERT INTO `arch_user_role_log` VALUES (14, 52, 3, '2022-08-16 10:27:59', '2022-08-16 10:27:59');
INSERT INTO `arch_user_role_log` VALUES (15, 52, 10, '2022-08-16 10:27:59', '2022-08-16 10:27:59');
INSERT INTO `arch_user_role_log` VALUES (20, 58, 1, '2022-11-01 16:44:46', '2022-11-01 16:44:46');
INSERT INTO `arch_user_role_log` VALUES (23, 60, 3, '2022-11-21 15:13:25', '2022-11-21 15:13:25');
INSERT INTO `arch_user_role_log` VALUES (24, 59, 3, '2022-11-21 15:13:31', '2022-11-21 15:13:31');
INSERT INTO `arch_user_role_log` VALUES (25, 57, 10, '2022-11-21 15:45:10', '2022-11-21 15:45:10');
INSERT INTO `arch_user_role_log` VALUES (26, 63, 10, '2022-11-21 15:50:51', '2022-11-21 15:50:51');
INSERT INTO `arch_user_role_log` VALUES (27, 64, 10, '2022-11-21 15:51:01', '2022-11-21 15:51:01');
INSERT INTO `arch_user_role_log` VALUES (28, 65, 68, '2023-06-07 15:43:43', '2023-06-07 15:43:43');
INSERT INTO `arch_user_role_log` VALUES (29, 67, 1, '2023-06-15 15:20:35', '2023-06-15 15:20:35');
INSERT INTO `arch_user_role_log` VALUES (30, 68, 72, '2023-06-16 09:38:25', '2023-06-16 09:38:25');
INSERT INTO `arch_user_role_log` VALUES (31, 70, 12, '2023-06-16 14:22:55', '2023-06-16 14:22:55');
INSERT INTO `arch_user_role_log` VALUES (39, 65, 1, '2023-06-16 19:33:02', '2023-06-16 19:33:02');
INSERT INTO `arch_user_role_log` VALUES (40, 59, 1, '2023-06-16 19:56:51', '2023-06-16 19:56:51');
INSERT INTO `arch_user_role_log` VALUES (44, 71, 5, '2023-07-04 09:53:37', '2023-07-04 09:53:37');
INSERT INTO `arch_user_role_log` VALUES (45, 73, 76, '2023-07-04 11:03:00', '2023-07-04 11:03:00');
INSERT INTO `arch_user_role_log` VALUES (46, 66, 1, '2023-07-04 14:12:00', '2023-07-04 14:12:00');
INSERT INTO `arch_user_role_log` VALUES (47, 66, 3, '2023-07-04 14:12:00', '2023-07-04 14:12:00');
INSERT INTO `arch_user_role_log` VALUES (48, 75, 78, '2023-07-13 08:28:35', '2023-07-13 08:28:35');
INSERT INTO `arch_user_role_log` VALUES (49, 74, 77, '2023-07-13 08:29:59', '2023-07-13 08:29:59');
INSERT INTO `arch_user_role_log` VALUES (53, 76, 1, '2023-07-13 16:36:13', '2023-07-13 16:36:13');
INSERT INTO `arch_user_role_log` VALUES (54, 48, 77, '2023-07-19 11:17:41', '2023-07-19 11:17:41');
INSERT INTO `arch_user_role_log` VALUES (55, 72, 74, '2023-08-07 15:30:30', '2023-08-07 15:30:30');
INSERT INTO `arch_user_role_log` VALUES (56, 77, 78, '2023-11-01 11:32:53', '2023-11-01 11:32:53');
INSERT INTO `arch_user_role_log` VALUES (57, 73, 1, '2024-12-13 14:58:13', '2024-12-13 14:58:13');
INSERT INTO `arch_user_role_log` VALUES (58, 78, 77, '2024-12-13 15:19:11', '2024-12-13 15:19:11');

-- ----------------------------
-- Table structure for arch_video
-- ----------------------------
DROP TABLE IF EXISTS `arch_video`;
CREATE TABLE `arch_video`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `COLUMN_ID` int NULL DEFAULT NULL,
  `FRAME_ID` int NULL DEFAULT NULL,
  `IP_CODE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PORT_CODE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ACCOUNT` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `PASSWORD` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `CREATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UPDATE_TIME` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `AREA_ID` int NULL DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE,
  UNIQUE INDEX `INDEX784689378402900`(`ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '网络视频表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of arch_video
-- ----------------------------

-- ----------------------------
-- Table structure for ce_shi_mo_ban
-- ----------------------------
DROP TABLE IF EXISTS `ce_shi_mo_ban`;
CREATE TABLE `ce_shi_mo_ban`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '档案名称',
  `SN` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '档案条码',
  `BOX_CODE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '盒条码',
  `BOX_TITLE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '盒标题',
  `ATTACHMENT` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `SAVE_FLAG` int NULL DEFAULT 0,
  `AREA` int NULL DEFAULT 0,
  `POSITION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `STATUS` int NULL DEFAULT 0,
  `DELETE_FLAG` int NULL DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE,
  INDEX `CE_SHI_MO_BANSN`(`SN` ASC) USING BTREE,
  INDEX `CE_SHI_MO_BANPOSITION`(`POSITION` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ce_shi_mo_ban
-- ----------------------------
INSERT INTO `ce_shi_mo_ban` VALUES (1, '123', '123', '1231', '1234', NULL, 1, 0, '210', 1, 0);

SET FOREIGN_KEY_CHECKS = 1;
