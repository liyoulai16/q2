package com.ecmall.filter;

import com.ecmall.utils.JwtUtils;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;

@Component
@RequiredArgsConstructor
public class JwtAuthenticationFilter extends OncePerRequestFilter {
    
    private final JwtUtils jwtUtils;
    
    private static final String[] EXCLUDE_PATHS = {
            "/auth/login",
            "/auth/register"
    };
    
    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)
            throws ServletException, IOException {
        
        String requestURI = request.getRequestURI();
        
        for (String path : EXCLUDE_PATHS) {
            if (requestURI.endsWith(path)) {
                filterChain.doFilter(request, response);
                return;
            }
        }
        
        String header = request.getHeader(jwtUtils.getHeader());
        
        if (StringUtils.isNotBlank(header) && header.startsWith(jwtUtils.getPrefix())) {
            String token = header.substring(jwtUtils.getPrefix().length());
            
            if (jwtUtils.validateToken(token) && !jwtUtils.isTokenExpired(token)) {
                Long userId = jwtUtils.getUserIdFromToken(token);
                request.setAttribute("userId", userId);
            }
        }
        
        filterChain.doFilter(request, response);
    }
}
