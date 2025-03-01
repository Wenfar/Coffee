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
        String sqlOrderItem = "SELECT order_id, item_id, quantity, total_price FROM order_item WHERE uid = ?";
        String sqlMenu = "SELECT item_name, item_price, item_describtion FROM menu WHERE item_id = ?";
        String sqlOrder = "SELECT order_total_price, created_time, order_status FROM orders WHERE order_id = ?";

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
                itemsInforList.add(itemInfor);

                // 如果 item_buy 为“已完成”，查询 orders 表

                    psOrder.setInt(1, order_id);
                    ResultSet rsOrder = psOrder.executeQuery();
                    if (rsOrder.next()) {
                        float order_total_price = rsOrder.getFloat("order_total_price");
                        LocalDateTime created_time = rsOrder.getTimestamp("created_time").toLocalDateTime();
                        String order_status = rsOrder.getString("order_status");

                        Order order = new Order(uid, order_total_price, created_time, order_status, itemsInforList);
                        order.setOrder_id(order_id);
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


    public static List<Order>  findOrderById(int order_id_search) throws SQLException {
        List<Order> orderList = new ArrayList<>();
        Connection conn = JDBCUtil.getConnection();
        PreparedStatement ps1 = null;
        ResultSet rs1 = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql1 = "SELECT * FROM orders WHERE order_id =? ";
            ps1 = conn.prepareStatement(sql1);
            ps1.setInt(1, order_id_search);
            rs1 = ps1.executeQuery();
            while (rs1.next()) {
                int uid = rs1.getInt("user_id");
                float order_total_price = rs1.getFloat("order_total_price");
                LocalDateTime created_time = rs1.getTimestamp("created_time").toLocalDateTime();
                String order_status = rs1.getString("order_status");

                //查询order_item表
                List<ItemsInfor> itemsInforList = new ArrayList<>();
                String sql2 = "SELECT i.item_id, i.quantity, m.item_name, m.item_price, m.item_describtion "+
                        " FROM order_item i JOIN menu m ON i.item_id = m.item_id" +
                        " WHERE i.order_id = ?";
                PreparedStatement ps2 = conn.prepareStatement(sql2);
                ps2.setInt(1, order_id_search);
                ResultSet rs2 = ps2.executeQuery();
                while (rs2.next()) {
                    int item_id = rs2.getInt("item_id");
                    int quantity = rs2.getInt("quantity");
                    String item_name = rs2.getString("item_name");
                    float item_price = rs2.getFloat("item_price");
                    String item_describtion = rs2.getString("item_describtion");
                    ItemsInfor itemsInfor = new ItemsInfor();
                    itemsInfor.setItem_id(item_id);
                    itemsInfor.setQuantity(quantity);
                    itemsInfor.setItem_name(item_name);
                    itemsInfor.setItem_price(item_price);
                    itemsInfor.setItem_describtion(item_describtion);
                    itemsInforList.add(itemsInfor);
                }
                Order order = new Order(uid, order_total_price, created_time, order_status, itemsInforList);
                order.setOrder_id(order_id_search);
                orderList.add(order);
            }
        }catch (Exception e) {
            e.printStackTrace();
            throw new SQLException(e);
        }finally {
            JDBCUtil.close(conn, ps1, rs1);

        }
        return orderList;
    }

public static List<Order> findAllOrders() throws SQLException {
        List<Order> orderList = new ArrayList<>();
        PreparedStatement ps1 = null ,ps2 = null;
        ResultSet rs1 = null, rs2 = null;
        Connection conn = null;
        try {
             conn = JDBCUtil.getConnection();
            String sql1 = "SELECT * FROM orders";
             ps1 = conn.prepareStatement(sql1);
             rs1 = ps1.executeQuery();
            while (rs1.next()) {
                int uid = rs1.getInt("user_id");
                float order_total_price = rs1.getFloat("order_total_price");
                LocalDateTime created_time = rs1.getTimestamp("created_time").toLocalDateTime();
                String order_status = rs1.getString("order_status");
                int order_id = rs1.getInt("order_id");

                List<ItemsInfor> itemsInforList = new ArrayList<>();
                String sql2 = "SELECT i.item_id, i.quantity, m.item_name, m.item_price, m.item_describtion "+
                        " FROM order_item i JOIN menu m ON i.item_id = m.item_id" +
                        " WHERE i.order_id = ?";
                 ps2 = conn.prepareStatement(sql2);
                ps2.setInt(1, order_id);
                 rs2 = ps2.executeQuery();
                while (rs2.next()) {
                    int item_id = rs2.getInt("item_id");
                    int quantity = rs2.getInt("quantity");
                    String item_name = rs2.getString("item_name");
                    float item_price = rs2.getFloat("item_price");
                    String item_describtion = rs2.getString("item_describtion");
                    ItemsInfor itemsInfor = new ItemsInfor();
                    itemsInfor.setItem_id(item_id);
                    itemsInfor.setQuantity(quantity);
                    itemsInfor.setItem_name(item_name);
                    itemsInfor.setItem_price(item_price);
                    itemsInfor.setItem_describtion(item_describtion);
                    itemsInforList.add(itemsInfor);
                }
                Order order = new Order(uid, order_total_price, created_time, order_status, itemsInforList);
                order.setOrder_id(order_id);
                orderList.add(order);

            }
        }catch (Exception e) {
            e.printStackTrace();
            throw new SQLException(e);
        }
    JDBCUtil.close(conn,ps1,rs1);
        JDBCUtil.close(conn,ps2,rs2);
        return orderList;
}

    public static void updateOrderStatus(String orderId, String newStatus) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = JDBCUtil.getConnection();
            String sql = "UPDATE orders SET order_status = ? WHERE order_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newStatus);
            pstmt.setString(2, orderId);

            // 使用 executeUpdate() 来执行更新
            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0) {
                System.out.println("Order status updated successfully.");
            } else {
                System.out.println("No order found with the given ID.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(conn, pstmt, null); // 不需要 ResultSet，传入 null
        }
    }


}
