package com.ecmall.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.ecmall.dto.LoginDTO;
import com.ecmall.entity.SysUser;
import com.ecmall.exception.BusinessException;
import com.ecmall.mapper.SysUserMapper;
import com.ecmall.service.SysUserService;
import com.ecmall.utils.JwtUtils;
import com.ecmall.vo.LoginVO;
import com.ecmall.vo.UserInfoVO;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class SysUserServiceImpl extends ServiceImpl<SysUserMapper, SysUser> implements SysUserService {
    
    private final JwtUtils jwtUtils;
    private final SysUserMapper sysUserMapper;
    private final PasswordEncoder passwordEncoder;
    
    @Override
    public LoginVO login(LoginDTO loginDTO) {
        SysUser user = getByUsername(loginDTO.getUsername());
        
        if (user == null) {
            throw new BusinessException(400, "用户名或密码错误");
        }
        
        if (user.getStatus() == 0) {
            throw new BusinessException(400, "账户已被禁用，请联系管理员");
        }
        
        if (!passwordEncoder.matches(loginDTO.getPassword(), user.getPassword())) {
            throw new BusinessException(400, "用户名或密码错误");
        }
        
        String token = jwtUtils.generateToken(user.getId(), user.getUsername());
        
        List<String> roles = sysUserMapper.selectRoleCodesByUserId(user.getId());
        List<String> permissions = sysUserMapper.selectPermissionsByUserId(user.getId());
        
        LoginVO loginVO = new LoginVO();
        loginVO.setToken(token);
        loginVO.setUserId(user.getId());
        loginVO.setUsername(user.getUsername());
        loginVO.setNickname(user.getNickname());
        loginVO.setAvatar(user.getAvatar());
        loginVO.setRoles(roles);
        loginVO.setPermissions(permissions);
        
        return loginVO;
    }
    
    @Override
    public UserInfoVO getUserInfo(Long userId) {
        SysUser user = getById(userId);
        
        if (user == null) {
            throw new BusinessException(401, "用户不存在");
        }
        
        List<String> roles = sysUserMapper.selectRoleCodesByUserId(userId);
        List<String> permissions = sysUserMapper.selectPermissionsByUserId(userId);
        
        UserInfoVO userInfoVO = new UserInfoVO();
        userInfoVO.setUserId(user.getId());
        userInfoVO.setUsername(user.getUsername());
        userInfoVO.setNickname(user.getNickname());
        userInfoVO.setAvatar(user.getAvatar());
        userInfoVO.setEmail(user.getEmail());
        userInfoVO.setPhone(user.getPhone());
        userInfoVO.setRoles(roles);
        userInfoVO.setPermissions(permissions);
        
        return userInfoVO;
    }
    
    @Override
    public SysUser getByUsername(String username) {
        return getOne(new LambdaQueryWrapper<SysUser>().eq(SysUser::getUsername, username));
    }
    
    @Override
    public void logout() {
        
    }
}
