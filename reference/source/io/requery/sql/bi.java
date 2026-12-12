package io.requery.sql;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

/* compiled from: StatementExecutionException.java */
/* loaded from: classes2.dex */
public class bi extends io.requery.w {
    private static boolean dKc = !System.getProperty("java.vendor").contains("Android");
    private final String sql;

    static bi closing(Statement statement, Throwable th, String str) {
        bi biVar = new bi(th, str);
        if (statement != null) {
            Connection connection = null;
            try {
                connection = statement.getConnection();
            } catch (SQLException e) {
                if (dKc) {
                    biVar.addSuppressed(e);
                }
            }
            biVar.a(statement);
            biVar.a(connection);
        }
        return biVar;
    }

    bi(Throwable th, String str) {
        super("Exception executing statement: " + str, th);
        this.sql = str;
    }

    public String getSql() {
        return this.sql;
    }

    private void a(AutoCloseable autoCloseable) {
        if (autoCloseable != null) {
            try {
                autoCloseable.close();
            } catch (Exception e) {
                if (dKc) {
                    addSuppressed(e);
                } else {
                    e.printStackTrace();
                }
            }
        }
    }
}
