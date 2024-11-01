package com.qst.dao.impl;

import com.qst.dao.AddItemDao;
import com.qst.util.JDBCUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AddItemDaoImpl implements AddItemDao {

    @Override
    public boolean addItem(int item_id, int quantity ,int uid) throws SQLException {
        boolean result = false;
        Connection conn = null;
        PreparedStatement ps1 = null;
        ResultSet rs1 = null;
        PreparedStatement ps2 = null;
        try {
            conn = JDBCUtil.getConnection();
            conn.setAutoCommit(false); // 关闭自动提交，手动管理事务
            String sql1 = "select item_price from menu where item_id = ?";
            ps1 = conn.prepareStatement(sql1);
            ps1.setInt(1, item_id);
            rs1 = ps1.executeQuery();
            if (rs1.next()) {
                float item_price = rs1.getFloat("item_price"); // 使用getFloat
                float total_price = quantity * item_price;
// 检查order_item中是否已经存在相同的item_id和order_id
                String sqlCheck = "SELECT COUNT(*) FROM order_item WHERE item_id = ? and uid = ?";
                PreparedStatement psCheck = conn.prepareStatement(sqlCheck);
                psCheck.setInt(1, item_id);
                psCheck.setInt(2, uid);
                ResultSet rsCheck = psCheck.executeQuery();
                int count = 0;
                if (rsCheck.next()) {
                    count = rsCheck.getInt(1);
                }
                rsCheck.close();
                psCheck.close();
                if (count == 0) {
                    String sql2 = "INSERT INTO order_item (item_id, quantity, total_price, uid) VALUES ( ?, ?, ?, ?)"; // 假设order_id是已知的
                    ps2 = conn.prepareStatement(sql2);
                    ps2.setFloat(1, item_id);
                    ps2.setInt(2, quantity);
                    ps2.setFloat(3, total_price);
//                    ps2.setString(4,"未完成");
                    ps2.setInt(4,uid);
                    int rowsAffected = ps2.executeUpdate();
                    result = rowsAffected > 0;
                } else {
                    System.out.println("该商品已存在订单");
                }
                conn.commit();
            }
        }catch (SQLException e){
            if (conn != null) {
                conn.rollback(); // 回滚事务
        }
            throw e;
        }finally {
            JDBCUtil.close(conn, ps1, rs1);
            JDBCUtil.close(conn, ps2, null);
        }

        return result;
    }
}
