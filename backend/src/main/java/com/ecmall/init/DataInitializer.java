package com.ecmall.init;

import com.ecmall.entity.SysUser;
import com.ecmall.mapper.SysUserMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.CommandLineRunner;
import org.springframework.core.annotation.Order;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@Order(1)
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {
    
    private final SysUserMapper sysUserMapper;
    private final PasswordEncoder passwordEncoder;
    private final JdbcTemplate jdbcTemplate;
    
    @Override
    public void run(String... args) throws Exception {
        log.info("开始数据初始化检查...");
        
        try {
            Boolean tableExists = checkTableExists("sys_user");
            if (!tableExists) {
                log.warn("sys_user 表不存在，跳过数据初始化（表结构将由 schema.sql 创建）");
                return;
            }
            
            SysUser admin = null;
            try {
                admin = sysUserMapper.selectById(1L);
            } catch (Exception e) {
                log.warn("查询管理员用户失败: {}", e.getMessage());
                return;
            }
            
            if (admin == null) {
                log.info("初始化管理员用户...");
                SysUser user = new SysUser();
                user.setId(1L);
                user.setUsername("admin");
                user.setPassword(passwordEncoder.encode("123456"));
                user.setNickname("超级管理员");
                user.setAvatar("https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=professional%20business%20man%20avatar%20portrait&image_size=square");
                user.setEmail("admin@ecmall.com");
                user.setPhone("13800138000");
                user.setStatus(1);
                user.setDeleted(0);
                user.setVersion(1);
                sysUserMapper.insert(user);
                log.info("管理员用户创建成功，用户名: admin, 密码: 123456");
                
                initUserRole();
            } else {
                log.info("管理员用户已存在，跳过初始化");
            }
            
        } catch (Exception e) {
            log.error("数据初始化失败: {}", e.getMessage(), e);
        }
    }
    
    private Boolean checkTableExists(String tableName) {
        try {
            String sql = "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ?";
            Integer count = jdbcTemplate.queryForObject(sql, Integer.class, tableName);
            return count != null && count > 0;
        } catch (Exception e) {
            log.warn("检查表 {} 是否存在时出错: {}", tableName, e.getMessage());
            return false;
        }
    }
    
    private void initUserRole() {
        try {
            String checkSql = "SELECT COUNT(*) FROM sys_user_role WHERE user_id = 1 AND role_id = 1";
            Integer count = jdbcTemplate.queryForObject(checkSql, Integer.class);
            
            if (count == null || count == 0) {
                String insertSql = "INSERT INTO sys_user_role (user_id, role_id) VALUES (1, 1)";
                jdbcTemplate.update(insertSql);
                log.info("用户角色关联创建成功");
            }
        } catch (Exception e) {
            log.warn("初始化用户角色关联失败: {}", e.getMessage());
        }
    }
}
