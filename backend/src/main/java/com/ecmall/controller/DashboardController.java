package com.ecmall.controller;

import com.ecmall.common.Result;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.math.BigDecimal;
import java.util.*;

@RestController
@RequestMapping("/dashboard")
public class DashboardController {
    
    @GetMapping("/statistics")
    public Result<Map<String, Object>> getStatistics() {
        Map<String, Object> data = new HashMap<>();
        
        data.put("totalOrders", 128456);
        data.put("todayOrders", 1256);
        data.put("totalSales", new BigDecimal("28456789.50"));
        data.put("todaySales", new BigDecimal("156789.50"));
        data.put("totalUsers", 89456);
        data.put("todayUsers", 256);
        data.put("totalMerchants", 1256);
        data.put("activeMerchants", 896);
        
        return Result.success(data);
    }
    
    @GetMapping("/trend")
    public Result<List<Map<String, Object>>> getTrend() {
        List<Map<String, Object>> list = new ArrayList<>();
        Random random = new Random();
        
        String[] dates = {"04-20", "04-21", "04-22", "04-23", "04-24", "04-25", "04-26"};
        
        for (String date : dates) {
            Map<String, Object> item = new HashMap<>();
            item.put("date", date);
            item.put("orders", 800 + random.nextInt(500));
            item.put("sales", 100000 + random.nextDouble() * 100000);
            item.put("users", 150 + random.nextInt(100));
            list.add(item);
        }
        
        return Result.success(list);
    }
    
    @GetMapping("/category")
    public Result<List<Map<String, Object>>> getCategorySales() {
        List<Map<String, Object>> list = new ArrayList<>();
        
        String[] categories = {"手机数码", "服装服饰", "家居用品", "食品生鲜", "美妆个护", "图书文具"};
        long[] sales = {5860000L, 4520000L, 3280000L, 2850000L, 2150000L, 1560000L};
        
        for (int i = 0; i < categories.length; i++) {
            Map<String, Object> item = new HashMap<>();
            item.put("name", categories[i]);
            item.put("value", sales[i]);
            list.add(item);
        }
        
        return Result.success(list);
    }
    
    @GetMapping("/hotProducts")
    public Result<List<Map<String, Object>>> getHotProducts() {
        List<Map<String, Object>> list = new ArrayList<>();
        
        String[] products = {
            "iPhone 15 Pro Max 256GB",
            "华为Mate 60 Pro 512GB",
            "小米14 Ultra 陶瓷特别版",
            "MacBook Pro 14英寸 M3",
            "iPad Pro 12.9英寸",
            "AirPods Pro 2代",
            "戴森V15无线吸尘器",
            "Switch OLED游戏机"
        };
        
        String[] images = {
            "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=iPhone%2015%20Pro%20Max%20smartphone%20product%20photo&image_size=square",
            "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=Huawei%20Mate%2060%20Pro%20smartphone%20product%20photo&image_size=square",
            "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=Xiaomi%2014%20Ultra%20smartphone%20ceramic%20version%20product%20photo&image_size=square",
            "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=MacBook%20Pro%2014%20inch%20laptop%20product%20photo&image_size=square",
            "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=iPad%20Pro%2012%209%20inch%20tablet%20product%20photo&image_size=square",
            "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=AirPods%20Pro%202%20wireless%20earbuds%20product%20photo&image_size=square",
            "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=Dyson%20V15%20wireless%20vacuum%20cleaner%20product%20photo&image_size=square",
            "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=Nintendo%20Switch%20OLED%20game%20console%20product%20photo&image_size=square"
        };
        
        int[] sales = {12568, 10256, 8562, 6895, 5682, 4856, 3856, 3256};
        BigDecimal[] prices = {
            new BigDecimal("9999.00"),
            new BigDecimal("7999.00"),
            new BigDecimal("6499.00"),
            new BigDecimal("14999.00"),
            new BigDecimal("9999.00"),
            new BigDecimal("1899.00"),
            new BigDecimal("5999.00"),
            new BigDecimal("2599.00")
        };
        
        for (int i = 0; i < products.length; i++) {
            Map<String, Object> item = new HashMap<>();
            item.put("id", i + 1);
            item.put("name", products[i]);
            item.put("image", images[i]);
            item.put("sales", sales[i]);
            item.put("price", prices[i]);
            item.put("revenue", prices[i].multiply(new BigDecimal(sales[i])));
            list.add(item);
        }
        
        return Result.success(list);
    }
    
    @GetMapping("/recentOrders")
    public Result<List<Map<String, Object>>> getRecentOrders() {
        List<Map<String, Object>> list = new ArrayList<>();
        Random random = new Random();
        
        String[] orderNos = {"EC202604260001", "EC202604260002", "EC202604260003", "EC202604260004", "EC202604260005"};
        String[] users = {"张三", "李四", "王五", "赵六", "钱七"};
        String[] products = {"iPhone 15 Pro", "华为Mate 60", "小米14", "MacBook Pro", "AirPods Pro"};
        String[] statuses = {"待支付", "已支付", "已发货", "已收货", "已完成"};
        int[] statusColors = {1, 2, 3, 4, 5};
        
        for (int i = 0; i < orderNos.length; i++) {
            Map<String, Object> item = new HashMap<>();
            item.put("orderNo", orderNos[i]);
            item.put("user", users[i]);
            item.put("product", products[i]);
            item.put("amount", new BigDecimal(5000 + random.nextInt(10000)));
            item.put("status", statuses[i]);
            item.put("statusColor", statusColors[i]);
            item.put("createTime", "2026-04-26 " + String.format("%02d:%02d:%02d", 
                10 + random.nextInt(8), random.nextInt(60), random.nextInt(60)));
            list.add(item);
        }
        
        return Result.success(list);
    }
}
