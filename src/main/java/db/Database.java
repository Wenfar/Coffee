package db;


import java.sql.*;
import java.util.ArrayList;

//连接数据库
public class Database {
    Connection con = null;

    public Database() throws ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try {
            this.con = DriverManager.getConnection("jdbc:mysql://localhost:3306/coffee?characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai&rewriteBatchedStatements=true&allowPublicKeyRetrieval=true", "root", "root");
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }


    //测试数据库是否连接成功
    public void showConnection() {
        if (con == null) {
            System.out.println("数据库连接失败");
        } else {
            System.out.println("数据库连接成功");
        }
    }

    public void close() throws SQLException {
        con.close();
    }

    //插入方法
    public void insert(String username, String password, String identify) throws SQLException {
        // 检查identify的值是否有效
        if (!identify.equals("admin_identify") && !identify.equals("user_identify")) {
            throw new IllegalArgumentException("无效的 user identity: " + identify);
        }else {
            PreparedStatement prep = con.prepareStatement("INSERT INTO users (username, password, identify) VALUES (?, ?, ?)");
            prep.setString(1, username);
            prep.setString(2, password);
            prep.setString(3, identify); // 使用setInt来设置整数值
            prep.executeUpdate();
        }
    }
    //登录方法（输入数据与表中数据进行对比）
    public Users login(String username, String password, String identify) throws SQLException {
        PreparedStatement prep = this.con.prepareStatement("SELECT id, password, identify FROM users WHERE username=?");
        prep.setString(1, username);
        ResultSet rs = prep.executeQuery();
        Users user = null; // 初始化用户对象为null

        // 只检查一次结果，因为用户名应该是唯一的
        if (rs.next()) { // 检查是否有结果
            Integer myid = rs.getInt("id");
            String dbPassword = rs.getString("password");
            String dbIdentify = rs.getString("identify");
            // 检查密码和身份标识是否匹配
            if (password.equals(dbPassword) && identify.equals(dbIdentify)) {
                user = this.getUser(myid); // 找到匹配的用户，赋值并退出循环
            }
        }
        rs.close(); // 记得关闭ResultSet
        prep.close(); // 记得关闭PreparedStatement

        return user; // 返回找到的用户对象或null
    }
    //根据uid查找某一用户的全部信息
    public Users getUser(int id) throws SQLException {
        PreparedStatement prep = con.prepareStatement("select * from users where id=?");
        prep.setInt(1, id);
        prep.execute();
        ResultSet rs = prep.getResultSet();
        if (rs.next()) {
            int myid = rs.getInt("id");
            String myusername = rs.getString("username");
            String mypassword = rs.getString("password");
            String myidentify = rs.getString("identify");
            return new Users(myid, myusername, mypassword, myidentify);
        }
        return null;
    }

    // 检查用户名是否存在的方法
    public boolean checkUsernameExists(String username) throws SQLException {
        PreparedStatement prep = con.prepareStatement("SELECT COUNT(*) FROM users WHERE username = ?");
        prep.setString(1, username);
        ResultSet rs = prep.executeQuery();

        if (rs.next()) {
            int count = rs.getInt(1); // 取得查询结果，即匹配的记录数
            return count > 0; // 如果计数大于0，则表示用户名已存在
        }
        return false;
    }


    //    //查看表中数据
//    public ArrayList<Users> getAlluser() throws SQLException {
//        ArrayList<Users> userlist = new ArrayList<Users>();
//        PreparedStatement prep = con.prepareStatement("select * from users");
//        prep.execute();
//        ResultSet rs = prep.getResultSet();
//        while (rs.next()) {
//            long myuid = rs.getInt("uid");
//            String myusername = rs.getString("username");
//            String mypassword = rs.getString("password");
//            Integer myidentify = rs.getInt("identify");
//            userlist.add(new Users(myuid, myusername, mypassword, myidentify));
//        }
//        return userlist;
//    }


}