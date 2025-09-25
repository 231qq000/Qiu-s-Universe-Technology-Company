/*
 Navicat Premium Data Transfer

 Source Server         : c
 Source Server Type    : MySQL
 Source Server Version : 80042 (8.0.42)
 Source Host           : localhost:3306
 Source Schema         : test

 Target Server Type    : MySQL
 Target Server Version : 80042 (8.0.42)
 File Encoding         : 65001

 Date: 25/09/2025 21:47:01
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for aboutmessage
-- ----------------------------
DROP TABLE IF EXISTS `aboutmessage`;
CREATE TABLE `aboutmessage`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `company_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公司名称',
  `company_name_en` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公司英文名称',
  `phone` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '电话信息',
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公司地址',
  `email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '电子邮箱',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '公司信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of aboutmessage
-- ----------------------------
INSERT INTO `aboutmessage` VALUES (1, '邱氏宇宙科技有限公司', 'Qiushi Space Technology Co., Ltd.', '400-123-4567（合作咨询） | 0755-88886666（总部）', '中国 · 广东省 · 深圳市\n南山区科技园宇宙探索大厦A座25-28层', 'contact@qiushigroup.com（商务合作） | tech@qiushigroup.com（技术咨询）');

-- ----------------------------
-- Table structure for company_about
-- ----------------------------
DROP TABLE IF EXISTS `company_about`;
CREATE TABLE `company_about`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `culture_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '邱氏文化标题',
  `culture_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '邱氏文化内容',
  `culture_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '邱氏文化图片路径',
  `mission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '企业使命',
  `vision` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '企业愿景',
  `concept` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '企业理念',
  `spirit` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '企业精神',
  `exploration_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '探索相关文字',
  `history_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '邱氏历程标题',
  `history_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '邱氏历程内容',
  `time` datetime NOT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '走进邱氏集团信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of company_about
-- ----------------------------
INSERT INTO `company_about` VALUES (1, '邱氏文化', '', 'img\\走进邱氏集团.png', '为人类星际探索提供前沿宇宙科技与整体解决方案', '致力于成为宇宙科技领域的全球引领者', '以宇宙探索需求为导向，坚持科技领先、服务创新，推动人类星际事业持续发展', '传承航天精神，严谨专注，追求技术卓越，精益求精，以开拓宇宙为行为准则', '每一次对宇宙的探索，都是人类迈向星际文明的收获。', '邱氏历程', '[成立初期年份] 邱氏集团应人类探索宇宙的时代号召，投入巨资成立，致力于宇宙科技研发，建设先进的航天研发基地与航天器生产中心。\n[后续关键年份 1] 邱氏集团自主研发的首颗试验卫星成功发射，开启企业宇宙探索征程，相关技术迅速在航天领域崭露头角。\n[后续关键年份 2] 邱氏集团首批航天器获得国际航天质量体系认证，推出的新型卫星系统，在全球航天应用领域引发关注，并成功参与国际航天合作项目。\n[后续关键年份 3] 邱氏集团荣获 \"全球航天创新企业\" 等多项重磅荣誉，其在宇宙科技领域的影响力进一步扩大，成为行业内备受瞩目的领军力量。', '2025-09-25 10:14:17');

-- ----------------------------
-- Table structure for companyinfo
-- ----------------------------
DROP TABLE IF EXISTS `companyinfo`;
CREATE TABLE `companyinfo`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '模块标题（如“企业文化”）',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '模块内容',
  `img_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配图URL',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of companyinfo
-- ----------------------------
INSERT INTO `companyinfo` VALUES (1, '企业文化', '企业使命:为人类探索宇宙提供前沿科技与整体解决方案\n企业原景:致力于成为宇宙科技领域的全球引领者\n公司价值观:以探索精神勇攀科技高峰，以协同之心共筑星际未来，追求卓越\n企业理念:以宇宙探索需求为导向，坚持科技领先，推动人类星际事业持续发展\n企业精神:传承航天精神，严谨专注，追求技术卓越，以开拓宇宙为行为准则\n第一条：星际探索使命至高无上\n第二条:创新为本，一切以突破宇宙科技难题为中心\n第三条:技术为王，追求宇宙科技极致的决心不可动摇\n第四条:协同为赢，永远站在宇宙科技的最前沿\n第五条:合作共生,所有合作伙件的利益就是我们的益\n第六条:星际共创，人类的宇宙未来价值远胜个体的探索成就\n推动人类宇宙科技进步，为星际文明发展贡献力量，服务全人类的星际探索事业', 'img/邱氏航天器.png');
INSERT INTO `companyinfo` VALUES (2, '邱氏集团简介', '邱氏宇宙科技有限公司，是全球宇宙探索的创导者，国内首家推出 “星际探索全链路系统” 的大型宇宙科技企业。公司成立以来，先后投入巨额资金，拥有先进的航天研发基地与智能化生产体系。邱氏宇宙科技率先在行业内实现宇宙科技产业升级，重金打造国内领先的 “星际探索柔性研发生产服务系统”。从全球引进顶尖航天科技设备，并自主开发宇宙探索数字化柔性定制管理系统，实现从航天技术研发到航天器生产的智能化管理，邱氏 “星际探索 5.0 系统”，先后荣获多项国际航天专利，开创性的宇宙科技整体解决方案引领行业发展方向。邱氏集团秉持 “以极致科技助力每一次星际探索” 的理念，凭借前沿的宇宙科技与可靠的产品服务，先后荣获 “全球航天创新企业”“星际探索领军品牌”“宇宙科技十大影响力企业” 等殊荣。先后通过 “国际航天质量体系认证”“星际探索安全体系认证” 等国内国际专业机构认证，在全球宇宙科技领域拥有较高的行业影响力与市场认可度。', 'img/邱氏火箭.png');

-- ----------------------------
-- Table structure for dept
-- ----------------------------
DROP TABLE IF EXISTS `dept`;
CREATE TABLE `dept`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '部门名称',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dept
-- ----------------------------
INSERT INTO `dept` VALUES (1, '学工部', '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `dept` VALUES (2, '教研部', '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `dept` VALUES (3, '咨询部', '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `dept` VALUES (4, '就业部', '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `dept` VALUES (5, '人事部', '2025-05-14 17:28:22', '2025-05-14 17:28:22');

-- ----------------------------
-- Table structure for emp
-- ----------------------------
DROP TABLE IF EXISTS `emp`;
CREATE TABLE `emp`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '123456' COMMENT '密码',
  `name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '姓名',
  `gender` tinyint UNSIGNED NOT NULL COMMENT '性别, 说明: 1 男, 2 女',
  `image` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图像',
  `job` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '职位, 说明: 1 班主任,2 讲师, 3 学工主管, 4 教研主管, 5 咨询师',
  `entrydate` date NULL DEFAULT NULL COMMENT '入职时间',
  `dept_id` int UNSIGNED NULL DEFAULT NULL COMMENT '部门ID',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of emp
-- ----------------------------
INSERT INTO `emp` VALUES (1, 'jinyong', '123456', '金庸', 1, '1.jpg', 4, '2000-01-01', 2, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (2, 'zhangwuji', '123456', '张无忌', 1, '2.jpg', 2, '2015-01-01', 2, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (3, 'yangxiao', '123456', '杨逍', 1, '3.jpg', 2, '2008-05-01', 2, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (4, 'weiyixiao', '123456', '韦一笑', 1, '4.jpg', 2, '2007-01-01', 2, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (5, 'changyuchun', '123456', '常遇春', 1, '5.jpg', 2, '2012-12-05', 2, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (6, 'xiaozhao', '123456', '小昭', 2, '6.jpg', 3, '2013-09-05', 1, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (7, 'jixiaofu', '123456', '纪晓芙', 2, '7.jpg', 1, '2005-08-01', 1, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (8, 'zhouzhiruo', '123456', '周芷若', 2, '8.jpg', 1, '2014-11-09', 1, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (9, 'dingminjun', '123456', '丁敏君', 2, '9.jpg', 1, '2011-03-11', 1, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (10, 'zhaomin', '123456', '赵敏', 2, '10.jpg', 1, '2013-09-05', 1, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (11, 'luzhangke', '123456', '鹿杖客', 1, '11.jpg', 5, '2007-02-01', 3, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (12, 'hebiweng', '123456', '鹤笔翁', 1, '12.jpg', 5, '2008-08-18', 3, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (13, 'fangdongbai', '123456', '方东白', 1, '13.jpg', 5, '2012-11-01', 3, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (14, 'zhangsanfeng', '123456', '张三丰', 1, '14.jpg', 2, '2002-08-01', 2, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (15, 'yulianzhou', '123456', '俞莲舟', 1, '15.jpg', 2, '2011-05-01', 2, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (16, 'songyuanqiao', '123456', '宋远桥', 1, '16.jpg', 2, '2007-01-01', 2, '2025-05-14 17:28:22', '2025-05-14 17:28:22');
INSERT INTO `emp` VALUES (17, 'chenyouliang', '123456', '陈友谅', 1, '17.jpg', NULL, '2015-03-21', NULL, '2025-05-14 17:28:22', '2025-05-14 17:28:22');

-- ----------------------------
-- Table structure for emp2
-- ----------------------------
DROP TABLE IF EXISTS `emp2`;
CREATE TABLE `emp2`  (
  `id` int NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `gender` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `age` int NULL DEFAULT NULL,
  `position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `salary` int NULL DEFAULT NULL,
  `hire_date` date NULL DEFAULT NULL,
  `manager_id` int NULL DEFAULT NULL,
  `department_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of emp2
-- ----------------------------
INSERT INTO `emp2` VALUES (1, '金庸', '男', 66, '总裁', 20000, '2000-01-01', NULL, 5);
INSERT INTO `emp2` VALUES (2, '张无忌', '男', 20, '项目经理', 12500, '2005-12-05', 1, 1);
INSERT INTO `emp2` VALUES (3, '杨逍', '男', 33, '开发', 8400, '2000-11-03', 2, 1);
INSERT INTO `emp2` VALUES (4, '韦一笑', '男', 48, '开发', 11000, '2002-02-05', 2, 1);
INSERT INTO `emp2` VALUES (5, '常遇春', '男', 43, '开发', 10500, '2004-07-09', 3, 1);
INSERT INTO `emp2` VALUES (6, '小昭', '女', 19, '程序员鼓励师', 6600, '2004-10-12', 2, 1);
INSERT INTO `emp2` VALUES (7, '灭绝', '女', 60, '财务总监', 8500, '2002-09-12', 1, 3);
INSERT INTO `emp2` VALUES (8, '周芷若', '女', 19, '会计', 4800, '2006-06-02', 7, 3);
INSERT INTO `emp2` VALUES (9, '丁敏君', '女', 23, '出纳', 5250, '2009-05-12', 7, 3);
INSERT INTO `emp2` VALUES (10, '赵敏', '女', 20, '市场部总监', 12500, '2002-02-05', 1, 2);
INSERT INTO `emp2` VALUES (11, '鹿杖客', '男', 56, '职员', 3750, '2006-12-05', 10, 2);
INSERT INTO `emp2` VALUES (12, '鹤笔翁', '男', 19, '职员', 3750, '2006-05-25', 10, 2);
INSERT INTO `emp2` VALUES (13, '方东白', '男', 19, '职员', 5500, '2002-11-05', 10, 2);
INSERT INTO `emp2` VALUES (14, '张三丰', '男', 88, '销售总监', 14000, '2003-06-15', 1, 4);
INSERT INTO `emp2` VALUES (15, '俞莲舟', '女', 38, '销售', 4600, '2003-07-05', 14, 4);
INSERT INTO `emp2` VALUES (16, '宋远桥', '男', 40, '销售', 4600, '2004-09-18', 14, 4);
INSERT INTO `emp2` VALUES (17, '陈友谅', '男', 42, NULL, 2000, '2010-06-16', 1, NULL);

-- ----------------------------
-- Table structure for headerlogo
-- ----------------------------
DROP TABLE IF EXISTS `headerlogo`;
CREATE TABLE `headerlogo`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `logo_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of headerlogo
-- ----------------------------
INSERT INTO `headerlogo` VALUES (1, 'img\\邱氏集团logo图1.png', '666-888-6666');

-- ----------------------------
-- Table structure for indexdisplay
-- ----------------------------
DROP TABLE IF EXISTS `indexdisplay`;
CREATE TABLE `indexdisplay`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `image_path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of indexdisplay
-- ----------------------------
INSERT INTO `indexdisplay` VALUES (1, '星际探索全链路系统', 'img/邱1.png');
INSERT INTO `indexdisplay` VALUES (2, '航天器核心装备', 'img/邱2.png');
INSERT INTO `indexdisplay` VALUES (3, '卫星应用解决方案', 'img/邱3.png');
INSERT INTO `indexdisplay` VALUES (4, '星际探测设备', 'img/邱4.png');

-- ----------------------------
-- Table structure for indexinfo
-- ----------------------------
DROP TABLE IF EXISTS `indexinfo`;
CREATE TABLE `indexinfo`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '内容',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片路径',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '邱氏集团品牌简介表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of indexinfo
-- ----------------------------
INSERT INTO `indexinfo` VALUES (1, '邱氏集团品牌简介', '邱氏集团，作为宇宙科技领域的先锋企业，自创立以来，便以 \"探索宇宙边界，赋能星际未来\" 为使命，全力投身于卫星、航天器等前沿宇宙项目的研发与探索。\r\n\r\n集团汇聚了全球顶尖的航天科技人才，搭建起先进的航天研发基地与智能化航天器生产体系。凭借着对宇宙科技的执着追求与创新突破，邱氏集团率先实现宇宙科技产业升级，打造出国内领先的 \"星际探索全链路系统\"。\r\n\r\n从自主研发首颗试验卫星成功发射，到新型航天器获得国际航天质量体系认证并参与国际航天合作项目，邱氏集团在宇宙科技领域不断取得里程碑式成果。其研发的卫星系统、航天器等产品，在全球航天应用领域引发广泛关注，为人类星际探索事业提供了坚实的科技支撑，也让邱氏集团成为行业内极具影响力的领军者，朝着 \"成为宇宙科技领域全球引领者\" 的愿景稳步迈进。', 'img/简介.png');

-- ----------------------------
-- Table structure for indexmessage
-- ----------------------------
DROP TABLE IF EXISTS `indexmessage`;
CREATE TABLE `indexmessage`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `company_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公司名称',
  `company_introduction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公司简介',
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片路径',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '首页相关信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of indexmessage
-- ----------------------------
INSERT INTO `indexmessage` VALUES (1, '寰宇通信', '星际通信解决方案提供商，为星际探索搭建稳定通信桥梁。', 'img\\寰宇通信.png');
INSERT INTO `indexmessage` VALUES (2, '银河数据', '专业星际数据处理中心，高效分析海量探测数据。', 'img\\银河数据.png');
INSERT INTO `indexmessage` VALUES (3, '星际导航', '高精度星际导航系统，保障航天器精准运行。', 'img\\星际导航.png');
INSERT INTO `indexmessage` VALUES (4, '太空材料', '特种航天材料研发，助力航天器应对极端环境。', 'img\\太空材料.png');

-- ----------------------------
-- Table structure for indexnews
-- ----------------------------
DROP TABLE IF EXISTS `indexnews`;
CREATE TABLE `indexnews`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `pic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `date` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of indexnews
-- ----------------------------
INSERT INTO `indexnews` VALUES (1, '邱1.png', '2025-09-15', '邱氏集团成功发射新一代通信卫星', '邱氏集团在深空通信领域取得重大突破，成功发射新一代通信卫星...');
INSERT INTO `indexnews` VALUES (2, '邱2.png', '2025-09-10', '星际探索5.0系统通过国际航天质量认证', '邱氏集团自主研发的星际探索5.0系统通过国际航天质量体系认证...');
INSERT INTO `indexnews` VALUES (3, '邱3.png', '2025-09-05', '深空探测器首次捕获外太阳系信号', '邱氏集团研发的深空探测器成功捕获外太阳系信号，实现重大突破...');

-- ----------------------------
-- Table structure for joinform
-- ----------------------------
DROP TABLE IF EXISTS `joinform`;
CREATE TABLE `joinform`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of joinform
-- ----------------------------
INSERT INTO `joinform` VALUES (1, 'yang', '17689231231', '231@qq.com', 'qweqwe');
INSERT INTO `joinform` VALUES (2, 'yang', '17689231231', '231@qq.com', 'qweqwe');
INSERT INTO `joinform` VALUES (3, 'ang', '17689231231', '231@qq.com', 'kkk');
INSERT INTO `joinform` VALUES (4, 'loan', '17699999999', '444@qq.com', 'ppp');

-- ----------------------------
-- Table structure for messageboard
-- ----------------------------
DROP TABLE IF EXISTS `messageboard`;
CREATE TABLE `messageboard`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `messageboard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of messageboard
-- ----------------------------
INSERT INTO `messageboard` VALUES (1, 'yang', '17689231231', '2316183641@qq.com', '合作');
INSERT INTO `messageboard` VALUES (2, 'yang', '17689231231', '2316183641@qq.com', '快快快');
INSERT INTO `messageboard` VALUES (3, 'yang', '17689231231', '111@qq.com', 'Lll');
INSERT INTO `messageboard` VALUES (4, 'iii', '17698333333', '111@qq.com', 'poan');

-- ----------------------------
-- Table structure for newdetail
-- ----------------------------
DROP TABLE IF EXISTS `newdetail`;
CREATE TABLE `newdetail`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '新闻ID',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '新闻标题',
  `date` date NOT NULL COMMENT '新闻日期',
  `source` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '新闻来源',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '新闻内容（支持HTML格式）',
  `img` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '新闻封面图片路径',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 105 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of newdetail
-- ----------------------------
INSERT INTO `newdetail` VALUES (101, '邱氏集团新一代星际探测器成功完成地面测试', '2025-09-15', '邱氏集团官方', '<img src=\"img/news_detail1.png\" alt=\"星际探测器地面测试场景\">\n<p>近日，邱氏集团自主研发的新一代星际探测器顺利完成全部地面测试项目，这标志着该探测器在技术成熟度与可靠性方面达到国际先进水平，为后续的深空探测任务奠定了坚实基础。</p>\n<p><strong>多维度测试，全面验证性能</strong>：此次地面测试涵盖了极端环境模拟、动力系统效能、探测载荷精度等多个关键维度。在模拟深空极端温度（-180℃至150℃）、强辐射等环境的测试舱内，探测器各系统运行稳定，核心部件未出现任何故障。动力系统在持续满负荷运转72小时测试中，表现出了高效且持久的动力输出能力，能源转化率达到92%，远超设计预期的85%。</p>\n<p>搭载的高精度探测载荷更是测试中的亮点，对模拟天体样本的分析精度达到了微米级，能精准识别各类星际物质成分，包括稀有金属元素与有机化合物，为未来深空资源勘探提供了关键技术支撑。</p>\n<p><strong>技术突破，引领行业发展</strong>：该星际探测器集成了邱氏集团多项自主研发的核心技术。其中，新型轻质耐高温材料的应用，使探测器在保证结构强度的同时，有效降低了30%的自身重量，显著提升了深空航行的续航能力。</p>\n<p>自主研发的智能导航与避障系统，采用多源融合定位技术，可根据深空环境实时调整飞行路径，应对小行星带等复杂星际空间的碰撞风险，系统响应时间低于0.1秒，大大提高了探测器的生存与探测能力。</p>\n<p>邱氏集团研发总监表示：\"此次地面测试的成功，验证了我们在星际探测领域的技术积累。下一步，我们将根据测试数据进行最后的优化调试，预计明年一季度将发射升空，开启针对火星卫星的探测任务。\"</p>\n<a href=\"news.html\" class=\"back-link\"><i class=\"fa fa-arrow-left\"></i> 返回新闻列表</a>', 'img/news_detail1.png');
INSERT INTO `newdetail` VALUES (102, '邱氏与国际航天组织达成深度合作，共推星际通信技术发展', '2025-09-10', '邱氏集团官方', '<img src=\"img/news_detail2.png\" alt=\"国际航天合作签约仪式\">\n<p>9月8日，邱氏集团与国际航天探索联盟（ISEA）在京正式签署深度合作协议，双方将在星际通信技术领域展开为期5年的全方位合作，共同推动人类星际通信事业的发展。</p>\n<p><strong>资源共享，优势互补</strong>：根据合作协议，邱氏集团将提供其在量子通信、超远距离信号传输方面的6项核心专利技术，而ISEA则将开放其全球航天测控网络资源，包括12个地面观测站和3颗中继卫星，双方将共同建设覆盖太阳系内的星际通信网络。</p>\n<p>邱氏集团CEO在签约仪式上表示：\"此次合作将打破星际通信领域的技术壁垒，我们的量子加密通信技术与ISEA的全球观测网络结合，有望将星际通信延迟降低40%，信号稳定性提升60%。\"</p>\n<p><strong>聚焦前沿，攻克难题</strong>：合作双方计划联合组建50人的专项研发团队，重点攻关三大技术难题：深空通信信号衰减问题、长距离传输延迟优化、极端环境下通信设备稳定性保障。首个合作项目将聚焦于月球基地与地球间的高速通信系统建设，预计2026年启动实地测试。</p>\n<p>国际航天探索联盟主席评价道：\"邱氏集团在星际通信领域的技术创新令人印象深刻，这次合作将加速人类深空探测的进程，为未来的月球基地、火星探索提供关键通信保障。\"</p>\n<a href=\"news.html\" class=\"back-link\"><i class=\"fa fa-arrow-left\"></i> 返回新闻列表</a>', 'img/news_detail2.png');
INSERT INTO `newdetail` VALUES (103, '邱氏航天柔性生产系统获国家级科技进步奖', '2025-09-05', '邱氏集团官方', '<img src=\"img/news_detail3.png\" alt=\"航天柔性生产系统车间\">\n<p>近日，2025年度国家级科技进步奖评选结果揭晓，邱氏集团自主研发的\"航天装备柔性智能制造系统\"荣获二等奖，这是我国航天制造领域今年获得的最高荣誉之一。</p>\n<p><strong>创新模式，颠覆传统</strong>：传统航天制造模式存在生产周期长、定制化能力弱等问题，一套航天器核心部件的生产周期通常需要6-8个月。邱氏航天柔性生产系统创新采用\"模块化设计+智能机器人集群+数字孪生\"三位一体模式，将生产周期缩短至2个月，定制化响应速度提升300%。</p>\n<p>该系统包含126台智能工业机器人和全流程数字监控平台，可实现从设计图纸到成品的全自动化生产，产品合格率从传统模式的92%提升至99.5%。</p>\n<p><strong>广泛应用，成效显著</strong>：目前该系统已在邱氏集团天津生产基地全面应用，累计生产航天器核心部件300余套，服务于我国探月工程、火星探测等多个国家级项目，直接经济效益超过15亿元。</p>\n<p>评审专家认为，该系统的成功研发打破了国外在航天高端制造领域的技术垄断，使我国航天装备生产能力跃居世界前列，为航天产业的规模化、产业化发展提供了关键支撑。</p>\n<a href=\"news.html\" class=\"back-link\"><i class=\"fa fa-arrow-left\"></i> 返回新闻列表</a>', 'img/news_detail3.png');
INSERT INTO `newdetail` VALUES (104, '邱氏集团受邀参加全球宇宙科技峰会，分享前沿研发成果', '2025-08-30', '邱氏集团官方', '<img src=\"img/news_detail4.png\" alt=\"全球宇宙科技峰会现场\">\n<p>8月28日，2025全球宇宙科技峰会在瑞士日内瓦召开，邱氏集团作为唯一受邀的中国企业，在会上发布了其在深空探测与星际资源开发领域的最新研发成果，引发国际社会广泛关注。</p>\n<p><strong>前沿成果，惊艳全场</strong>：峰会上，邱氏集团展示了两项突破性技术：一是可重复使用的深空探测器推进系统，采用新型离子推进技术，续航能力达到传统化学推进系统的5倍；二是基于人工智能的星际资源勘探算法，能快速识别小行星上的稀有金属资源，识别准确率达97%。</p>\n<p>集团首席科学家在主题演讲中表示：\"我们的目标是在2030年前实现小行星资源的商业化开采，目前已完成对3颗近地小行星的资源勘探评估，其中一颗含有约500万吨镍和300万吨铁。\"</p>\n<p><strong>国际合作，共筑未来</strong>：峰会期间，邱氏集团与欧洲航天局、美国太空探索技术公司等10余家国际机构和企业达成合作意向，计划共同推进\"近地小行星资源开发计划\"和\"月球永久基地建设方案\"。</p>\n<p>联合国宇宙事务办公室主任高度评价邱氏集团的技术创新：\"中国企业在宇宙科技领域的快速崛起令人瞩目，邱氏集团的研发成果为人类开发太空资源提供了切实可行的技术路径。\"</p>\n<a href=\"news.html\" class=\"back-link\"><i class=\"fa fa-arrow-left\"></i> 返回新闻列表</a>', 'img/news_detail4.png');

-- ----------------------------
-- Table structure for productdetail
-- ----------------------------
DROP TABLE IF EXISTS `productdetail`;
CREATE TABLE `productdetail`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '产品ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品名称',
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品描述',
  `img` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品图片路径',
  `core_params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '产品核心参数',
  `mission_vision` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '企业使命与理念',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 108 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of productdetail
-- ----------------------------
INSERT INTO `productdetail` VALUES (101, '星际探索5.0系统', '邱氏集团自主研发的星际探索5.0系统，是国内首款整合研发、生产、运维全流程的航天核心系统，荣获3项国际航天专利，为多类型航天器定制开发提供强力支撑。', 'img/邱1.png', '系统兼容性：支持载人航天器、无人探测器、通信卫星等12类航天装备定制<br>研发周期压缩：相比传统模式缩短40%，可实现航天器核心部件快速迭代<br>智能运维能力：搭载AI故障预判系统，航天装备在轨故障预警准确率达92%<br>国际认证：通过国际航天质量体系认证、星际探索安全体系认证', '企业使命：突破宇宙边界，为人类星际探索提供前沿科技与整体解决方案<br>企业愿景：致力于成为宇宙科技领域具有全球话语权的引领者<br>公司价值观：以无畏勇气探索宇宙未知，以创新精神驱动科技变革，以责任担当助力星际征程，团结协作，追求卓越<br>企业理念：围绕宇宙探索需求，坚持科技引领、服务星际，促进宇宙科技事业不断向前');
INSERT INTO `productdetail` VALUES (102, '无人探测航天器平台', '邱氏无人探测航天器平台，专为深空探测任务打造，搭载高精度导航与环境感知系统，可在极端宇宙环境下稳定运行，已通过国际航天安全认证，具备长周期星际探测能力。', 'img/邱2.png', '探测范围：支持太阳系内行星及小行星带探测任务<br>续航能力：单次任务可持续工作36个月以上<br>环境适应：-270℃至150℃极端温度环境稳定运行<br>数据传输：配备深空通信天线，支持超远距离数据回传', '企业使命：突破宇宙边界，为人类星际探索提供前沿科技与整体解决方案<br>企业愿景：致力于成为宇宙科技领域具有全球话语权的引领者<br>公司价值观：以无畏勇气探索宇宙未知，以创新精神驱动科技变革，以责任担当助力星际征程，团结协作，追求卓越<br>企业理念：围绕宇宙探索需求，坚持科技引领、服务星际，促进宇宙科技事业不断向前');
INSERT INTO `productdetail` VALUES (103, '通信卫星整体方案', '邱氏通信卫星整体方案，构建覆盖全球的低轨通信网络，支持超高速数据传输，信号延迟低至毫秒级，广泛服务于航天通信、应急救援、全球物联网等场景，推动星际通信领域革新。', 'img/邱3.png', '轨道高度：500-1200公里低地球轨道<br>通信容量：单星支持10Gbps高速数据传输<br>覆盖范围：单星可覆盖地球表面300万平方公里<br>服务寿命：在轨稳定运行15年以上', '企业使命：突破宇宙边界，为人类星际探索提供前沿科技与整体解决方案<br>企业愿景：致力于成为宇宙科技领域具有全球话语权的引领者<br>公司价值观：以无畏勇气探索宇宙未知，以创新精神驱动科技变革，以责任担当助力星际征程，团结协作，追求卓越<br>企业理念：围绕宇宙探索需求，坚持科技引领、服务星际，促进宇宙科技事业不断向前');
INSERT INTO `productdetail` VALUES (104, '柔性研发生产服务系统', '国内首创的航天柔性研发生产服务系统，打破传统航天生产模式局限，实现航天器零部件快速迭代与柔性化生产，生产效率提升40%，为航天产业智能化升级提供核心动力。', 'img/邱4.png', '生产效率：较传统模式提升40%，支持多品种小批量定制<br>迭代周期：核心零部件研发周期缩短至3个月以内<br>智能程度：搭载数字孪生技术，实现全流程可视化管控<br>兼容能力：适配80%以上主流航天器零部件生产标准', '企业使命：突破宇宙边界，为人类星际探索提供前沿科技与整体解决方案<br>企业愿景：致力于成为宇宙科技领域具有全球话语权的引领者<br>公司价值观：以无畏勇气探索宇宙未知，以创新精神驱动科技变革，以责任担当助力星际征程，团结协作，追求卓越<br>企业理念：围绕宇宙探索需求，坚持科技引领、服务星际，促进宇宙科技事业不断向前');
INSERT INTO `productdetail` VALUES (105, '深空探测器', '邱氏深空探测器，搭载新型深空探测载荷，具备强大的星际环境感知与数据采集能力，可对太阳系外天体环境进行精准探测，为星际资源勘探和宇宙奥秘探索提供关键数据支撑。', 'img/邱5.png', '探测载荷：高分辨率成像系统、宇宙射线探测器、矿物成分分析仪<br>探测距离：支持10亿公里级深空探测任务<br>自主导航：具备全自主轨道修正与障碍规避能力<br>能源系统：同位素温差电源，续航能力达10年以上', '企业使命：突破宇宙边界，为人类星际探索提供前沿科技与整体解决方案<br>企业愿景：致力于成为宇宙科技领域具有全球话语权的引领者<br>公司价值观：以无畏勇气探索宇宙未知，以创新精神驱动科技变革，以责任担当助力星际征程，团结协作，追求卓越<br>企业理念：围绕宇宙探索需求，坚持科技引领、服务星际，促进宇宙科技事业不断向前');
INSERT INTO `productdetail` VALUES (106, '卫星地面接收设备', '高灵敏度卫星地面接收设备，采用先进信号接收技术，兼容多型号卫星数据格式，能高效捕获微弱卫星信号，广泛应用于气象监测、地理测绘、航天科研等领域，保障数据精准获取。', 'img/邱6.png', '接收灵敏度：-150dBm微弱信号捕获能力<br>兼容卫星：支持北斗、GPS、伽利略等多系统卫星信号<br>数据处理：具备每秒1GB数据解析能力<br>工作环境：-40℃至60℃极端环境稳定运行', '企业使命：突破宇宙边界，为人类星际探索提供前沿科技与整体解决方案<br>企业愿景：致力于成为宇宙科技领域具有全球话语权的引领者<br>公司价值观：以无畏勇气探索宇宙未知，以创新精神驱动科技变革，以责任担当助力星际征程，团结协作，追求卓越<br>企业理念：围绕宇宙探索需求，坚持科技引领、服务星际，促进宇宙科技事业不断向前');
INSERT INTO `productdetail` VALUES (107, '航天器动力系统', '邱氏航天器动力系统，采用高效环保推进技术，续航能力较传统系统提升50%，能适配载人航天器、无人探测器等多种航天装备，通过严苛太空环境测试，为星际航行提供稳定动力保障。', 'img/邱7.png', '推进效率：较传统化学推进系统提升50%<br>燃料类型：环保型离子推进剂，无污染物排放<br>推力范围：10mN至500mN可调，适配不同任务需求<br>可靠性：通过10万小时地面模拟寿命测试', '企业使命：突破宇宙边界，为人类星际探索提供前沿科技与整体解决方案<br>企业愿景：致力于成为宇宙科技领域具有全球话语权的引领者<br>公司价值观：以无畏勇气探索宇宙未知，以创新精神驱动科技变革，以责任担当助力星际征程，团结协作，追求卓越<br>企业理念：围绕宇宙探索需求，坚持科技引领、服务星际，促进宇宙科技事业不断向前');

-- ----------------------------
-- Table structure for profuilezizhi
-- ----------------------------
DROP TABLE IF EXISTS `profuilezizhi`;
CREATE TABLE `profuilezizhi`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '自增ID',
  `time` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '荣誉获得时间（如：2005年9月17日）',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '荣誉资质内容描述',
  `img_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '荣誉证书图片路径（可选）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '企业荣誉资质表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of profuilezizhi
-- ----------------------------
INSERT INTO `profuilezizhi` VALUES (1, '2023年11月', '邱氏宇宙科技集团“星际探索5.0系统”项目荣获国家科学技术进步奖特等奖，该系统突破传统航天控制技术瓶颈，实现航天器自主导航与智能运维能力的跨越式提升，技术指标达到国际领先水平，为我国深空探测任务提供核心支撑。', 'img/zizhi_qiu1.png');
INSERT INTO `profuilezizhi` VALUES (2, '2024年7月', '邱氏宇宙科技集团因主导“国际月球科研站联合探测计划”，与欧洲空间局（ESA）、美国国家航空航天局（NASA）等12个国家的航天机构达成深度合作，获国际空间研究委员会（COSPAR）国际合作奖，成为首个获此殊荣的中国民营航天企业。', 'img/zizhi_qiu2.png');
INSERT INTO `profuilezizhi` VALUES (3, '2024年6月', '邱氏宇宙科技集团天津生产基地通过国家工业和信息化部“绿色工厂”认证，其航天装备柔性智能制造系统实现生产能耗降低35%、废弃物排放减少40%，成为航天领域绿色低碳转型的标杆企业。', 'img/zizhi_qiu3.png');
INSERT INTO `profuilezizhi` VALUES (4, '2022年9月', '邱氏宇宙科技集团自主研发的“量子通信中继卫星系统”荣获中国航天科技进步奖一等奖，该系统实现地月间量子通信延迟低于0.5秒，信号稳定性达99.9%，为未来星际通信网络建设奠定技术基础。', 'img/zizhi_qiu4.png');

-- ----------------------------
-- Table structure for qqq
-- ----------------------------
DROP TABLE IF EXISTS `qqq`;
CREATE TABLE `qqq`  (
  `id` int NOT NULL COMMENT '艾滴',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '姓名',
  `sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '性别',
  `age` int NOT NULL COMMENT '年龄',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '地址',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `txt` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qqq
-- ----------------------------
INSERT INTO `qqq` VALUES (1, '朱灿', '男', 18, '北京', '1006', '123456', '18 岁的北京青年朱灿，正处于人生的青春年华，充满朝气与活力，怀揣着对未来的憧憬，在学业或兴趣领域积极探索。');
INSERT INTO `qqq` VALUES (2, '朱乐', '女', 88, '上海', '1005', '123456', '88 岁的上海老人朱乐，虽已至耄耋之年，却依旧精神矍铄，用丰富的人生阅历向人们传递着岁月沉淀的智慧与乐观的生活态度。');
INSERT INTO `qqq` VALUES (3, '朱泽', '男', 2, '深圳', '1004', '123456', '年仅 2 岁的深圳孩童朱泽，是家庭与社会的希望，在家人的呵护下，开启了对世界的懵懂认知，每一步成长都备受关注。');
INSERT INTO `qqq` VALUES (4, '朱波', '男', 20, '广州', '1003', '123456', '20 岁的广州小伙朱波，年轻有为，在城市的发展浪潮中，努力追寻自己的梦想，为青春岁月书写奋斗的篇章。');
INSERT INTO `qqq` VALUES (5, '朱鹏', '女', 30, '仙游', '1002', '123456', '30 岁的仙游女士朱鹏，在人生的黄金阶段，无论是在工作岗位还是家庭生活中，都展现出女性的坚韧与担当。');
INSERT INTO `qqq` VALUES (6, '朱烨', '男', 51, '福州', '1001', '123456', '51 岁的福州男士朱烨，在中年时期，凭借丰富的经验与沉稳的性格，在所在领域发光发热，为社会贡献力量。');
INSERT INTO `qqq` VALUES (7, '朱瑞', '女', 33, '南昌', '1007', '123456', '33 岁的南昌女士朱瑞，以其独特的个人魅力与积极的生活状态，在当地展现出新时代女性的风采。');
INSERT INTO `qqq` VALUES (8, '张泽', '男', 41, '莆田', '1008', '123456', '41 岁的莆田男士张泽，在人生的不惑之年，用自己的方式诠释着责任与价值，为身边人树立榜样。');

SET FOREIGN_KEY_CHECKS = 1;
