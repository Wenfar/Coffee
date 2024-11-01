package db;

import com.qst.entity.ItemsInfor;
import com.qst.entity.Order;
import com.qst.util.JDBCUtil;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class AdminDB {
    public static List<Order> searchByuid(int uid) throws SQLException {
        List<Order> orderList = new ArrayList<>();
        List<ItemsInfor> itemsInforList = new ArrayList<>();
        String sqlOrderItem = "SELECT order_id, item_id, quantity, total_price, item_buy FROM order_item WHERE uid = ?";
        String sqlMenu = "SELECT item_name, item_price, item_describtion FROM menu WHERE item_id = ?";
        String sqlOrder = "SELECT order_total_price, created_time FROM orders WHERE order_id = ?";

        try (Connection conn = JDBCUtil.getConnection();
             PreparedStatement psOrderItem = conn.prepareStatement(sqlOrderItem);
             PreparedStatement psMenu = conn.prepareStatement(sqlMenu);
             PreparedStatement psOrder = conn.prepareStatement(sqlOrder)) {

            psOrderItem.setInt(1, uid);
            ResultSet rsOrderItem = psOrderItem.executeQuery();
            while (rsOrderItem.next()) {
                int order_id = rsOrderItem.getInt("order_id");
                int item_id = rsOrderItem.getInt("item_id");
                int quantity = rsOrderItem.getInt("quantity");
                float total_price = rsOrderItem.getFloat("total_price");
                String item_buy = rsOrderItem.getString("item_buy");

                //查询menu表
                psMenu.setInt(1, item_id);
                ResultSet rsMenu = psMenu.executeQuery();
                String item_name = null;
                float item_price = 0;
                String item_describtion = null;
                if (rsMenu.next()) {
                    item_name = rsMenu.getString("item_name");
                    item_price = rsMenu.getFloat("item_price");
                    item_describtion = rsMenu.getString("item_describtion");
                }

                //封装ItemInfor对象
                ItemsInfor itemInfor = new ItemsInfor();
                itemInfor.setItem_id(item_id);
                itemInfor.setItem_name(item_name);
                itemInfor.setItem_price(item_price);
                itemInfor.setItem_describtion(item_describtion);
                itemInfor.setQuantity(quantity);
                itemInfor.setItem_buy(item_buy);
                itemsInforList.add(itemInfor);

                // 如果 item_buy 为“已完成”，查询 orders 表
                if ("已完成".equals(item_buy)) {
                    psOrder.setInt(1, order_id);
                    ResultSet rsOrder = psOrder.executeQuery();
                    if (rsOrder.next()) {
                        float order_total_price = rsOrder.getFloat("order_total_price");
                        LocalDateTime created_time = rsOrder.getTimestamp("created_time").toLocalDateTime();

                        Order order = new Order(uid, order_total_price, created_time, itemsInforList);
                        order.setOrder_id(order_id);
                        orderList.add(order);
                    }
                } else {
                    Order order = new Order(uid, 0, null, itemsInforList);
                    order.setOrder_id(null);
                    orderList.add(order);
                }
            }
        }catch (SQLException e) {
            e.printStackTrace();
        }
        return orderList;
    }



    //修改menu
    public static void modify_menu(String itemId, String itemName, String itemPrice, String itemStock, String itemDescription) throws SQLException {
        // 数据库连接与修改逻辑
        Connection conn = JDBCUtil.getConnection();
        String sql = "UPDATE menu SET item_name=?, item_price=?, item_stock=?, item_describtion=? WHERE item_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, itemName);
            stmt.setFloat(2, Float.parseFloat(itemPrice));
            stmt.setInt(3, Integer.parseInt(itemStock));
            stmt.setString(4, itemDescription);
            stmt.setInt(5, Integer.parseInt(itemId));
            stmt.executeUpdate();
        }
    }

    //删除menu
    public static void delete_menu(String itemId) throws SQLException {
        // 数据库连接与删除逻辑
        Connection conn = JDBCUtil.getConnection();
        String sql = "DELETE FROM menu WHERE item_id=?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, Integer.parseInt(itemId));
            stmt.executeUpdate();
        }
    }

    //添加商品
    public static void addItem(String item_name, float item_price, int item_stock, String item_describtion, String item_category, String itemImagePath){
        String sql = "INSERT INTO menu (item_name, item_price, item_stock, item_describtion, item_category, item_image) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = JDBCUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, item_name);
            stmt.setFloat(2, item_price);
            stmt.setInt(3, item_stock);
            stmt.setString(4, item_describtion);
            stmt.setString(5, item_category);
            stmt.setString(6, itemImagePath);
            int rowsAffected = stmt.executeUpdate();
            if (rowsAffected == 0) {
                throw new SQLException("插入失败，未影响任何行");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

    }




}
