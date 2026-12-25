SET NAMES utf8mb4;
INSERT INTO splb(lbid,lbname,pid) VALUES (1,'饮品',0),(2,'清洁',0),(3,'零食',0);
INSERT INTO spxx(spid,spname,xinghao,lbid,lbname,dw,kcsl) VALUES
(101,'柠檬苏打水','330 mL',1,'饮品','罐',18),
(102,'柠檬红茶','500 mL',1,'饮品','瓶',9),
(103,'乌龙茶','500 mL',1,'饮品','瓶',12),
(201,'柠檬洗洁精','1 L',2,'清洁','瓶',6),
(202,'海绵擦','3 片装',2,'清洁','包',11),
(301,'柠檬夹心饼','80 g',3,'零食','盒',4);
INSERT INTO ckd(djid,riqi) VALUES ('S001','2025-02-10'),('S002','2025-02-11');
INSERT INTO ckdsp(djid,spid,sl) VALUES ('S001',101,3),('S002',101,4),('S001',201,2),('S002',301,1);
