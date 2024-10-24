package com.qst.entity;

public class ItemsInfor {
    private int uid;
    private String item_name;
    private Float item_price;
    private String item_describtion;
    private int quantity;
    private Float total_price;
    private String item_buy;
    private int item_id;


    public ItemsInfor() {
        this.uid = uid;
        this.item_name = item_name;
        this.item_price = item_price;
        this.item_describtion = item_describtion;
        this.quantity = quantity;
        this.total_price = total_price;
        this.item_buy = item_buy;
        this.item_id = item_id;
    }

    public int getUid() {
        return uid;
    }

    public void setUid(int uid) {
        this.uid = uid;
    }

    public String getItem_name() {
        return item_name;
    }

    public void setItem_name(String item_name) {
        this.item_name = item_name;
    }

    public Float getItem_price() {
        return item_price;
    }

    public void setItem_price(Float item_price) {
        this.item_price = item_price;
    }

    public String getItem_describtion() {
        return item_describtion;
    }

    public void setItem_describtion(String item_describtion) {
        this.item_describtion = item_describtion;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public Float getTotal_price() {
        return total_price;
    }

    public void setTotal_price(Float total_price) {
        this.total_price = total_price;
    }

    public String getItem_buy() {
        return item_buy;
    }

    public void setItem_buy(String item_buy) {
        this.item_buy = item_buy;
    }

    public int getItem_id() {
        return item_id;
    }

    public void setItem_id(int item_id) {
        this.item_id = item_id;
    }

    public String toString(){
        return "ItemsInfor{" +
                "uid=" + uid +
                ", item_name=" + item_name + '\'' +
                ", item_price=" + item_price + '\'' +
                ", item_describtion=" + item_describtion + '\'' +
                ", quantity=" + quantity + '\'' +
                ", total_price=" + total_price + '\'' +
                ", item_buy=" + item_buy + '\'' +
                ", item_id=" + item_id + '\'' +
                '}';


    }
}
