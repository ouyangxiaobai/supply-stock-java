package com.cxstock.dao.impl;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;

import com.cxstock.biz.kucun.dto.DqkcDTO;
import com.cxstock.dao.DqkcDAO;

public class DqkcDAOImpl extends BaseDAOImpl implements DqkcDAO {

	/*
	 * 当前库存查询 
	 */
	@SuppressWarnings("unchecked")
	public List getDqkcByParams(Integer kfid,Integer lbid,String search) {
		try {
            return StockQuery.find(getConnection(), lbid, search);
        } catch (SQLException ex) {
            throw new IllegalStateException("库存查询失败", ex);
        }
    }
}
