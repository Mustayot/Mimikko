package io.requery.sql;

import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/* compiled from: PreparedStatementCache.java */
/* loaded from: classes2.dex */
class at implements AutoCloseable {
    private boolean closed;
    private final LinkedHashMap<String, PreparedStatement> dJG;

    /* compiled from: PreparedStatementCache.java */
    private static class a extends au {
        private final at dJH;
        private final PreparedStatement dJI;
        private final String sql;

        a(at atVar, String str, PreparedStatement preparedStatement) {
            super(preparedStatement);
            this.dJH = atVar;
            this.sql = str;
            this.dJI = preparedStatement;
        }

        void aKJ() throws SQLException {
            this.dJI.close();
        }

        @Override // io.requery.sql.bh, java.sql.Statement, java.lang.AutoCloseable
        public void close() throws SQLException {
            this.dJH.a(this.sql, this);
        }
    }

    at(final int i) {
        this.dJG = new LinkedHashMap<String, PreparedStatement>(i, 0.75f, true) { // from class: io.requery.sql.at.1
            @Override // java.util.LinkedHashMap
            protected boolean removeEldestEntry(Map.Entry<String, PreparedStatement> entry) {
                synchronized (at.this.dJG) {
                    if (at.this.dJG.size() <= i) {
                        return false;
                    }
                    at.this.b(entry.getValue());
                    return true;
                }
            }
        };
    }

    public PreparedStatement mC(String str) throws SQLException {
        synchronized (this.dJG) {
            if (this.closed) {
                return null;
            }
            PreparedStatement remove = this.dJG.remove(str);
            if (remove == null || !remove.isClosed()) {
                return remove;
            }
            return null;
        }
    }

    public PreparedStatement a(String str, PreparedStatement preparedStatement) {
        if (!(preparedStatement instanceof a)) {
            preparedStatement = new a(this, str, preparedStatement);
        }
        synchronized (this.dJG) {
            if (this.closed) {
                return null;
            }
            this.dJG.put(str, preparedStatement);
            return preparedStatement;
        }
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        synchronized (this.dJG) {
            if (this.closed) {
                return;
            }
            this.closed = true;
            Iterator<PreparedStatement> it = this.dJG.values().iterator();
            while (it.hasNext()) {
                b(it.next());
            }
            this.dJG.clear();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(PreparedStatement preparedStatement) {
        try {
            if (preparedStatement.isClosed() || !(preparedStatement instanceof a)) {
                return;
            }
            ((a) preparedStatement).aKJ();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
