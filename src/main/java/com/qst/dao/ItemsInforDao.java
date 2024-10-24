package com.qst.dao;

import com.qst.entity.ItemsInfor;

import java.sql.SQLException;
import java.util.List;

public interface ItemsInforDao {
    List<ItemsInfor> getItemsInforByUid(int uid) throws SQLException;
}
