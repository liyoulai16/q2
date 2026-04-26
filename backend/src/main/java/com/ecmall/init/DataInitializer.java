package com.ecmall.init;

import com.ecmall.entity.SysUser;
import com.ecmall.mapper.SysUserMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {
    
    private final SysUserMapper sysUserMapper;
    private final PasswordEncoder passwordEncoder;
    
    @Override
    public void run(String... args) throws Exception {
        SysUser admin = sysUserMapper.selectById(1L);
        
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
        } else {
            log.info("管理员用户已存在，跳过初始化");
        }
    }
}
