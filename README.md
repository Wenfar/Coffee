# Coffee Ordering System

一个基于 Java Web 的咖啡店在线点餐系统，支持用户点餐与管理员管理功能，部署于 AWS 云服务器，实现完整的前后端交互与数据管理。系统分为用户端和管理员端，支持商品浏览、购物车管理、订单处理以及后台数据管理等功能。

---


##  技术栈

### 后端

* Java (JDK 17)
* Servlet / JSP
* JDBC

### 数据库

* MySQL（部署于 AWS RDS）

### 云服务

* AWS EC2（应用服务器）
* AWS RDS（数据库）

### 前端

* HTML / CSS / JavaScript
* JSP 动态页面

### 工具

* Maven
* Git / GitHub

---

## 系统功能

### 用户端

* 商品浏览（咖啡菜单展示）
* 添加/删除购物车商品
* 修改商品数量
* 提交订单
* 查看历史订单

### 管理员端

* 商品管理（增删改查）
* 订单管理
* 库存管理
* 数据维护

---

## ☁️ 部署说明

项目部署在 AWS 云环境：

* EC2：运行 Tomcat，部署 Web 应用
* RDS：MySQL 数据库
* 同一 VPC 内通信，提高安全性与性能
---
## 📂 项目结构

```bash
Coffee/
├── src/                # Java 源代码
├── web/                # JSP 页面
├── sql/                # 数据库脚本
├── pom.xml             # Maven 配置
└── README.md
```
