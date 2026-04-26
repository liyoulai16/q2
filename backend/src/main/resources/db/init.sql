-- =============================================
-- 电商多商户运营管理平台数据库初始化脚本
-- 数据库: ecmall
-- 创建时间: 2026-04-26
-- =============================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS ecmall DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE ecmall;

-- =============================================
-- 系统管理模块
-- =============================================

-- 用户表
CREATE TABLE IF NOT EXISTS sys_user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码',
    nickname VARCHAR(50) COMMENT '昵称',
    avatar VARCHAR(500) COMMENT '头像',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    status TINYINT DEFAULT 1 COMMENT '状态：0禁用 1正常',
    create_by BIGINT COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by BIGINT COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志：0未删除 1已删除',
    version INT DEFAULT 1 COMMENT '乐观锁版本号',
    INDEX idx_username (username),
    INDEX idx_phone (phone)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统用户表';

-- 角色表
CREATE TABLE IF NOT EXISTS sys_role (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    role_name VARCHAR(50) NOT NULL COMMENT '角色名称',
    role_code VARCHAR(50) NOT NULL UNIQUE COMMENT '角色编码',
    description VARCHAR(255) COMMENT '描述',
    status TINYINT DEFAULT 1 COMMENT '状态：0禁用 1正常',
    create_by BIGINT COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by BIGINT COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志',
    version INT DEFAULT 1 COMMENT '乐观锁版本号'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统角色表';

-- 用户角色关联表
CREATE TABLE IF NOT EXISTS sys_user_role (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    role_id BIGINT NOT NULL COMMENT '角色ID',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    UNIQUE KEY uk_user_role (user_id, role_id),
    INDEX idx_user_id (user_id),
    INDEX idx_role_id (role_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户角色关联表';

-- 菜单表
CREATE TABLE IF NOT EXISTS sys_menu (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    parent_id BIGINT DEFAULT 0 COMMENT '父菜单ID',
    menu_name VARCHAR(50) NOT NULL COMMENT '菜单名称',
    menu_type TINYINT NOT NULL COMMENT '菜单类型：1目录 2菜单 3按钮',
    path VARCHAR(255) COMMENT '路由地址',
    component VARCHAR(255) COMMENT '组件路径',
    icon VARCHAR(100) COMMENT '菜单图标',
    sort INT DEFAULT 0 COMMENT '排序',
    visible TINYINT DEFAULT 1 COMMENT '显示状态：0隐藏 1显示',
    status TINYINT DEFAULT 1 COMMENT '状态：0禁用 1正常',
    perms VARCHAR(255) COMMENT '权限标识',
    create_by BIGINT COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by BIGINT COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志',
    version INT DEFAULT 1 COMMENT '乐观锁版本号',
    INDEX idx_parent_id (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统菜单表';

-- 角色菜单关联表
CREATE TABLE IF NOT EXISTS sys_role_menu (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    role_id BIGINT NOT NULL COMMENT '角色ID',
    menu_id BIGINT NOT NULL COMMENT '菜单ID',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    UNIQUE KEY uk_role_menu (role_id, menu_id),
    INDEX idx_role_id (role_id),
    INDEX idx_menu_id (menu_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色菜单关联表';

-- =============================================
-- 商户管理模块
-- =============================================

-- 商户表
CREATE TABLE IF NOT EXISTS merchant (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    merchant_name VARCHAR(100) NOT NULL COMMENT '商户名称',
    merchant_no VARCHAR(50) NOT NULL UNIQUE COMMENT '商户编号',
    logo VARCHAR(500) COMMENT '商户Logo',
    description TEXT COMMENT '商户简介',
    contact_person VARCHAR(50) COMMENT '联系人',
    contact_phone VARCHAR(20) COMMENT '联系电话',
    contact_email VARCHAR(100) COMMENT '联系邮箱',
    business_license VARCHAR(500) COMMENT '营业执照',
    id_card_front VARCHAR(500) COMMENT '法人身份证正面',
    id_card_back VARCHAR(500) COMMENT '法人身份证反面',
    province VARCHAR(50) COMMENT '省份',
    city VARCHAR(50) COMMENT '城市',
    district VARCHAR(50) COMMENT '区县',
    address VARCHAR(255) COMMENT '详细地址',
    audit_status TINYINT DEFAULT 0 COMMENT '审核状态：0待审核 1审核通过 2审核拒绝',
    audit_remark VARCHAR(255) COMMENT '审核备注',
    status TINYINT DEFAULT 0 COMMENT '状态：0关闭 1开启',
    sort INT DEFAULT 0 COMMENT '排序',
    create_by BIGINT COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by BIGINT COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志',
    version INT DEFAULT 1 COMMENT '乐观锁版本号',
    INDEX idx_merchant_no (merchant_no),
    INDEX idx_audit_status (audit_status),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商户表';

-- =============================================
-- 商品管理模块
-- =============================================

-- 商品分类表
CREATE TABLE IF NOT EXISTS product_category (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    parent_id BIGINT DEFAULT 0 COMMENT '父分类ID',
    category_name VARCHAR(100) NOT NULL COMMENT '分类名称',
    icon VARCHAR(500) COMMENT '分类图标',
    sort INT DEFAULT 0 COMMENT '排序',
    status TINYINT DEFAULT 1 COMMENT '状态：0禁用 1启用',
    create_by BIGINT COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by BIGINT COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志',
    version INT DEFAULT 1 COMMENT '乐观锁版本号',
    INDEX idx_parent_id (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品分类表';

-- 商品表
CREATE TABLE IF NOT EXISTS product (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    product_no VARCHAR(50) NOT NULL UNIQUE COMMENT '商品编号',
    product_name VARCHAR(200) NOT NULL COMMENT '商品名称',
    merchant_id BIGINT NOT NULL COMMENT '商户ID',
    category_id BIGINT NOT NULL COMMENT '分类ID',
    main_image VARCHAR(500) COMMENT '主图',
    sub_images TEXT COMMENT '副图，JSON数组',
    description TEXT COMMENT '商品描述',
    original_price DECIMAL(10,2) DEFAULT 0 COMMENT '原价',
    selling_price DECIMAL(10,2) NOT NULL COMMENT '销售价',
    cost_price DECIMAL(10,2) DEFAULT 0 COMMENT '成本价',
    stock INT DEFAULT 0 COMMENT '库存',
    sales INT DEFAULT 0 COMMENT '销量',
    sort INT DEFAULT 0 COMMENT '排序',
    is_hot TINYINT DEFAULT 0 COMMENT '是否热销：0否 1是',
    is_new TINYINT DEFAULT 0 COMMENT '是否新品：0否 1是',
    is_recommend TINYINT DEFAULT 0 COMMENT '是否推荐：0否 1是',
    status TINYINT DEFAULT 1 COMMENT '状态：0下架 1上架',
    audit_status TINYINT DEFAULT 0 COMMENT '审核状态：0待审核 1审核通过 2审核拒绝',
    create_by BIGINT COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by BIGINT COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志',
    version INT DEFAULT 1 COMMENT '乐观锁版本号',
    INDEX idx_merchant_id (merchant_id),
    INDEX idx_category_id (category_id),
    INDEX idx_product_no (product_no),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品表';

-- =============================================
-- 用户管理模块
-- =============================================

-- 会员表
CREATE TABLE IF NOT EXISTS member (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码',
    nickname VARCHAR(50) COMMENT '昵称',
    avatar VARCHAR(500) COMMENT '头像',
    phone VARCHAR(20) UNIQUE COMMENT '手机号',
    email VARCHAR(100) COMMENT '邮箱',
    gender TINYINT DEFAULT 0 COMMENT '性别：0未知 1男 2女',
    birthday DATE COMMENT '生日',
    balance DECIMAL(10,2) DEFAULT 0 COMMENT '余额',
    points INT DEFAULT 0 COMMENT '积分',
    level TINYINT DEFAULT 1 COMMENT '会员等级',
    status TINYINT DEFAULT 1 COMMENT '状态：0禁用 1正常',
    last_login_time DATETIME COMMENT '最后登录时间',
    last_login_ip VARCHAR(50) COMMENT '最后登录IP',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志',
    version INT DEFAULT 1 COMMENT '乐观锁版本号',
    INDEX idx_username (username),
    INDEX idx_phone (phone)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='会员表';

-- =============================================
-- 订单管理模块
-- =============================================

-- 订单表
CREATE TABLE IF NOT EXISTS `order` (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    order_no VARCHAR(50) NOT NULL UNIQUE COMMENT '订单编号',
    member_id BIGINT NOT NULL COMMENT '会员ID',
    merchant_id BIGINT NOT NULL COMMENT '商户ID',
    total_amount DECIMAL(10,2) NOT NULL COMMENT '订单总金额',
    discount_amount DECIMAL(10,2) DEFAULT 0 COMMENT '优惠金额',
    freight_amount DECIMAL(10,2) DEFAULT 0 COMMENT '运费金额',
    pay_amount DECIMAL(10,2) NOT NULL COMMENT '实付金额',
    pay_type TINYINT COMMENT '支付方式：1微信 2支付宝 3银行卡',
    order_status TINYINT DEFAULT 0 COMMENT '订单状态：0待付款 1待发货 2待收货 3已完成 4已取消 5已退款',
    consignee_name VARCHAR(50) NOT NULL COMMENT '收货人姓名',
    consignee_phone VARCHAR(20) NOT NULL COMMENT '收货人电话',
    consignee_address VARCHAR(255) NOT NULL COMMENT '收货地址',
    order_remark VARCHAR(500) COMMENT '订单备注',
    pay_time DATETIME COMMENT '支付时间',
    ship_time DATETIME COMMENT '发货时间',
    receive_time DATETIME COMMENT '收货时间',
    cancel_time DATETIME COMMENT '取消时间',
    cancel_reason VARCHAR(255) COMMENT '取消原因',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '下单时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志',
    version INT DEFAULT 1 COMMENT '乐观锁版本号',
    INDEX idx_order_no (order_no),
    INDEX idx_member_id (member_id),
    INDEX idx_merchant_id (merchant_id),
    INDEX idx_order_status (order_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- 订单明细表
CREATE TABLE IF NOT EXISTS order_item (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    order_id BIGINT NOT NULL COMMENT '订单ID',
    order_no VARCHAR(50) NOT NULL COMMENT '订单编号',
    product_id BIGINT NOT NULL COMMENT '商品ID',
    product_name VARCHAR(200) NOT NULL COMMENT '商品名称',
    product_image VARCHAR(500) COMMENT '商品图片',
    product_price DECIMAL(10,2) NOT NULL COMMENT '商品单价',
    quantity INT NOT NULL COMMENT '购买数量',
    total_amount DECIMAL(10,2) NOT NULL COMMENT '小计金额',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    INDEX idx_order_id (order_id),
    INDEX idx_order_no (order_no),
    INDEX idx_product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单明细表';

-- =============================================
-- 营销管理模块
-- =============================================

-- 优惠券表
CREATE TABLE IF NOT EXISTS coupon (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
    coupon_name VARCHAR(100) NOT NULL COMMENT '优惠券名称',
    coupon_type TINYINT NOT NULL COMMENT '优惠券类型：1满减券 2折扣券 3无门槛券',
    discount_amount DECIMAL(10,2) COMMENT '优惠金额',
    discount_rate DECIMAL(3,2) COMMENT '折扣率',
    min_amount DECIMAL(10,2) DEFAULT 0 COMMENT '最低消费金额',
    total_count INT NOT NULL COMMENT '发放总量',
    used_count INT DEFAULT 0 COMMENT '已使用数量',
    per_limit INT DEFAULT 1 COMMENT '每人限领数量',
    start_time DATETIME NOT NULL COMMENT '开始时间',
    end_time DATETIME NOT NULL COMMENT '结束时间',
    status TINYINT DEFAULT 1 COMMENT '状态：0禁用 1启用',
    create_by BIGINT COMMENT '创建者',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_by BIGINT COMMENT '更新者',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    deleted TINYINT DEFAULT 0 COMMENT '删除标志',
    version INT DEFAULT 1 COMMENT '乐观锁版本号',
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='优惠券表';

-- =============================================
-- 初始化数据
-- =============================================

-- 初始化管理员用户 (密码: 123456，使用BCrypt加密)
INSERT INTO sys_user (username, password, nickname, avatar, email, phone, status)
VALUES ('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5E', '超级管理员', 
        'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=professional%20business%20man%20avatar%20portrait&image_size=square',
        'admin@ecmall.com', '13800138000', 1);

-- 初始化角色
INSERT INTO sys_role (role_name, role_code, description, status)
VALUES ('超级管理员', 'SUPER_ADMIN', '拥有所有权限', 1),
       ('运营管理员', 'OPERATOR_ADMIN', '运营管理权限', 1),
       ('普通管理员', 'GENERAL_ADMIN', '普通管理权限', 1);

-- 初始化用户角色关联
INSERT INTO sys_user_role (user_id, role_id) VALUES (1, 1);

-- 初始化菜单
INSERT INTO sys_menu (parent_id, menu_name, menu_type, path, component, icon, sort, visible, status, perms)
VALUES (0, '首页', 2, '/dashboard', 'dashboard/index', 'HomeFilled', 1, 1, 1, 'dashboard:view'),
       (0, '系统管理', 1, '/system', NULL, 'Setting', 2, 1, 1, NULL),
       (2, '用户管理', 2, '/system/user', 'system/user/index', 'User', 1, 1, 1, 'system:user:list'),
       (2, '角色管理', 2, '/system/role', 'system/role/index', 'UserFilled', 2, 1, 1, 'system:role:list'),
       (2, '菜单管理', 2, '/system/menu', 'system/menu/index', 'Menu', 3, 1, 1, 'system:menu:list'),
       (0, '商户管理', 1, '/merchant', NULL, 'OfficeBuilding', 3, 1, 1, NULL),
       (6, '商户列表', 2, '/merchant/list', 'merchant/list/index', 'List', 1, 1, 1, 'merchant:list'),
       (6, '入驻审核', 2, '/merchant/audit', 'merchant/audit/index', 'DocumentChecked', 2, 1, 1, 'merchant:audit'),
       (0, '商品管理', 1, '/product', NULL, 'Goods', 4, 1, 1, NULL),
       (9, '商品列表', 2, '/product/list', 'product/list/index', 'List', 1, 1, 1, 'product:list'),
       (9, '商品分类', 2, '/product/category', 'product/category/index', 'FolderOpened', 2, 1, 1, 'product:category'),
       (0, '订单管理', 1, '/order', NULL, 'ShoppingCart', 5, 1, 1, NULL),
       (12, '订单列表', 2, '/order/list', 'order/list/index', 'Document', 1, 1, 1, 'order:list'),
       (12, '售后管理', 2, '/order/refund', 'order/refund/index', 'Refund', 2, 1, 1, 'order:refund'),
       (0, '营销管理', 1, '/marketing', NULL, 'Promotion', 6, 1, 1, NULL),
       (15, '优惠券', 2, '/marketing/coupon', 'marketing/coupon/index', 'Ticket', 1, 1, 1, 'marketing:coupon'),
       (15, '秒杀活动', 2, '/marketing/seckill', 'marketing/seckill/index', 'Timer', 2, 1, 1, 'marketing:seckill');

-- 初始化角色菜单关联 (超级管理员关联所有菜单)
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, id FROM sys_menu;

-- 初始化商品分类
INSERT INTO product_category (parent_id, category_name, sort, status)
VALUES (0, '手机数码', 1, 1),
       (0, '服装服饰', 2, 1),
       (0, '家居用品', 3, 1),
       (0, '食品生鲜', 4, 1),
       (0, '美妆个护', 5, 1),
       (0, '图书文具', 6, 1);

-- 初始化商户
INSERT INTO merchant (merchant_name, merchant_no, contact_person, contact_phone, audit_status, status, sort)
VALUES ('京东自营旗舰店', 'M20260001', '张经理', '13800138001', 1, 1, 1),
       ('天猫官方旗舰店', 'M20260002', '李经理', '13800138002', 1, 1, 2),
       ('苏宁易购官方店', 'M20260003', '王经理', '13800138003', 1, 1, 3);
