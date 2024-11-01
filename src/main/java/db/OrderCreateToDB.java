package db;

import com.qst.entity.ItemsInfor;
import com.qst.entity.Order;
import com.qst.util.JDBCUtil;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class OrderCreateToDB {
    public static void saveOrders(Order order) throws SQLException {
        String sql1 = "INSERT INTO orders (user_id, order_total_price, created_time, order_status) VALUES (?, ?, ?, ?)";
        String sql2 = "UPDATE order_item SET order_id = ?, quantity = ?, total_price = ? WHERE item_id = ? AND uid = ?";
        String sql3 = "SELECT item_stock, item_name FROM menu WHERE item_id = ?";

        try (Connection conn = JDBCUtil.getConnection();
             PreparedStatement ps1 = conn.prepareStatement(sql1, Statement.RETURN_GENERATED_KEYS);
             PreparedStatement ps2 = conn.prepareStatement(sql2)) {

            conn.setAutoCommit(false);

            for (ItemsInfor item : order.getOrderItems()) {
                try (PreparedStatement ps3 = conn.prepareStatement(sql3)) {
                    ps3.setInt(1, item.getItem_id());
                    try (ResultSet rsStock = ps3.executeQuery()) {
                        if (rsStock.next()) {
                            int itemStock = rsStock.getInt("item_stock");
                            String itemName = rsStock.getString("item_name");
                            int newQuantity = item.getQuantity();

                            // 检查库存是否足够
                            if (itemStock < newQuantity) {
                                // 抛出异常以显示用户消息
                                throw new SQLException(itemName + "的库存不足，请减少数量");
                            }

                            // 库存足够，插入订单
                            ps1.setInt(1, order.getUid());
                            ps1.setFloat(2, order.getOrder_total_price());
                            ps1.setTimestamp(3, Timestamp.valueOf(order.getCreated_time()));
                            ps1.setString(4, "制作中");
                            ps1.executeUpdate();

                            // 获取生成的order_id
                            try (ResultSet rsOrderId = ps1.getGeneratedKeys()) {
                                if (rsOrderId.next()) {
                                    int orderId = rsOrderId.getInt(1);

                                    // 更新 order_item 表
                                    ps2.setInt(1, orderId);
                                    ps2.setInt(2, newQuantity);
                                    ps2.setFloat(3, item.getTotal_price());
                                    ps2.setInt(4, item.getItem_id());
                                    ps2.setInt(5, order.getUid());
                                    ps2.executeUpdate();

                                    // 更新 menu 表中的 item_stock
                                    String sqlUpdateStock = "UPDATE menu SET item_stock = item_stock - ? WHERE item_id = ?";
                                    try (PreparedStatement psUpdateStock = conn.prepareStatement(sqlUpdateStock)) {
                                        psUpdateStock.setInt(1, newQuantity);
                                        psUpdateStock.setInt(2, item.getItem_id());
                                        psUpdateStock.executeUpdate();
                                    }
                                } else {
                                    throw new SQLException("创建订单失败，未获取到订单order_id");
                                }
                            }
                        } else {
                            throw new SQLException("未找到 item_id: " + item.getItem_id());
                        }
                    }
                }
            }

            conn.commit();
        } catch (SQLException e) {
            e.printStackTrace();
            // 这里是用来在 servlet 中显示的
            throw new SQLException("订单保存失败: " + e.getMessage(), e);
        }
    }




    public static List<Order> searchOrders(int uid) throws SQLException {
        List<Order> orderList = new ArrayList<>();
        Connection conn = JDBCUtil.getConnection();
        PreparedStatement ps1 = null;
        ResultSet rs1 = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql1 = "SELECT * FROM orders WHERE user_id =? ";
            ps1 = conn.prepareStatement(sql1);
            ps1.setInt(1, uid);
            rs1 = ps1.executeQuery();
            while (rs1.next()) {
                int order_id = rs1.getInt("order_id");
                float order_total_price = rs1.getFloat("order_total_price");
                LocalDateTime created_time = rs1.getTimestamp("created_time").toLocalDateTime();
                String order_status = rs1.getString("order_status");

                //查询order_item表
                List<ItemsInfor> itemsInforList = new ArrayList<>();
//                String sql2 = "SELECT i.item_id, i.quantity, i.item_buy ,m.item_name, m.item_price, m.item_describtion "+
//                        " FROM order_item i JOIN menu m ON i.item_id = m.item_id" +
//                        " WHERE i.order_id = ?";
                String sql2 = "SELECT i.item_id, i.quantity, m.item_name, m.item_price, m.item_describtion "+
                        " FROM order_item i JOIN menu m ON i.item_id = m.item_id" +
                        " WHERE i.order_id = ?";
                PreparedStatement ps2 = conn.prepareStatement(sql2);
                ps2.setInt(1, order_id);
                ResultSet rs2 = ps2.executeQuery();
                while (rs2.next()) {
                    int item_id = rs2.getInt("item_id");
                    int quantity = rs2.getInt("quantity");
//                    String item_buy =  rs2.getString("item_buy");
                    String item_name = rs2.getString("item_name");
                    float item_price = rs2.getFloat("item_price");
                    String item_describtion = rs2.getString("item_describtion");
                    ItemsInfor itemsInfor = new ItemsInfor();
                    itemsInfor.setItem_id(item_id);
                    itemsInfor.setQuantity(quantity);
//                    itemsInfor.setItem_buy(item_buy);
                    itemsInfor.setItem_name(item_name);
                    itemsInfor.setItem_price(item_price);
                    itemsInfor.setItem_describtion(item_describtion);
                    itemsInforList.add(itemsInfor);
                }
//                rs1.close();
//                rs2.close();
                Order order = new Order(uid, order_total_price, created_time, order_status, itemsInforList);
                order.setOrder_id(order_id);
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
}