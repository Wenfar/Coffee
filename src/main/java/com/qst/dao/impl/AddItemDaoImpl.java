package com.qst.dao.impl;

import com.qst.dao.AddItemDao;
import com.qst.util.JDBCUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AddItemDaoImpl implements AddItemDao {

    @Override
    public boolean addItem(int item_id, int quantity) throws SQLException {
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


                String sql2 = "INSERT INTO order_item (order_id,item_id, quantity, total_price) VALUES ( ?, ?, ?, ?)"; // 假设order_id是已知的
                ps2 = conn.prepareStatement(sql2);
                ps2.setInt(1, 1);
                ps2.setFloat(2, item_id);
                ps2.setInt(3, quantity);
                ps2.setFloat(4, total_price);
                int rowsAffected = ps2.executeUpdate();
                result = rowsAffected > 0;
            }else {
                System.out.println("插入失败，未找到商品价格");
            }
            conn.commit();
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
