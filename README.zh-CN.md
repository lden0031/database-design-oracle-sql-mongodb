[English](README.md) | **中文**

# Oracle SQL 与 MongoDB 数据库设计

从需求一路做到查询的关系型数据库作品：ER 建模、范式化、带约束的 Oracle schema 设计、SQL 数据操作与报表查询，以及把关系型数据转换成 MongoDB 文档。

这是 Monash University **FIT2094 Databases**（2026 年第一学期）的课程作业。

**技术：** Oracle Database（SQL、SQL*Plus）、Oracle SQL Developer Data Modeler、MongoDB（mongosh）、draw.io

## 重点内容

### 1. 地方政府垃圾收运数据库（[`Assignments/Ass1`](Assignments/Ass1)）
为地方政府的垃圾收运服务做的完整设计，涵盖管辖机构、街道、物业、业主、带 RFID 的垃圾桶、垃圾车、服务合约和每次收运的称重记录。

- **概念模型：** ER 图和书面假设（[`ca_conceptual.pdf`](Assignments/Ass1/ca_conceptual.pdf)、[`ca_assumptions.pdf`](Assignments/Ass1/ca_assumptions.pdf)）。
- **范式化：** 把原始表单从 UNF 依次规范到 1NF、2NF、3NF（[`ca_normalisation.pdf`](Assignments/Ass1/ca_normalisation.pdf)）。
- **逻辑模型：** 用 SQL Developer Data Modeler 建立（[`ca_logical.pdf`](Assignments/Ass1/ca_logical.pdf)、[`ca_model/`](Assignments/Ass1/ca_model)）。
- **Schema：** 共 14 张表（[`ca_schema.sql`](Assignments/Ass1/ca_schema.sql)），包括：
  - 复合主键，例如一条街道由「街道 ID + 机构」确定；
  - 复合外键，保证垃圾桶的类型属于它所在合约允许的类型；
  - 用 `CHECK` 约束限制取值（路面类型、机构类型、换桶原因）；
  - 用 `UNIQUE` 约束保证自然键唯一（门牌号 + 街道 + 机构）。

### 2. BigRig Mover 货运公司（[`Assignments/Ass2/ass2-student`](Assignments/Ass2/ass2-student)）
一家货运公司的数据库，管理员工、客户报价、工作单、卡车和拖车。

| 文件 | 展示内容 |
|---|---|
| [`T1-brm-schema.sql`](Assignments/Ass2/ass2-student/T1-brm-schema.sql) | 员工、报价、工作单的 DDL：经理的自引用外键、指向卡车–拖车组合的复合外键、`UNIQUE` 和 `CHECK` 约束 |
| [`T2-brm-insert.sql`](Assignments/Ass2/ass2-student/T2-brm-insert.sql) | 情境测试数据（客户、报价、工作单） |
| [`T3-brm-dm.sql`](Assignments/Ass2/ass2-student/T3-brm-dm.sql) | Sequence；插入时用业务数据查出外键，不写死 ID；日期时间运算、更新、删除、事务控制（`COMMIT`） |
| [`T4-brm-mods.sql`](Assignments/Ass2/ass2-student/T4-brm-mods.sql) | Schema 演进：带默认值和检查约束的 `ALTER TABLE`、回填已有数据，以及新增的卡车保养子模型（保养、任务清单、关联任务表） |
| [`T5-brm-select.sql`](Assignments/Ass2/ass2-student/T5-brm-select.sql) | 报表查询：`GROUP BY`/`HAVING` 搭配标量子查询、用 `LEFT OUTER JOIN` 的自连接、相关子查询、嵌套聚合（`AVG(COUNT(...))`）、`CASE` 分类、格式化输出 |
| [`T6-brm-json.sql`](Assignments/Ass2/ass2-student/T6-brm-json.sql) | Oracle → JSON：用 `JSON_OBJECT`、`JSON_ARRAYAGG` 和 `FORMAT JSON` 为每个客户生成一份嵌套文档，已付和未付金额用条件聚合计算 |
| [`T6-brm-mongo.mongodb.js`](Assignments/Ass2/ass2-student/T6-brm-mongo.mongodb.js) | MongoDB：载入生成的文档，用正则和嵌套字段条件查询，对内嵌数组做 `$inc` / `$set` / `$push` 更新 |

### 3. 每周 applied 练习（[`Applied/`](Applied)）
每周练习，涵盖 ER 建模、关系代数、范式化、DDL/DML、从基础到进阶的 SQL，以及 MongoDB。

## 如何运行

Oracle（SQL Developer 或 SQL*Plus）。先执行 teaching team 提供的 BigRig Mover 基础 schema 与数据（版权属于 Monash，所以不在本 repo），再按以下顺序执行：
```sql
@Assignments/Ass2/ass2-student/T1-brm-schema.sql
@Assignments/Ass2/ass2-student/T2-brm-insert.sql
@Assignments/Ass2/ass2-student/T3-brm-dm.sql
@Assignments/Ass2/ass2-student/T4-brm-mods.sql
@Assignments/Ass2/ass2-student/T5-brm-select.sql
```

MongoDB（用 `mongosh`，或用 VS Code 的 MongoDB 插件打开 `.mongodb.js` 文件）：
```
mongosh "<你的连接字符串>" --file Assignments/Ass2/ass2-student/T6-brm-mongo.mongodb.js
```
脚本使用名为 `lden0031` 的数据库和 `customer` collection，想换数据库就改 `use(...)` 那一行。

## 文件结构

```
Assignments/   两个主要的设计与 SQL 作业
Applied/       每周 applied 课的练习（App01–App12）
Workshop/      workshop 占位文件夹
SYSTEMTYPES/   模型用到的 SQL Developer Data Modeler 设置
```

仅作作品展示用途。Monash FIT2094 teaching team 提供的起始文件和题目情境，版权归原作者所有。
