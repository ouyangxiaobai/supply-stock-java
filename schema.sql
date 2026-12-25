SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;
CREATE TABLE `bsd`  (
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `riqi` date NOT NULL,
  `userid` int(11) NULL DEFAULT NULL,
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bz` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`djid`) USING BTREE,
  INDEX `userid`(`userid`) USING BTREE,
  CONSTRAINT `bsd_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '报损单' ROW_FORMAT = DYNAMIC;
CREATE TABLE `bsdsp`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `spid` int(11) NULL DEFAULT NULL COMMENT '商品id',
  `spname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `spdw` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品单位',
  `spxinghao` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格型号',
  `dj` double NULL DEFAULT NULL COMMENT '单价',
  `sl` int(11) NULL DEFAULT NULL COMMENT '数量',
  `zj` double NULL DEFAULT NULL COMMENT '总价',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `F_Bsdsp_Bsd`(`djid`) USING BTREE,
  INDEX `spid`(`spid`) USING BTREE,
  CONSTRAINT `F_Bsdsp_Bsd` FOREIGN KEY (`djid`) REFERENCES `bsd` (`djid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `bsdsp_ibfk_1` FOREIGN KEY (`spid`) REFERENCES `spxx` (`spid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '报损单商品' ROW_FORMAT = DYNAMIC;
CREATE TABLE `byd`  (
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `riqi` date NOT NULL,
  `userid` int(11) NULL DEFAULT NULL,
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bz` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`djid`) USING BTREE,
  INDEX `userid`(`userid`) USING BTREE,
  CONSTRAINT `byd_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '报溢单' ROW_FORMAT = DYNAMIC;
CREATE TABLE `bydsp`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `spid` int(11) NULL DEFAULT NULL COMMENT '商品id',
  `spname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `spdw` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品单位',
  `spxinghao` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格型号',
  `dj` double NULL DEFAULT NULL COMMENT '单价',
  `sl` int(11) NULL DEFAULT NULL COMMENT '数量',
  `zj` double NULL DEFAULT NULL COMMENT '总价',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_Bydsp_Byd`(`djid`) USING BTREE,
  INDEX `spid`(`spid`) USING BTREE,
  CONSTRAINT `FK_Bydsp_Byd` FOREIGN KEY (`djid`) REFERENCES `byd` (`djid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `bydsp_ibfk_1` FOREIGN KEY (`spid`) REFERENCES `spxx` (`spid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '报溢单商品' ROW_FORMAT = DYNAMIC;
CREATE TABLE `ckd`  (
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `khid` int(11) NULL DEFAULT NULL COMMENT '供应商id',
  `khname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `riqi` date NOT NULL,
  `yfje` double NULL DEFAULT NULL,
  `sfje` double NULL DEFAULT NULL,
  `cbje` double NULL DEFAULT NULL,
  `jystate` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userid` int(11) NULL DEFAULT NULL,
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bz` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`djid`) USING BTREE,
  INDEX `FK_Ckd_Kh`(`khid`) USING BTREE,
  INDEX `FK_Ckd_Users`(`userid`) USING BTREE,
  CONSTRAINT `FK_Ckd_Kh` FOREIGN KEY (`khid`) REFERENCES `kh` (`khid`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `FK_Ckd_Users` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '销售出库' ROW_FORMAT = DYNAMIC;
CREATE TABLE `ckdsp`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `spid` int(11) NULL DEFAULT NULL COMMENT '商品id',
  `spname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `spdw` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品单位',
  `spxinghao` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格型号',
  `lbid` int(11) NULL DEFAULT NULL,
  `lbname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `dj` double NULL DEFAULT NULL COMMENT '单价',
  `sl` int(11) NULL DEFAULT NULL COMMENT '数量',
  `zj` double NULL DEFAULT NULL COMMENT '总价',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_Ckdsp_Ckd`(`djid`) USING BTREE,
  INDEX `spid`(`spid`) USING BTREE,
  CONSTRAINT `FK_Ckdsp_Ckd` FOREIGN KEY (`djid`) REFERENCES `ckd` (`djid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `ckdsp_ibfk_1` FOREIGN KEY (`spid`) REFERENCES `spxx` (`spid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '销售单商品' ROW_FORMAT = DYNAMIC;
CREATE TABLE `gys`  (
  `gysid` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '名称',
  `lxren` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系人',
  `lxtel` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `address` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `bz` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`gysid`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '供应商' ROW_FORMAT = DYNAMIC;
CREATE TABLE `jhd`  (
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'ID',
  `gysid` int(11) NULL DEFAULT NULL COMMENT '供应商ID',
  `gysname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '供应商名称',
  `riqi` date NOT NULL COMMENT '日期',
  `yfje` double NULL DEFAULT NULL COMMENT '客户退货金额',
  `sfje` double NULL DEFAULT NULL COMMENT '实付金额',
  `jystate` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否付款',
  `userid` int(11) NULL DEFAULT NULL COMMENT '用户ID',
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名称',
  `bz` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`djid`) USING BTREE,
  INDEX `FK_Jhd_Gys`(`gysid`) USING BTREE,
  INDEX `FK_Jhd_Users`(`userid`) USING BTREE,
  CONSTRAINT `FK_Jhd_Gys` FOREIGN KEY (`gysid`) REFERENCES `gys` (`gysid`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `FK_Jhd_Users` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '进货单' ROW_FORMAT = DYNAMIC;
CREATE TABLE `jhdsp`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `spid` int(11) NULL DEFAULT NULL COMMENT '商品id',
  `spname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `spdw` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品单位',
  `spxinghao` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格型号',
  `lbid` int(11) NULL DEFAULT NULL,
  `lbname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `dj` double NULL DEFAULT NULL COMMENT '单价',
  `sl` int(11) NULL DEFAULT NULL COMMENT '数量',
  `zj` double NULL DEFAULT NULL COMMENT '总价',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `Fk_JhdSp_Jhd`(`djid`) USING BTREE,
  INDEX `spid`(`spid`) USING BTREE,
  CONSTRAINT `Fk_JhdSp_Jhd` FOREIGN KEY (`djid`) REFERENCES `jhd` (`djid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `jhdsp_ibfk_1` FOREIGN KEY (`spid`) REFERENCES `spxx` (`spid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '进货单商品' ROW_FORMAT = DYNAMIC;
CREATE TABLE `kh`  (
  `khid` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `khname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '名称',
  `lxren` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系人',
  `lxtel` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `address` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '地址',
  `bz` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`khid`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '客户' ROW_FORMAT = DYNAMIC;
CREATE TABLE `menu`  (
  `menuid` int(11) NOT NULL COMMENT '菜单ID',
  `menuname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '菜单名称',
  `pid` int(11) NULL DEFAULT NULL COMMENT '父级ID',
  `menuurl` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'url地址',
  `menutype` int(11) NOT NULL COMMENT '类型',
  `ordernum` int(11) NULL DEFAULT NULL COMMENT '排序',
  `icon` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图标',
  PRIMARY KEY (`menuid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '菜单目录' ROW_FORMAT = DYNAMIC;
CREATE TABLE `role`  (
  `roleid` int(11) NOT NULL AUTO_INCREMENT,
  `rolename` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `bz` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`roleid`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '角色表' ROW_FORMAT = DYNAMIC;
CREATE TABLE `rolemenu`  (
  `roleid` int(11) NOT NULL COMMENT '角色ID',
  `menuid` int(11) NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`roleid`, `menuid`) USING BTREE,
  INDEX `menuid`(`menuid`) USING BTREE,
  CONSTRAINT `rolemenu_ibfk_3` FOREIGN KEY (`menuid`) REFERENCES `menu` (`menuid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `rolemenu_ibfk_4` FOREIGN KEY (`roleid`) REFERENCES `role` (`roleid`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '角色菜单' ROW_FORMAT = DYNAMIC;
CREATE TABLE `spdw`  (
  `dwid` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `dwname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`dwid`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '货物单位' ROW_FORMAT = DYNAMIC;
CREATE TABLE `splb`  (
  `lbid` int(11) NOT NULL AUTO_INCREMENT,
  `lbname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类别名称',
  `pid` int(11) NULL DEFAULT NULL COMMENT '父类别id',
  PRIMARY KEY (`lbid`) USING BTREE
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品类别' ROW_FORMAT = DYNAMIC;
CREATE TABLE `spxx`  (
  `spid` int(11) NOT NULL AUTO_INCREMENT COMMENT '商品id',
  `spname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '货物名称',
  `xinghao` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '型号',
  `lbid` int(11) NOT NULL COMMENT '类别id',
  `lbname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '类别名称',
  `dw` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '单位',
  `jhprice` double NULL DEFAULT 0 COMMENT '采购价',
  `chprice` double NULL DEFAULT 0 COMMENT '销售价',
  `scjj` double NULL DEFAULT 0 COMMENT '上次进价',
  `kcsl` int(11) NULL DEFAULT 0 COMMENT '库存数量',
  `kczj` double NULL DEFAULT 0 COMMENT '库存总值',
  `minnum` int(11) NULL DEFAULT 0 COMMENT '库存下限',
  `csname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '生产厂商',
  `state` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '状态',
  `bz` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`spid`) USING BTREE,
  INDEX `FK_Spxx_Splb`(`lbid`) USING BTREE,
  CONSTRAINT `FK_Spxx_Splb` FOREIGN KEY (`lbid`) REFERENCES `splb` (`lbid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品' ROW_FORMAT = DYNAMIC;
CREATE TABLE `thd`  (
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `gysid` int(11) NULL DEFAULT NULL,
  `gysname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `riqi` date NOT NULL,
  `yfje` double NULL DEFAULT NULL COMMENT '应付金额',
  `sfje` double NULL DEFAULT NULL COMMENT '实付金额',
  `jystate` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userid` int(11) NULL DEFAULT NULL,
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bz` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`djid`) USING BTREE,
  INDEX `FK_Thd_Gys`(`gysid`) USING BTREE,
  INDEX `FK_Thd_Users`(`userid`) USING BTREE,
  CONSTRAINT `FK_Thd_Gys` FOREIGN KEY (`gysid`) REFERENCES `gys` (`gysid`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `FK_Thd_Users` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品退库' ROW_FORMAT = DYNAMIC;
CREATE TABLE `thdsp`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `spid` int(11) NULL DEFAULT NULL COMMENT '商品id',
  `spname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `spdw` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品单位',
  `spxinghao` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格型号',
  `lbid` int(11) NULL DEFAULT NULL,
  `lbname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `dj` double NULL DEFAULT NULL COMMENT '单价',
  `sl` int(11) NULL DEFAULT NULL COMMENT '数量',
  `zj` double NULL DEFAULT NULL COMMENT '总价',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_Thdsp_Thd`(`djid`) USING BTREE,
  INDEX `spid`(`spid`) USING BTREE,
  CONSTRAINT `FK_Thdsp_Thd` FOREIGN KEY (`djid`) REFERENCES `thd` (`djid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `thdsp_ibfk_1` FOREIGN KEY (`spid`) REFERENCES `spxx` (`spid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '退货单商品' ROW_FORMAT = DYNAMIC;
CREATE TABLE `tkd`  (
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `khid` int(11) NULL DEFAULT NULL COMMENT '供应商id',
  `khname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `riqi` date NOT NULL,
  `yfje` double NULL DEFAULT NULL,
  `sfje` double NULL DEFAULT NULL,
  `cbje` double NULL DEFAULT NULL,
  `jystate` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `userid` int(11) NULL DEFAULT NULL,
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bz` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`djid`) USING BTREE,
  INDEX `FK_Tkd_Kh`(`khid`) USING BTREE,
  INDEX `FK_Tkd_Users`(`userid`) USING BTREE,
  CONSTRAINT `FK_Tkd_Kh` FOREIGN KEY (`khid`) REFERENCES `kh` (`khid`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `FK_Tkd_Users` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '客户退货' ROW_FORMAT = DYNAMIC;
CREATE TABLE `tkdsp`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `djid` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `spid` int(11) NULL DEFAULT NULL COMMENT '商品id',
  `spname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `spdw` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品单位',
  `spxinghao` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格型号',
  `lbid` int(11) NULL DEFAULT NULL,
  `lbname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `dj` double NULL DEFAULT NULL COMMENT '单价',
  `sl` int(11) NULL DEFAULT NULL COMMENT '数量',
  `zj` double NULL DEFAULT NULL COMMENT '总价',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `djid`(`djid`) USING BTREE,
  INDEX `spid`(`spid`) USING BTREE,
  CONSTRAINT `tkdsp_ibfk_4` FOREIGN KEY (`djid`) REFERENCES `tkd` (`djid`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `tkdsp_ibfk_5` FOREIGN KEY (`spid`) REFERENCES `spxx` (`spid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '客户退货商品' ROW_FORMAT = DYNAMIC;
CREATE TABLE `users`  (
  `userid` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `logincode` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '账号',
  `password` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `roleid` int(11) NULL DEFAULT NULL COMMENT '角色id',
  `state` int(11) NOT NULL COMMENT '状态',
  `bz` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`userid`) USING BTREE,
  INDEX `roleid`(`roleid`) USING BTREE,
  CONSTRAINT `users_ibfk_2` FOREIGN KEY (`roleid`) REFERENCES `role` (`roleid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB  CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;
SET FOREIGN_KEY_CHECKS=1;
CREATE SQL SECURITY INVOKER VIEW `vusermenu` AS select distinct `a`.`userid` AS `userid`,`a`.`logincode` AS `logincode`,`a`.`username` AS `username`,`d`.`menuid` AS `menuid`,`d`.`menuname` AS `menuname`,`d`.`pid` AS `pid`,`d`.`menuurl` AS `menuurl`,`d`.`menutype` AS `menutype`,`d`.`ordernum` AS `ordernum`,`d`.`icon` AS `icon` from ((`users` `a` join `rolemenu` `c`) join `menu` `d`) where ((`a`.`roleid` = `c`.`roleid`) and (`c`.`menuid` = `d`.`menuid`)) order by `d`.`ordernum`;
