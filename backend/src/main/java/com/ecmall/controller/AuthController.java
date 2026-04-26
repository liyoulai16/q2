package com.ecmall.controller;

import com.ecmall.common.Result;
import com.ecmall.dto.LoginDTO;
import com.ecmall.service.SysUserService;
import com.ecmall.vo.LoginVO;
import com.ecmall.vo.UserInfoVO;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {
    
    private final SysUserService sysUserService;
    
    @PostMapping("/login")
    public Result<LoginVO> login(@Valid @RequestBody LoginDTO loginDTO) {
        LoginVO loginVO = sysUserService.login(loginDTO);
        return Result.success("登录成功", loginVO);
    }
    
    @GetMapping("/user-info")
    public Result<UserInfoVO> getUserInfo(@RequestAttribute("userId") Long userId) {
        UserInfoVO userInfo = sysUserService.getUserInfo(userId);
        return Result.success(userInfo);
    }
    
    @PostMapping("/logout")
    public Result<Void> logout() {
        sysUserService.logout();
        return Result.success();
    }
}
