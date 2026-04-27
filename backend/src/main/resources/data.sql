-- =============================================
-- 初始化基础数据
-- 注意：管理员用户由 DataInitializer 在运行时创建（密码会被正确加密）
-- =============================================

-- 初始化角色
INSERT IGNORE INTO sys_role (id, role_name, role_code, description, status)
VALUES (1, '超级管理员', 'SUPER_ADMIN', '拥有所有权限', 1),
       (2, '运营管理员', 'OPERATOR_ADMIN', '运营管理权限', 1),
       (3, '普通管理员', 'GENERAL_ADMIN', '普通管理权限', 1);

-- 初始化菜单
INSERT IGNORE INTO sys_menu (id, parent_id, menu_name, menu_type, path, component, icon, sort, visible, status, perms)
VALUES (1, 0, '首页', 2, '/dashboard', 'dashboard/index', 'HomeFilled', 1, 1, 1, 'dashboard:view'),
       (2, 0, '系统管理', 1, '/system', NULL, 'Setting', 2, 1, 1, NULL),
       (3, 2, '用户管理', 2, '/system/user', 'system/user/index', 'User', 1, 1, 1, 'system:user:list'),
       (4, 2, '角色管理', 2, '/system/role', 'system/role/index', 'UserFilled', 2, 1, 1, 'system:role:list'),
       (5, 2, '菜单管理', 2, '/system/menu', 'system/menu/index', 'Menu', 3, 1, 1, 'system:menu:list'),
       (6, 0, '商户管理', 1, '/merchant', NULL, 'OfficeBuilding', 3, 1, 1, NULL),
       (7, 6, '商户列表', 2, '/merchant/list', 'merchant/list/index', 'List', 1, 1, 1, 'merchant:list'),
       (8, 6, '入驻审核', 2, '/merchant/audit', 'merchant/audit/index', 'DocumentChecked', 2, 1, 1, 'merchant:audit'),
       (9, 0, '商品管理', 1, '/product', NULL, 'Goods', 4, 1, 1, NULL),
       (10, 9, '商品列表', 2, '/product/list', 'product/list/index', 'List', 1, 1, 1, 'product:list'),
       (11, 9, '商品分类', 2, '/product/category', 'product/category/index', 'FolderOpened', 2, 1, 1, 'product:category'),
       (12, 0, '订单管理', 1, '/order', NULL, 'ShoppingCart', 5, 1, 1, NULL),
       (13, 12, '订单列表', 2, '/order/list', 'order/list/index', 'Document', 1, 1, 1, 'order:list'),
       (14, 12, '售后管理', 2, '/order/refund', 'order/refund/index', 'Refund', 2, 1, 1, 'order:refund'),
       (15, 0, '营销管理', 1, '/marketing', NULL, 'Promotion', 6, 1, 1, NULL),
       (16, 15, '优惠券', 2, '/marketing/coupon', 'marketing/coupon/index', 'Ticket', 1, 1, 1, 'marketing:coupon'),
       (17, 15, '秒杀活动', 2, '/marketing/seckill', 'marketing/seckill/index', 'Timer', 2, 1, 1, 'marketing:seckill');

-- 初始化角色菜单关联 (超级管理员关联所有菜单)
INSERT IGNORE INTO sys_role_menu (role_id, menu_id)
SELECT 1, id FROM sys_menu;

-- 初始化商品分类
INSERT IGNORE INTO product_category (id, parent_id, category_name, sort, status)
VALUES (1, 0, '手机数码', 1, 1),
       (2, 0, '服装服饰', 2, 1),
       (3, 0, '家居用品', 3, 1),
       (4, 0, '食品生鲜', 4, 1),
       (5, 0, '美妆个护', 5, 1),
       (6, 0, '图书文具', 6, 1);

-- 初始化商户
INSERT IGNORE INTO merchant (id, merchant_name, merchant_no, contact_person, contact_phone, audit_status, status, sort)
VALUES (1, '京东自营旗舰店', 'M20260001', '张经理', '13800138001', 1, 1, 1),
       (2, '天猫官方旗舰店', 'M20260002', '李经理', '13800138002', 1, 1, 2),
       (3, '苏宁易购官方店', 'M20260003', '王经理', '13800138003', 1, 1, 3);
