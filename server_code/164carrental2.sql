/*
 Navicat Premium Data Transfer

 Source Server         : 本地
 Source Server Type    : MySQL
 Source Server Version : 50727
 Source Host           : localhost:3306
 Source Schema         : carrental2

 Target Server Type    : MySQL
 Target Server Version : 50727
 File Encoding         : 65001

 Date: 28/08/2024 09:19:44
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cheliang
-- ----------------------------
DROP TABLE IF EXISTS `cheliang`;
CREATE TABLE `cheliang`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `cheliangmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '车辆名称',
  `leixing` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类型',
  `jiage` double NULL DEFAULT NULL COMMENT '价格',
  `guige` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格',
  `cheliangxiangqing` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '车辆详情',
  `cheliangtupian` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '车辆图片',
  `zhuangtai` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '车辆' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cheliang
-- ----------------------------
INSERT INTO `cheliang` VALUES (41, '2024-03-17 21:59:22', '车辆名称1', '类型1', 1, '规格1', '<p>车辆详情1</p>', 'file/cheliangCheliangtupian1.jpg,file/cheliangCheliangtupian2.jpg,file/cheliangCheliangtupian3.jpg', '已被租出');
INSERT INTO `cheliang` VALUES (42, '2024-03-17 21:59:22', '车辆名称2', '类型2', 2, '规格2', '车辆详情2', 'file/cheliangCheliangtupian2.jpg,file/cheliangCheliangtupian3.jpg,file/cheliangCheliangtupian4.jpg', '已被租出');
INSERT INTO `cheliang` VALUES (43, '2024-03-17 21:59:22', '车辆名称3', '类型3', 3, '规格3', '车辆详情3', 'file/cheliangCheliangtupian3.jpg,file/cheliangCheliangtupian4.jpg,file/cheliangCheliangtupian5.jpg', '已被租出');
INSERT INTO `cheliang` VALUES (44, '2024-03-17 21:59:22', '车辆名称4', '类型4', 4, '规格4', '<p>车辆详情4</p>', 'file/cheliangCheliangtupian4.jpg,file/cheliangCheliangtupian5.jpg,file/cheliangCheliangtupian6.jpg', '已被租出');
INSERT INTO `cheliang` VALUES (45, '2024-03-17 21:59:22', '车辆名称5', '类型5', 5, '规格5', '<p>车辆详情5</p>', 'file/cheliangCheliangtupian5.jpg,file/cheliangCheliangtupian6.jpg,file/cheliangCheliangtupian7.jpg', '可租');
INSERT INTO `cheliang` VALUES (46, '2024-03-17 21:59:22', '车辆名称6', '类型6', 6, '规格6', '<p>车辆详情6</p>', 'file/cheliangCheliangtupian6.jpg,file/cheliangCheliangtupian7.jpg,file/cheliangCheliangtupian8.jpg', '已被租出');

-- ----------------------------
-- Table structure for cheliangleixing
-- ----------------------------
DROP TABLE IF EXISTS `cheliangleixing`;
CREATE TABLE `cheliangleixing`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `leixing` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '车辆类型' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cheliangleixing
-- ----------------------------
INSERT INTO `cheliangleixing` VALUES (51, '2024-03-17 21:59:22', '类型1');
INSERT INTO `cheliangleixing` VALUES (52, '2024-03-17 21:59:22', '类型2');
INSERT INTO `cheliangleixing` VALUES (53, '2024-03-17 21:59:22', '类型3');
INSERT INTO `cheliangleixing` VALUES (54, '2024-03-17 21:59:22', '类型4');
INSERT INTO `cheliangleixing` VALUES (55, '2024-03-17 21:59:22', '类型5');
INSERT INTO `cheliangleixing` VALUES (56, '2024-03-17 21:59:22', '类型6');

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '配置文件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'swiper1', 'file/swiperPicture1.jpg');
INSERT INTO `config` VALUES (2, 'swiper2', 'file/swiperPicture2.jpg');
INSERT INTO `config` VALUES (3, 'swiper3', 'file/swiperPicture3.jpg');

-- ----------------------------
-- Table structure for haiche
-- ----------------------------
DROP TABLE IF EXISTS `haiche`;
CREATE TABLE `haiche`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `cheliangmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '车辆名称',
  `leixing` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类型',
  `guige` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格',
  `jiage` double NULL DEFAULT NULL COMMENT '价格',
  `quchedidian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '取车地点',
  `zucheshizhang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租车时长',
  `zongjia` double NULL DEFAULT NULL COMMENT '总价',
  `cheliangtupian` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '车辆图片',
  `haichedidian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '还车地点',
  `zhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  `shenfenzheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '身份证',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1724405884871 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '还车' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of haiche
-- ----------------------------
INSERT INTO `haiche` VALUES (101, '2024-03-17 21:59:22', '车辆名称1', '类型1', '规格1', 1, '取车地点1', '租车时长1', 1, 'file/haicheCheliangtupian1.jpg,file/haicheCheliangtupian2.jpg,file/haicheCheliangtupian3.jpg', '还车地点1', '账号1', '姓名1', '手机1', '身份证1');
INSERT INTO `haiche` VALUES (102, '2024-03-17 21:59:22', '车辆名称2', '类型2', '规格2', 2, '取车地点2', '租车时长2', 2, 'file/haicheCheliangtupian2.jpg,file/haicheCheliangtupian3.jpg,file/haicheCheliangtupian4.jpg', '还车地点2', '账号2', '姓名2', '手机2', '身份证2');
INSERT INTO `haiche` VALUES (103, '2024-03-17 21:59:22', '车辆名称3', '类型3', '规格3', 3, '取车地点3', '租车时长3', 3, 'file/haicheCheliangtupian3.jpg,file/haicheCheliangtupian4.jpg,file/haicheCheliangtupian5.jpg', '还车地点3', '账号3', '姓名3', '手机3', '身份证3');
INSERT INTO `haiche` VALUES (104, '2024-03-17 21:59:22', '车辆名称4', '类型4', '规格4', 4, '取车地点4', '租车时长4', 4, 'file/haicheCheliangtupian4.jpg,file/haicheCheliangtupian5.jpg,file/haicheCheliangtupian6.jpg', '还车地点4', '账号4', '姓名4', '手机4', '身份证4');
INSERT INTO `haiche` VALUES (105, '2024-03-17 21:59:22', '车辆名称5', '类型5', '规格5', 5, '取车地点5', '租车时长5', 5, 'file/haicheCheliangtupian5.jpg,file/haicheCheliangtupian6.jpg,file/haicheCheliangtupian7.jpg', '还车地点5', '账号5', '姓名5', '手机5', '身份证5');
INSERT INTO `haiche` VALUES (106, '2024-03-17 21:59:22', '车辆名称6', '类型6', '规格6', 6, '取车地点6', '租车时长6', 6, 'file/haicheCheliangtupian6.jpg,file/haicheCheliangtupian7.jpg,file/haicheCheliangtupian8.jpg', '还车地点6', '账号6', '姓名6', '手机6', '身份证6');
INSERT INTO `haiche` VALUES (1724405884870, '2024-08-23 17:38:04', '车辆名称1', '类型1', '规格1', 1, '地点1', '1', 1, 'file/cheliangCheliangtupian1.jpg,file/cheliangCheliangtupian2.jpg,file/cheliangCheliangtupian3.jpg', '地点1', '账号1', '姓名1', '19819881111', '441622200101010001');

-- ----------------------------
-- Table structure for huiyuan
-- ----------------------------
DROP TABLE IF EXISTS `huiyuan`;
CREATE TABLE `huiyuan`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huiyuanzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `xingbie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `huiyuanxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员姓名',
  `huiyuanshenfenzheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员身份证',
  `huiyuanshouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员手机',
  `touxiang` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '头像',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `huiyuanzhanghao`(`huiyuanzhanghao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 77 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of huiyuan
-- ----------------------------
INSERT INTO `huiyuan` VALUES (71, '2024-03-17 21:59:22', '会员账号1', '123456', '男', '会员姓名1', '441622200101010001', '19819881111', 'file/huiyuanTouxiang1.jpg');
INSERT INTO `huiyuan` VALUES (72, '2024-03-17 21:59:22', '会员账号2', '123456', '男', '会员姓名2', '441622200202020002', '19819881112', 'file/huiyuanTouxiang2.jpg');
INSERT INTO `huiyuan` VALUES (73, '2024-03-17 21:59:22', '会员账号3', '123456', '男', '会员姓名3', '441622200303030003', '19819881113', 'file/huiyuanTouxiang3.jpg');
INSERT INTO `huiyuan` VALUES (74, '2024-03-17 21:59:22', '会员账号4', '123456', '男', '会员姓名4', '441622200404040004', '19819881114', 'file/huiyuanTouxiang4.jpg');
INSERT INTO `huiyuan` VALUES (75, '2024-03-17 21:59:22', '会员账号5', '123456', '男', '会员姓名5', '441622200505050005', '19819881115', 'file/huiyuanTouxiang5.jpg');
INSERT INTO `huiyuan` VALUES (76, '2024-03-17 21:59:22', '会员账号6', '123456', '男', '会员姓名6', '441622200606060006', '19819881116', 'file/huiyuanTouxiang6.jpg');

-- ----------------------------
-- Table structure for huiyuanhaiche
-- ----------------------------
DROP TABLE IF EXISTS `huiyuanhaiche`;
CREATE TABLE `huiyuanhaiche`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `cheliangmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '车辆名称',
  `leixing` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类型',
  `guige` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格',
  `jiage` double NULL DEFAULT NULL COMMENT '价格',
  `quchedidian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '取车地点',
  `zuchekaishishijian` datetime NULL DEFAULT NULL COMMENT '租车开始时间',
  `zuchejieshushijian` datetime NULL DEFAULT NULL COMMENT '租车结束时间',
  `zucheshizhang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租车时长',
  `zongjia` double NULL DEFAULT NULL COMMENT '总价',
  `cheliangtupian` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '车辆图片',
  `huiyuanzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员账号',
  `huiyuanxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员姓名',
  `huiyuanshouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员手机',
  `huiyuanshenfenzheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员身份证',
  `haichedidian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '还车地点',
  `yidihaichedidian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '异地还车地点',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 117 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员还车' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of huiyuanhaiche
-- ----------------------------
INSERT INTO `huiyuanhaiche` VALUES (111, '2024-03-17 21:59:22', '车辆名称1', '类型1', '规格1', 1, '取车地点1', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车时长1', 1, 'file/huiyuanhaicheCheliangtupian1.jpg,file/huiyuanhaicheCheliangtupian2.jpg,file/huiyuanhaicheCheliangtupian3.jpg', '会员账号1', '会员姓名1', '会员手机1', '会员身份证1', '还车地点1', '异地还车地点1');
INSERT INTO `huiyuanhaiche` VALUES (112, '2024-03-17 21:59:22', '车辆名称2', '类型2', '规格2', 2, '取车地点2', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车时长2', 2, 'file/huiyuanhaicheCheliangtupian2.jpg,file/huiyuanhaicheCheliangtupian3.jpg,file/huiyuanhaicheCheliangtupian4.jpg', '会员账号2', '会员姓名2', '会员手机2', '会员身份证2', '还车地点2', '异地还车地点2');
INSERT INTO `huiyuanhaiche` VALUES (113, '2024-03-17 21:59:22', '车辆名称3', '类型3', '规格3', 3, '取车地点3', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车时长3', 3, 'file/huiyuanhaicheCheliangtupian3.jpg,file/huiyuanhaicheCheliangtupian4.jpg,file/huiyuanhaicheCheliangtupian5.jpg', '会员账号3', '会员姓名3', '会员手机3', '会员身份证3', '还车地点3', '异地还车地点3');
INSERT INTO `huiyuanhaiche` VALUES (114, '2024-03-17 21:59:22', '车辆名称4', '类型4', '规格4', 4, '取车地点4', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车时长4', 4, 'file/huiyuanhaicheCheliangtupian4.jpg,file/huiyuanhaicheCheliangtupian5.jpg,file/huiyuanhaicheCheliangtupian6.jpg', '会员账号4', '会员姓名4', '会员手机4', '会员身份证4', '还车地点4', '异地还车地点4');
INSERT INTO `huiyuanhaiche` VALUES (115, '2024-03-17 21:59:22', '车辆名称5', '类型5', '规格5', 5, '取车地点5', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车时长5', 5, 'file/huiyuanhaicheCheliangtupian5.jpg,file/huiyuanhaicheCheliangtupian6.jpg,file/huiyuanhaicheCheliangtupian7.jpg', '会员账号5', '会员姓名5', '会员手机5', '会员身份证5', '还车地点5', '异地还车地点5');
INSERT INTO `huiyuanhaiche` VALUES (116, '2024-03-17 21:59:22', '车辆名称6', '类型6', '规格6', 6, '取车地点6', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车时长6', 6, 'file/huiyuanhaicheCheliangtupian6.jpg,file/huiyuanhaicheCheliangtupian7.jpg,file/huiyuanhaicheCheliangtupian8.jpg', '会员账号6', '会员姓名6', '会员手机6', '会员身份证6', '还车地点6', '异地还车地点6');

-- ----------------------------
-- Table structure for huiyuanzuche
-- ----------------------------
DROP TABLE IF EXISTS `huiyuanzuche`;
CREATE TABLE `huiyuanzuche`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `cheliangmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '车辆名称',
  `leixing` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类型',
  `guige` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格',
  `jiage` double NULL DEFAULT NULL COMMENT '价格',
  `quchedidian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '取车地点',
  `zuchekaishishijian` datetime NULL DEFAULT NULL COMMENT '租车开始时间',
  `zuchejieshushijian` datetime NULL DEFAULT NULL COMMENT '租车结束时间',
  `zuchetianshu` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租车天数',
  `zongjia` double NULL DEFAULT NULL COMMENT '总价',
  `cheliangtupian` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '车辆图片',
  `ispay` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否支付',
  `zhuangtai` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态',
  `huiyuanzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员账号',
  `huiyuanxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员姓名',
  `huiyuanshenfenzheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员身份证',
  `huiyuanshouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员手机',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1724406025836 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '会员租车' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of huiyuanzuche
-- ----------------------------
INSERT INTO `huiyuanzuche` VALUES (81, '2024-03-17 21:59:22', '车辆名称1', '类型1', '规格1', 1, '取车地点1', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数1', 1, 'file/huiyuanzucheCheliangtupian1.jpg,file/huiyuanzucheCheliangtupian2.jpg,file/huiyuanzucheCheliangtupian3.jpg', '未支付', '已归还', '会员账号1', '会员姓名1', '会员身份证1', '会员手机1');
INSERT INTO `huiyuanzuche` VALUES (82, '2024-03-17 21:59:22', '车辆名称2', '类型2', '规格2', 2, '取车地点2', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数2', 2, 'file/huiyuanzucheCheliangtupian2.jpg,file/huiyuanzucheCheliangtupian3.jpg,file/huiyuanzucheCheliangtupian4.jpg', '未支付', '已归还', '会员账号2', '会员姓名2', '会员身份证2', '会员手机2');
INSERT INTO `huiyuanzuche` VALUES (83, '2024-03-17 21:59:22', '车辆名称3', '类型3', '规格3', 3, '取车地点3', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数3', 3, 'file/huiyuanzucheCheliangtupian3.jpg,file/huiyuanzucheCheliangtupian4.jpg,file/huiyuanzucheCheliangtupian5.jpg', '未支付', '已归还', '会员账号3', '会员姓名3', '会员身份证3', '会员手机3');
INSERT INTO `huiyuanzuche` VALUES (84, '2024-03-17 21:59:22', '车辆名称4', '类型4', '规格4', 4, '取车地点4', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数4', 4, 'file/huiyuanzucheCheliangtupian4.jpg,file/huiyuanzucheCheliangtupian5.jpg,file/huiyuanzucheCheliangtupian6.jpg', '未支付', '已归还', '会员账号4', '会员姓名4', '会员身份证4', '会员手机4');
INSERT INTO `huiyuanzuche` VALUES (85, '2024-03-17 21:59:22', '车辆名称5', '类型5', '规格5', 5, '取车地点5', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数5', 5, 'file/huiyuanzucheCheliangtupian5.jpg,file/huiyuanzucheCheliangtupian6.jpg,file/huiyuanzucheCheliangtupian7.jpg', '未支付', '已归还', '会员账号5', '会员姓名5', '会员身份证5', '会员手机5');
INSERT INTO `huiyuanzuche` VALUES (86, '2024-03-17 21:59:22', '车辆名称6', '类型6', '规格6', 6, '取车地点6', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数6', 6, 'file/huiyuanzucheCheliangtupian6.jpg,file/huiyuanzucheCheliangtupian7.jpg,file/huiyuanzucheCheliangtupian8.jpg', '未支付', '已归还', '会员账号6', '会员姓名6', '会员身份证6', '会员手机6');
INSERT INTO `huiyuanzuche` VALUES (1724406025835, '2024-08-23 17:40:25', '车辆名称4', '类型4', '规格4', 4, '北京', '2024-08-24 00:00:00', '2024-08-27 00:00:00', '4', 16, 'file/cheliangCheliangtupian4.jpg,file/cheliangCheliangtupian5.jpg,file/cheliangCheliangtupian6.jpg', '已支付', '可租', '会员账号1', '会员姓名1', '441622200101010001', '19819881111');

-- ----------------------------
-- Table structure for menu
-- ----------------------------
DROP TABLE IF EXISTS `menu`;
CREATE TABLE `menu`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '菜单',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '菜单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of menu
-- ----------------------------
INSERT INTO `menu` VALUES (1, '2024-03-17 21:59:22', '[\r\n    {\r\n        \"backMenu\": [\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-rank\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"会员还车\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"huiyuanhaiche\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common4\",\r\n                \"menu\": \"会员还车管理\",\r\n                \"unicode\": \"&#xedab;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-copy\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"还车\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"haiche\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common42\",\r\n                \"menu\": \"还车管理\",\r\n                \"unicode\": \"&#xef24;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-similar\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"会员租车\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"huiyuanzuche\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common45\",\r\n                \"menu\": \"会员租车管理\",\r\n                \"unicode\": \"&#xef3b;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-camera\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"租车\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"zuche\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common13\",\r\n                \"menu\": \"租车管理\",\r\n                \"unicode\": \"&#xedf7;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-vipcard\",\r\n                        \"buttons\": [\r\n                            \"新增\",\r\n                            \"查看\",\r\n                            \"修改\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"取车地点\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"quchedidian\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common33\",\r\n                \"menu\": \"取车地点管理\",\r\n                \"unicode\": \"&#xee6a;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-addressbook\",\r\n                        \"buttons\": [\r\n                            \"新增\",\r\n                            \"查看\",\r\n                            \"修改\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"车辆类型\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"cheliangleixing\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common4\",\r\n                \"menu\": \"车辆类型管理\",\r\n                \"unicode\": \"&#xedab;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-wenzi\",\r\n                        \"buttons\": [\r\n                            \"新增\",\r\n                            \"查看\",\r\n                            \"修改\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"车辆\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"cheliang\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common35\",\r\n                \"menu\": \"车辆管理\",\r\n                \"unicode\": \"&#xee8c;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-medal\",\r\n                        \"buttons\": [\r\n                            \"新增\",\r\n                            \"查看\",\r\n                            \"修改\",\r\n                            \"删除\",\r\n                            \"审核\"\r\n                        ],\r\n                        \"menu\": \"会员\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"huiyuan\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-user3\",\r\n                \"menu\": \"会员管理\",\r\n                \"unicode\": \"&#xef99;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-medal\",\r\n                        \"buttons\": [\r\n                            \"新增\",\r\n                            \"查看\",\r\n                            \"修改\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"用户\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"yonghu\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-user1\",\r\n                \"menu\": \"用户管理\",\r\n                \"unicode\": \"&#xef97;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-vip\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"修改\"\r\n                        ],\r\n                        \"menu\": \"管理员\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"users\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common9\",\r\n                \"menu\": \"管理员管理\",\r\n                \"unicode\": \"&#xedc9;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-camera\",\r\n                        \"buttons\": [\r\n                            \"新增\",\r\n                            \"查看\",\r\n                            \"修改\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"轮播图\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"config\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common3\",\r\n                \"menu\": \"轮播图管理\",\r\n                \"unicode\": \"&#xeda5;\"\r\n            }\r\n        ],\r\n        \"frontMenu\": [\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-flashlightopen\",\r\n                        \"buttons\": [\r\n                            \"支付\"\r\n                        ],\r\n                        \"menu\": \"会员\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"huiyuan\"\r\n                    }\r\n                ],\r\n                \"menu\": \"会员管理\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-skin\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"租车\",\r\n                            \"会员租车\"\r\n                        ],\r\n                        \"menu\": \"车辆\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"cheliang\"\r\n                    }\r\n                ],\r\n                \"menu\": \"车辆管理\"\r\n            }\r\n        ],\r\n        \"hasBackLogin\": \"是\",\r\n        \"hasBackRegister\": \"否\",\r\n        \"hasFrontLogin\": \"否\",\r\n        \"hasFrontRegister\": \"否\",\r\n        \"roleName\": \"管理员\",\r\n        \"tableName\": \"users\"\r\n    },\r\n    {\r\n        \"backMenu\": [\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-copy\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"还车\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"haiche\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common42\",\r\n                \"menu\": \"还车管理\",\r\n                \"unicode\": \"&#xef24;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-camera\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"支付\",\r\n                            \"还车\"\r\n                        ],\r\n                        \"menu\": \"租车\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"zuche\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common13\",\r\n                \"menu\": \"租车管理\",\r\n                \"unicode\": \"&#xedf7;\"\r\n            }\r\n        ],\r\n        \"frontMenu\": [\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-skin\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"租车\",\r\n                            \"会员租车\"\r\n                        ],\r\n                        \"menu\": \"车辆\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"cheliang\"\r\n                    }\r\n                ],\r\n                \"menu\": \"车辆管理\"\r\n            }\r\n        ],\r\n        \"hasBackLogin\": \"否\",\r\n        \"hasBackRegister\": \"否\",\r\n        \"hasFrontLogin\": \"是\",\r\n        \"hasFrontRegister\": \"是\",\r\n        \"roleName\": \"用户\",\r\n        \"tableName\": \"yonghu\"\r\n    },\r\n    {\r\n        \"backMenu\": [\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-rank\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"删除\"\r\n                        ],\r\n                        \"menu\": \"会员还车\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"huiyuanhaiche\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common4\",\r\n                \"menu\": \"会员还车管理\",\r\n                \"unicode\": \"&#xedab;\"\r\n            },\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-similar\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"支付\",\r\n                            \"还车\"\r\n                        ],\r\n                        \"menu\": \"会员租车\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"huiyuanzuche\"\r\n                    }\r\n                ],\r\n                \"fontClass\": \"icon-common45\",\r\n                \"menu\": \"会员租车管理\",\r\n                \"unicode\": \"&#xef3b;\"\r\n            }\r\n        ],\r\n        \"frontMenu\": [\r\n            {\r\n                \"child\": [\r\n                    {\r\n                        \"appFrontIcon\": \"cuIcon-skin\",\r\n                        \"buttons\": [\r\n                            \"查看\",\r\n                            \"租车\",\r\n                            \"会员租车\"\r\n                        ],\r\n                        \"menu\": \"车辆\",\r\n                        \"menuJump\": \"列表\",\r\n                        \"tableName\": \"cheliang\"\r\n                    }\r\n                ],\r\n                \"menu\": \"车辆管理\"\r\n            }\r\n        ],\r\n        \"hasBackLogin\": \"否\",\r\n        \"hasBackRegister\": \"否\",\r\n        \"hasFrontLogin\": \"是\",\r\n        \"hasFrontRegister\": \"是\",\r\n        \"roleName\": \"会员\",\r\n        \"tableName\": \"huiyuan\"\r\n    }\r\n]');

-- ----------------------------
-- Table structure for quchedidian
-- ----------------------------
DROP TABLE IF EXISTS `quchedidian`;
CREATE TABLE `quchedidian`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `didian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地点',
  `yidihaichedian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '异地还车点',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '取车地点' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of quchedidian
-- ----------------------------
INSERT INTO `quchedidian` VALUES (91, '2024-03-17 21:59:22', '地点1', '异地还车点1');
INSERT INTO `quchedidian` VALUES (92, '2024-03-17 21:59:22', '地点2', '异地还车点2');
INSERT INTO `quchedidian` VALUES (93, '2024-03-17 21:59:22', '地点3', '异地还车点3');
INSERT INTO `quchedidian` VALUES (94, '2024-03-17 21:59:22', '地点4', '异地还车点4');
INSERT INTO `quchedidian` VALUES (95, '2024-03-17 21:59:22', '地点5', '异地还车点5');
INSERT INTO `quchedidian` VALUES (96, '2024-03-17 21:59:22', '北京', '异地还车点6');

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'token表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 31, '账号1', 'yonghu', '用户', 'g7jbwq8wdl7rb6qlxa2vgltlee0komgq', '2024-03-17 22:01:28', '2024-08-23 18:36:42');
INSERT INTO `token` VALUES (2, 1, 'admin', 'users', '管理员', 'kjznhwunqlobrxwu619srcw1e6nhx5wg', '2024-08-23 16:30:31', '2024-08-23 18:38:15');
INSERT INTO `token` VALUES (3, 76, '会员账号6', 'huiyuan', '会员', 'puge8c0hssjtxkr50a3xx8n0e5gytdzq', '2024-08-23 16:38:44', '2024-08-23 17:41:25');
INSERT INTO `token` VALUES (4, 71, '会员账号1', 'huiyuan', '会员', '7ndqpyos8jtf4ax7uy51sdq2lqa000yf', '2024-08-23 17:39:50', '2024-08-23 18:39:51');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `role` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '管理员' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, '2024-03-17 21:59:22', 'admin', 'admin', '管理员');

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `xingbie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `shenfenzheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '身份证',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  `touxiang` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '头像',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `zhanghao`(`zhanghao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES (31, '2024-03-17 21:59:22', '账号1', '123456', '男', '姓名1', '441622200101010001', '19819881111', 'file/yonghuTouxiang1.jpg');
INSERT INTO `yonghu` VALUES (32, '2024-03-17 21:59:22', '账号2', '123456', '男', '姓名2', '441622200202020002', '19819881112', 'file/yonghuTouxiang2.jpg');
INSERT INTO `yonghu` VALUES (33, '2024-03-17 21:59:22', '账号3', '123456', '男', '姓名3', '441622200303030003', '19819881113', 'file/yonghuTouxiang3.jpg');
INSERT INTO `yonghu` VALUES (34, '2024-03-17 21:59:22', '账号4', '123456', '男', '姓名4', '441622200404040004', '19819881114', 'file/yonghuTouxiang4.jpg');
INSERT INTO `yonghu` VALUES (35, '2024-03-17 21:59:22', '账号5', '123456', '男', '姓名5', '441622200505050005', '19819881115', 'file/yonghuTouxiang5.jpg');
INSERT INTO `yonghu` VALUES (36, '2024-03-17 21:59:22', '账号6', '123456', '男', '姓名6', '441622200606060006', '19819881116', 'file/yonghuTouxiang6.jpg');

-- ----------------------------
-- Table structure for zuche
-- ----------------------------
DROP TABLE IF EXISTS `zuche`;
CREATE TABLE `zuche`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `cheliangmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '车辆名称',
  `leixing` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类型',
  `guige` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格',
  `jiage` double NULL DEFAULT NULL COMMENT '价格',
  `quchedidian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '取车地点',
  `zuchekaishishijian` datetime NULL DEFAULT NULL COMMENT '租车开始时间',
  `zuchejieshushijian` datetime NULL DEFAULT NULL COMMENT '租车结束时间',
  `zuchetianshu` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租车天数',
  `zongjia` double NULL DEFAULT NULL COMMENT '总价',
  `cheliangtupian` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '车辆图片',
  `ispay` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否支付',
  `zhuangtai` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态',
  `zhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  `shenfenzheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '身份证',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1724405827582 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '租车' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of zuche
-- ----------------------------
INSERT INTO `zuche` VALUES (61, '2024-03-17 21:59:22', '车辆名称1', '类型1', '规格1', 1, '取车地点1', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数1', 1, 'file/zucheCheliangtupian1.jpg,file/zucheCheliangtupian2.jpg,file/zucheCheliangtupian3.jpg', '未支付', '已归还', '账号1', '姓名1', '手机1', '身份证1');
INSERT INTO `zuche` VALUES (62, '2024-03-17 21:59:22', '车辆名称2', '类型2', '规格2', 2, '取车地点2', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数2', 2, 'file/zucheCheliangtupian2.jpg,file/zucheCheliangtupian3.jpg,file/zucheCheliangtupian4.jpg', '未支付', '已归还', '账号2', '姓名2', '手机2', '身份证2');
INSERT INTO `zuche` VALUES (63, '2024-03-17 21:59:22', '车辆名称3', '类型3', '规格3', 3, '取车地点3', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数3', 3, 'file/zucheCheliangtupian3.jpg,file/zucheCheliangtupian4.jpg,file/zucheCheliangtupian5.jpg', '未支付', '已归还', '账号3', '姓名3', '手机3', '身份证3');
INSERT INTO `zuche` VALUES (64, '2024-03-17 21:59:22', '车辆名称4', '类型4', '规格4', 4, '取车地点4', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数4', 4, 'file/zucheCheliangtupian4.jpg,file/zucheCheliangtupian5.jpg,file/zucheCheliangtupian6.jpg', '未支付', '已归还', '账号4', '姓名4', '手机4', '身份证4');
INSERT INTO `zuche` VALUES (65, '2024-03-17 21:59:22', '车辆名称5', '类型5', '规格5', 5, '取车地点5', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数5', 5, 'file/zucheCheliangtupian5.jpg,file/zucheCheliangtupian6.jpg,file/zucheCheliangtupian7.jpg', '未支付', '已归还', '账号5', '姓名5', '手机5', '身份证5');
INSERT INTO `zuche` VALUES (66, '2024-03-17 21:59:22', '车辆名称6', '类型6', '规格6', 6, '取车地点6', '2024-03-17 21:59:22', '2024-03-17 21:59:22', '租车天数6', 6, 'file/zucheCheliangtupian6.jpg,file/zucheCheliangtupian7.jpg,file/zucheCheliangtupian8.jpg', '未支付', '已归还', '账号6', '姓名6', '手机6', '身份证6');
INSERT INTO `zuche` VALUES (1724405101987, '2024-08-23 17:25:01', '车辆名称1', '类型1', '规格1', 1, '地点1', '2024-08-23 17:24:23', '2024-08-24 00:00:00', '1', 1, 'file/cheliangCheliangtupian1.jpg,file/cheliangCheliangtupian2.jpg,file/cheliangCheliangtupian3.jpg', '已支付', '已归还', '账号1', '姓名1', '19819881111', '441622200101010001');
INSERT INTO `zuche` VALUES (1724405827581, '2024-08-23 17:37:07', '车辆名称6', '类型6', '规格6', 6, '地点2', '2024-08-23 17:36:55', '2024-08-24 00:00:00', '1', 6, 'file/cheliangCheliangtupian6.jpg,file/cheliangCheliangtupian7.jpg,file/cheliangCheliangtupian8.jpg', '已支付', '未归还', '账号1', '姓名1', '19819881111', '441622200101010001');

SET FOREIGN_KEY_CHECKS = 1;
