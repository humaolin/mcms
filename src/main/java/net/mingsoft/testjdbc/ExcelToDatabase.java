package net.mingsoft.testjdbc;

import java.io.FileInputStream;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import org.apache.poi.ss.usermodel.*;

public class ExcelToDatabase {
    public static void main(String[] args) {
        String excelFilePath = "D:\\MCMS\\src\\main\\java\\net\\mingsoft\\testjdbc\\1u.xlsx";
        String jdbcUrl = "jdbc:mysql://localhost:3306/mcms";
        String username = "root";
        String password = "root";

        try (Connection connection = DriverManager.getConnection(jdbcUrl, username, password);
             FileInputStream inputStream = new FileInputStream(excelFilePath);
             Workbook workbook = WorkbookFactory.create(inputStream)) {

            Sheet sheet = workbook.getSheetAt(0);
            DataFormatter dataFormatter = new DataFormatter();
            DateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd");

            for (int rowIndex = 1; rowIndex <= sheet.getLastRowNum(); rowIndex++) {
                Row row = sheet.getRow(rowIndex);
                if (row != null) {
//                    String category_id = "1759559015687876610"; // 新增的字段category_id，默认值//国家政策
                    String category_id = "1759559015687876610"; // 新增的字段category_id，默认值//地方政策
                    String title = dataFormatter.formatCellValue(row.getCell(1));
                    String datetimeString = dataFormatter.formatCellValue(row.getCell(2));
                    String link = dataFormatter.formatCellValue(row.getCell(3));

                    java.util.Date date = null;
                    try {
                        date = dateFormat.parse(datetimeString);
                    } catch (ParseException e) {
                        // 解析失败，使用当前系统时间作为替代值
                        date = new Date();
                    }

                    // 获取当前系统时间的年份
                    int currentYear = Calendar.getInstance().get(Calendar.YEAR);

                    // 获取解析后的日期的年份
                    Calendar calendar = Calendar.getInstance();
                    calendar.setTime(date);
                    int year = calendar.get(Calendar.YEAR);

                    // 如果年份是 "0005"，则替换为当前系统时间的年份
                    if (year == 5) {
                        calendar.set(Calendar.YEAR, currentYear);
                        date = calendar.getTime();
                    }

                    java.sql.Date sqlDate = new java.sql.Date(date.getTime());

                    String sql = "INSERT INTO cms_content (category_id, content_title, content_datetime, content_out_link) VALUES (?, ?, ?, ?)";
                    try (PreparedStatement statement = connection.prepareStatement(sql)) {
                        statement.setString(1, category_id);
                        statement.setString(2, title);
                        statement.setDate(3, sqlDate);
                        statement.setString(4, link);
                        statement.executeUpdate();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            }

            System.out.println("Data inserted successfully!");

        } catch (IOException | SQLException e) {
            e.printStackTrace();
        }
    }
}
