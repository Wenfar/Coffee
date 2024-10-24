package com.qst.service;

import com.qst.entity.ItemsInfor;

import java.sql.SQLException;
import java.util.List;

public interface ItemsInforService {
    List<ItemsInfor> findAllItems(int uid) throws SQLException;
}
