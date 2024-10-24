package com.qst.service.impl;

import com.qst.dao.ItemsInforDao;
import com.qst.dao.impl.ItemsInforDaoImpl;
import com.qst.entity.ItemsInfor;
import com.qst.service.ItemsInforService;

import java.sql.SQLException;
import java.util.List;

public class ItemsInforServiceImpl implements ItemsInforService {
    private ItemsInforDao itemsInforDao =new ItemsInforDaoImpl();

    @Override
    public List<ItemsInfor> findAllItems(int uid) throws SQLException {
        List<ItemsInfor> itemsInforList = null;
        itemsInforList = itemsInforDao.getItemsInforByUid(uid);

        return itemsInforList;
    }
}
