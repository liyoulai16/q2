package com.ecmall.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.ecmall.dto.LoginDTO;
import com.ecmall.dto.RegisterDTO;
import com.ecmall.entity.SysUser;
import com.ecmall.vo.LoginVO;
import com.ecmall.vo.UserInfoVO;

public interface SysUserService extends IService<SysUser> {
    
    LoginVO login(LoginDTO loginDTO);
    
    void register(RegisterDTO registerDTO);
    
    UserInfoVO getUserInfo(Long userId);
    
    SysUser getByUsername(String username);
    
    void logout();
}
