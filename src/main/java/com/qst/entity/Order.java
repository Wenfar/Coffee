package com.qst.entity;

import java.time.LocalDateTime;
import java.util.List;

public class Order {
    private int order_id;
    private int uid;
    private float order_total_price;
    private LocalDateTime created_time;
    private List<ItemsInfor> orderItems;  // 可以继续使用 ItemsInfor 表示订单项
    private String order_status;

    // 构造方法
    public Order(int uid, float order_total_price, LocalDateTime created_time, String order_status, List<ItemsInfor> orderItems) {
        this.uid = uid;
        this.orderItems = orderItems;
        this.created_time = created_time;
        this.order_total_price = order_total_price;
        this.order_status = order_status;

    }

    public Order() {

    }

    // 计算订单总价的方法
    private float calculateTotalPrice() {
        float order_total_price = 0;
        for (ItemsInfor item : orderItems) {
            order_total_price += item.getItem_price() * item.getQuantity(); // 单价乘以数量
        }
        return order_total_price;
    }

    public int getOrder_id() {
        return order_id;
    }

    public void setOrder_id(Integer order_id) {
        this.order_id = order_id;
    }

    public int getUid() {
        return uid;
    }

    public void setUid(int uid) {
        this.uid = uid;
    }

    public float getOrder_total_price() {
        return order_total_price;
    }

    public void setOrder_total_price(float order_total_price) {
        this.order_total_price = order_total_price;
    }

    public LocalDateTime getCreated_time() {
        return created_time;
    }

    public void setCreated_time(LocalDateTime created_time) {
        this.created_time = created_time;
    }

    public List<ItemsInfor> getOrderItems() {
        return orderItems;
    }

    public void setOrderItems(List<ItemsInfor> orderItems) {
        this.orderItems = orderItems;
    }

    public String getOrder_status() {
        return order_status;
    }

    public void setOrder_status(String order_status) {
        this.order_status = order_status;
    }
}
