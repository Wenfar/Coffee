package com.qst.service;

import java.sql.SQLException;

public interface AddToCarService {
    boolean addItemToDB(int item_id,int quantity,int uid) throws SQLException;
}
