package com.qst.dao;

import java.sql.SQLException;

public interface AddItemDao {
    boolean addItem(int item_id, int quantity, int uid) throws SQLException;
}
