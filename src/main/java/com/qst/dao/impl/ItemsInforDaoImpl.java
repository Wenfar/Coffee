package com.qst.dao.impl;

import com.qst.dao.ItemsInforDao;
import com.qst.entity.ItemsInfor;
import com.qst.util.JDBCUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ItemsInforDaoImpl implements ItemsInforDao {

    @Override
    public List<ItemsInfor> getItemsInforByUid(int uid) throws SQLException {
        List<ItemsInfor> itemsInforList = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps1 = null, ps2 = null;
        ResultSet rs1 = null, rs2 = null;

        try {
            conn = JDBCUtil.getConnection();
            String sql1 = "SELECT oi.* FROM order_item oi WHERE oi.uid = ? and oi.order_id is null";
            ps1 = conn.prepareStatement(sql1);
            ps1.setInt(1, uid);
//            ps1.setString(2, "未完成");
            rs1 = ps1.executeQuery();

            while (rs1.next()) {
                int item_id = rs1.getInt("item_id");

                // Check if item_id already processed to avoid duplicates
                if (!itemsInforList.stream().anyMatch(item -> item.getItem_id() == item_id)) {
                    String sql2 = "SELECT * FROM menu WHERE item_id = ?";
                    ps2 = conn.prepareStatement(sql2);
                    ps2.setInt(1, item_id);
                    rs2 = ps2.executeQuery();

                    if (rs2.next()) {
                        ItemsInfor itemInfor = new ItemsInfor();
                        itemInfor.setItem_id(item_id);
                        itemInfor.setQuantity(rs1.getInt("quantity"));
                        itemInfor.setTotal_price(rs1.getFloat("total_price"));
//                        itemInfor.setItem_buy(rs1.getString("item_buy"));
                        itemInfor.setUid(uid);
                        itemInfor.setItem_name(rs2.getString("item_name"));
                        itemInfor.setItem_describtion(rs2.getString("item_describtion"));
                        itemInfor.setItem_price(rs2.getFloat("item_price"));
                        itemInfor.setItem_stock(rs2.getInt("item_stock"));

                        itemsInforList.add(itemInfor);
                    }
                    JDBCUtil.close(null, ps2, rs2);
                    ps2 = null;
                    rs2 = null;
                }
            }
        } catch (SQLException e) {
            if (conn != null) {
                conn.rollback();
            }
            throw e;
        } finally {
            // Close the outer query's resources
            JDBCUtil.close(conn, ps1, rs1);
            // Close the inner query's resources if they were not closed in the loop
            JDBCUtil.close(null, ps2, rs2);
        }
        return itemsInforList;
    }
}