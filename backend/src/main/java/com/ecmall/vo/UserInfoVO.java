package com.ecmall.vo;

import lombok.Data;
import java.io.Serializable;
import java.util.List;

@Data
public class UserInfoVO implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    private Long userId;
    
    private String username;
    
    private String nickname;
    
    private String avatar;
    
    private String email;
    
    private String phone;
    
    private List<String> roles;
    
    private List<String> permissions;
}
