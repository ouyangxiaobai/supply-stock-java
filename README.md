# 超市供货系统 · 按分类查库存

[99源码网 · 超市供货系统项目介绍](https://ym.maptoface.com/archives/56302)

选择饮品，再搜“柠檬”，应当只出现苏打水和红茶。老版查询却可能把洗洁精和夹心饼也带进来。这里保留 Struts 2、Spring 和 Hibernate 的业务源码，并把修正后的库存查询提取出来，放到一个可以独立启动的只读页面里。

六张图来自新增的 Java 查询页，使用模拟商品、两张出库单和四条明细。页面与整理后的旧工程共用 StockQuery 和 DqkcDTO。未运行旧版管理后台。

## 代码怎么读

| 要看什么 | 从哪里开始 |
| --- | --- |
| 商品资料、供应商和客户 | legacy 下的 SpxxAction、GysAction、KhAction |
| 进货、出库和损益 | JhAction、XsAction、BsyAction |
| 当前库存 | kcsearch.js → SearchAction.findKcByParams → SearchBizImpl → DqkcDAOImpl → StockQuery |
| 当前库存的只读入口 | demo/StockDemo.java 和 demo/index.html |
| 21 张表与菜单视图 | schema.sql，只建结构，不导入原始记录 |
| 六款商品的固定样本 | demo.sql，不含真实账号和订单 |

## 分类和关键字应当怎样组合

把分类条件记为 A，商品编号命中记为 B，品名命中记为 C。旧逻辑相当于 (A AND B) OR C。洗洁精的品名命中 C，即使不属于饮品也会被选中。整理版使用 A AND (B OR C)。在 StockQuery.find 中，分类为 0 表示不限定分类，空关键字保留分类内全部商品。

    WHERE (? = 0 OR s.lbid = ?)
      AND (LOCATE(?, CAST(s.spid AS CHAR)) > 0 OR LOCATE(?, s.spname) > 0)
    ORDER BY s.spid

四个参数由 PreparedStatement 绑定。前两个是分类编号，后两个是去掉首尾空白的关键字。编号按文本包含关系匹配，输入 10 也能找到 101。旧接口中的 kfid 没有参与这里的查询，不能根据这份结果推断分仓库存。

## 为什么一条商品只显示一行

出库明细 ckdsp 先按商品编号汇总，再和商品表 spxx 做左连接。这样 101 的两次出库只产生一个合计，102 没有出库记录也不会从列表消失。

    SELECT spid, SUM(sl) AS xssl FROM ckdsp GROUP BY spid

展示时用 COALESCE 把缺失的合计置为 0。当前库存直接读取 spxx.kcsl。这个例子没有按时间或单据状态过滤，也没有抵扣退货，累计出库不等于当期净销售。

## 启动只读演示

在仓库根目录操作。实测环境为 JDK 8、MySQL 5.7、Connector/J 8.0.28。只需数据库驱动，无需安装旧版 SSH 框架。执行 java -version 和 javac -version 确认使用同一套 JDK。

1. 使用 MySQL 客户端登录本机的隔离实例，创建全新空库。以下 SOURCE 命令需要在仓库根目录启动客户端。不要在已有业务库执行。

    CREATE DATABASE supply_demo CHARACTER SET utf8mb4;
    USE supply_demo;
    SOURCE schema.sql
    SOURCE demo.sql

2. 用数据库管理工具为 supply_demo 建立仅有 SELECT 权限的本地用户。导入后的 spxx 应为 6 行，ckdsp 应为 4 行。演示页面没有登录框，无需管理员账号。

3. 在 PowerShell 里运行以下命令。先通过 Maven 获取驱动，或把下方 $driver 改成已安装的同版驱动文件路径。数据库端口不同就修改 STOCK_URL。

    mvn dependency:get "-Dartifact=mysql:mysql-connector-java:8.0.28"
    $driver = "$HOME/.m2/repository/mysql/mysql-connector-java/8.0.28/mysql-connector-java-8.0.28.jar"
    $env:STOCK_URL = 'jdbc:mysql://127.0.0.1:3306/supply_demo?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=UTF-8'
    $db = Get-Credential -Message '输入本机只读数据库账号'
    $env:STOCK_USER = $db.UserName
    $env:STOCK_PASSWORD = $db.GetNetworkCredential().Password
    New-Item -ItemType Directory -Force out
    javac -encoding UTF-8 -d out -sourcepath legacy/src demo/StockDemo.java
    java -cp "out;$driver" StockDemo

4. 访问 http://127.0.0.1:8044/ 。依次操作下方六组筛选条件。结束时按 Ctrl+C 并关闭该终端。只读程序绑定回环地址，端口冲突时可在 StockDemo 后加空格和新端口号。

## 常见问题

- 找不到 demo/index.html 时，检查当前目录是否同时包含 demo 和 legacy 两个子目录。
- 页面提示数据库连接失败时，确认驱动 JAR 存在、账号可以读两张业务表、环境变量与端口正确。Linux 和 macOS 的 classpath 分隔符是冒号。
- 搜索后列表为空，先按重置，再核对分类。用饮品分类配空关键字应返回 101、102、103。
## 图 1　盘点先看哪一列？

![库存查询样本 1](docs/1.jpg)

六款货品分别用罐、瓶、包和盒计数。把数量直接相加，得到的数字没有统一单位。先按编号核对每一款。

6 款商品　 /　 3 个分类　 /　 4 种单位

## 图 2　搜柠檬，出来四款

![库存查询样本 2](docs/2.jpg)

苏打水、红茶、洗洁精和夹心饼都含有“柠檬”。不选分类时，四款商品都应该显示。

饮品 2 款　+　清洁 1 款　+　零食 1 款

## 图 3　饮品里怎么有洗洁精？

![库存查询样本 3](docs/3.jpg)

旧查询只给编号匹配加了分类限制。把编号和品名放在同一组，整组再受分类限制，饮品就只剩两款。

101 柠檬苏打水　 /　 102 柠檬红茶

## 图 4　同一个词，换个货架

![库存查询样本 4](docs/4.jpg)

保留“柠檬”，把分类改成清洁。现在应该只看到 201。看编号比只看结果条数更能发现问题。

201 柠檬洗洁精　 /　 库存 6 瓶

## 图 5　18 罐还要再减 7 吗？

![库存查询样本 5](docs/5.jpg)

两张出库单分别记了 3 罐和 4 罐。累计出库是 7 罐，档案中的 18 罐已是当前库存，不能重复扣减。

当前库存 18 罐　 /　 累计出库 7 罐

## 图 6　查不到，也是一种结果

![库存查询样本 6](docs/6.jpg)

把分类切到零食，继续搜饮品编号 101。这时列表应为空。切回饮品再查，才会出现对应的苏打水。

空结果　 /　 检查分类和关键字的组合


## 旧工程与许可

legacy 下的 89 个 Java 文件已用原工程配套依赖和 JDK 8 编译。旧工程只作源码阅读，未验证登录、进销存写入、报表或旧 JSP 页面。仓库没有打包原环境的 JAR、Ext JS 发行包、图标、数据库备份工具和业务账号。依赖清单见 legacy/DEPENDENCIES.md。不要将旧版组件部署到公网或连接真实数据。

自有代码采用 MIT 许可，见 LICENSE。原作者署名和第三方声明保留，各依赖及其资源适用各自许可。仓库中的源码和示例可直接获取，站点其他服务另列。
