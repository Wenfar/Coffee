package com.qst.service.impl;

import com.qst.dao.AddItemDao;
import com.qst.dao.impl.AddItemDaoImpl;
import com.qst.service.AddToCarService;

import java.sql.SQLException;

public class AddToCarServiceImpl implements AddToCarService {
    private AddItemDao addItemDao = new AddItemDaoImpl();
    @Override
    public boolean addItemToDB(int item_id, int quantity, int uid) throws SQLException {
        return addItemDao.addItem(item_id,quantity,uid);
    }
}
