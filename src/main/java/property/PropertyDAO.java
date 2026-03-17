package property;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PropertyDAO {

    private static final String JDBC_URL =
            "jdbc:mysql://localhost:3306/rentaldb"
            + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";

    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit"; // your MySQL password

    // 🔹 Get all properties (for tenant)
    public List<Property> getAllProperties() {
        List<Property> list = new ArrayList<>();

        String sql = "SELECT * FROM properties";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Property p = new Property();
                    p.setId(rs.getInt("id"));
                    p.setTitle(rs.getString("title"));
                    p.setRent(rs.getDouble("rent"));
                    p.setLocation(rs.getString("location"));
                    p.setType(rs.getString("type"));
                    p.setDescription(rs.getString("description"));
                    p.setImage(rs.getString("image"));
                    p.setLandlordEmail(rs.getString("landlord_email"));

                    list.add(p);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // 🔹 Get properties by landlord
    public List<Property> getPropertiesByLandlord(String email) {
        List<Property> list = new ArrayList<>();

        String sql = "SELECT * FROM properties WHERE landlord_email = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email);

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Property p = new Property();
                        p.setId(rs.getInt("id"));
                        p.setTitle(rs.getString("title"));
                        p.setRent(rs.getDouble("rent"));
                        p.setLocation(rs.getString("location"));
                        p.setType(rs.getString("type"));
                        p.setDescription(rs.getString("description"));
                        p.setImage(rs.getString("image"));
                        p.setLandlordEmail(rs.getString("landlord_email"));

                        list.add(p);
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
