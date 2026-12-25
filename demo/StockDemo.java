import com.cxstock.dao.impl.StockQuery;
import com.cxstock.biz.kucun.dto.DqkcDTO;
import com.sun.net.httpserver.HttpServer;
import java.io.*;
import java.net.*;
import java.nio.file.*;
import java.sql.*;
import java.util.*;
import static java.nio.charset.StandardCharsets.UTF_8;

public final class StockDemo {
    private static String esc(String s) {
        return s == null ? "" : s.replace("&","&amp;").replace("<","&lt;")
                .replace(">","&gt;").replace("\"","&quot;");
    }
    private static String render(String page, String raw) throws Exception {
        int cat = 0;
        String term = "";
        if (raw != null) {
            for (String kv : raw.split("&")) {
                if (kv.matches("cat=[0-3]")) cat = Integer.parseInt(kv.substring(4));
                if (kv.startsWith("q=")) term = URLDecoder.decode(kv.substring(2),"UTF-8").trim();
            }
        }
        String[] names = {"全部分类","饮品","清洁","零食"};
        StringBuilder options = new StringBuilder(), rows = new StringBuilder();
        for (int i=0;i<names.length;i++) {
            options.append("<option value=").append(i).append(i==cat?" selected>":">").append(names[i]).append("</option>");
        }
        List<DqkcDTO> records;
        try (Connection c=DriverManager.getConnection(System.getenv("STOCK_URL"),
                System.getenv("STOCK_USER"),System.getenv("STOCK_PASSWORD"))) {
            c.setReadOnly(true);
            records=StockQuery.find(c,cat,term);
        }
        for (DqkcDTO r:records) {
            rows.append("<tr><td>").append(esc(r.getSpid())).append("</td><th>")
                .append(esc(r.getSpname())).append("</th><td><span>").append(esc(r.getLbname()))
                .append("</span></td><td>").append(esc(r.getXinghao())).append("</td><td><b>")
                .append(r.getKcsl()).append("</b> ").append(esc(r.getDw())).append("</td><td>")
                .append(r.getXsll()).append(" ").append(esc(r.getDw())).append("</td></tr>");
        }
        if (records.isEmpty()) rows.append("<tr><td colspan=6>本分类没有匹配商品，请更换关键字或选择全部分类。</td></tr>");
        return page.replace("@options@",options).replace("@count@",String.valueOf(records.size()))
                .replace("@rows@",rows).replace("@term@",esc(term));
    }
    public static void main(String[] args) throws Exception {
        final String page = new String(Files.readAllBytes(Paths.get("demo/index.html")),UTF_8);
        int port = args.length==0 ? 8044 : Integer.parseInt(args[0]);
        HttpServer server = HttpServer.create(new InetSocketAddress("127.0.0.1",port),8);
        server.createContext("/", ex -> {
            try {
                if (!"GET".equals(ex.getRequestMethod()) || !"/".equals(ex.getRequestURI().getPath())) {
                    ex.sendResponseHeaders(404,-1);
                    return;
                }
                int status=200;
                byte[] bytes;
                try {
                    bytes=render(page,ex.getRequestURI().getRawQuery()).getBytes(UTF_8);
                } catch (Exception err) {
                    status=500;
                    bytes="请检查数据库连接、表结构和只读权限。".getBytes(UTF_8);
                    System.err.println(err.getClass().getSimpleName());
                }
                ex.getResponseHeaders().set("Content-Type","text/html; charset=UTF-8");
                ex.sendResponseHeaders(status,bytes.length);
                ex.getResponseBody().write(bytes);
            } finally { ex.close(); }
        });
        server.start();
        System.out.println("http://127.0.0.1:"+port+"/");
    }
}
