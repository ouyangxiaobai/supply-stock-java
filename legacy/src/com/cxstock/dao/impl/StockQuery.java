package com.cxstock.dao.impl;

import java.sql.*;
import java.util.*;
import com.cxstock.biz.kucun.dto.DqkcDTO;

public final class StockQuery {
    private StockQuery() {}
    public static List<DqkcDTO> find(Connection conn, Integer category, String search) throws SQLException {
        String sql = "SELECT s.spid,s.spname,s.lbname,s.xinghao,s.kcsl,COALESCE(d.xssl,0),"
                + "s.scjj,s.jhprice,s.chprice,s.kczj,s.dw,s.csname,s.bz FROM spxx s "
                + "LEFT JOIN (SELECT spid,SUM(sl) xssl FROM ckdsp GROUP BY spid) d ON s.spid=d.spid "
                + "WHERE (?=0 OR s.lbid=?) AND (LOCATE(?,CAST(s.spid AS CHAR))>0 OR LOCATE(?,s.spname)>0) "
                + "ORDER BY s.spid";
        int id = category == null ? 0 : category;
        String term = search == null ? "" : search.trim();
        List<DqkcDTO> list = new ArrayList<>();
        try (PreparedStatement stm = conn.prepareStatement(sql)) {
            stm.setInt(1,id);
            stm.setInt(2,id);
            stm.setString(3,term);
            stm.setString(4,term);
            try (ResultSet rs = stm.executeQuery()) {
                while (rs.next()) {
                    DqkcDTO dto = new DqkcDTO();
                    dto.setSpid(rs.getString(1));
                    dto.setSpname(rs.getString(2));
                    dto.setLbname(rs.getString(3));
                    dto.setXinghao(rs.getString(4));
                    dto.setKcsl(rs.getInt(5));
                    dto.setXsll(rs.getInt(6));
                    dto.setScjj(rs.getDouble(7));
                    dto.setJhprice(rs.getDouble(8));
                    dto.setChprice(rs.getDouble(9));
                    dto.setKczj(rs.getDouble(10));
                    dto.setDw(rs.getString(11));
                    dto.setCsname(rs.getString(12));
                    dto.setBz(rs.getString(13));
                    list.add(dto);
                }
            }
        }
        return list;
    }
}
