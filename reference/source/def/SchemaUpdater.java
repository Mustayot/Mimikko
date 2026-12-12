/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bpk
 * 原始类名 : SchemaUpdater
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bpk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import DoubleSupplier.requery.sql.TableCreationMode;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashMap;

/* compiled from: SchemaUpdater.java */
/* loaded from: classes3.dex */
public class SchemaUpdater {
    private final io.requery.sql.m configuration;
    private final TableCreationMode mode;
    private final bts<String, Cursor> queryFunction;

    public bpk(io.requery.sql.m mVar, bts<String, Cursor> btsVar, TableCreationMode tableCreationMode) {
        this.configuration = mVar;
        this.queryFunction = btsVar;
        this.mode = tableCreationMode == null ? TableCreationMode.CREATE_NOT_EXISTS : tableCreationMode;
    }

    public void update() {
        io.requery.sql.bc bcVar = new DoubleSupplier.requery.sql.bc(this.configuration);
        if (this.mode == TableCreationMode.DROP_CREATE) {
            bcVar.a(this.mode);
            return;
        }
        try {
            Connection connection = bcVar.getConnection();
            Throwable th = null;
            try {
                try {
                    connection.setAutoCommit(false);
                    upgrade(connection, bcVar);
                    connection.commit();
                    if (connection != null) {
                        connection.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    throw th;
                }
            } finally {
            }
        } catch (SQLException e) {
            throw new DoubleSupplier.requery.sql.bk(e);
        }
    }

    private void upgrade(Connection connection, io.requery.sql.bc bcVar) {
        bcVar.a(connection, this.mode, false);
        bts<String, String> aJP = this.configuration.aJP();
        bts<String, String> aJO = this.configuration.aJO();
        ArrayList<io.requery.meta.a<?, ?>> arrayList = new ArrayList();
        for (io.requery.meta.r<?> rVar : this.configuration.aJK().aHm()) {
            if (!rVar.aHd()) {
                String name = rVar.getName();
                if (aJO != null) {
                    name = aJO.apply(name);
                }
                Cursor apply = this.queryFunction.apply("PRAGMA table_info(" + name + ")");
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (io.requery.meta.a<?, ?> aVar : rVar.getAttributes()) {
                    if (!aVar.aGO() || aVar.aGP()) {
                        if (aJP == null) {
                            linkedHashMap.put(aVar.getName(), aVar);
                        } else {
                            linkedHashMap.put(aJP.apply(aVar.getName()), aVar);
                        }
                    }
                }
                if (apply.getCount() > 0) {
                    int columnIndex = apply.getColumnIndex("name");
                    while (apply.moveToNext()) {
                        linkedHashMap.remove(apply.getString(columnIndex));
                    }
                }
                apply.close();
                arrayList.addAll(linkedHashMap.values());
            }
        }
        Collections.sort(arrayList, new Comparator<io.requery.meta.a>() { // from class: def.bpk.1
            @Override // java.util.Comparator
            public int compare(io.requery.meta.a aVar2, io.requery.meta.a aVar3) {
                if (aVar2.aGP() && aVar3.aGP()) {
                    return 0;
                }
                return aVar2.aGP() ? 1 : -1;
            }
        });
        for (io.requery.meta.a<?, ?> aVar2 : arrayList) {
            bcVar.a(connection, (io.requery.meta.a) aVar2, false);
            if (aVar2.aGV() && !aVar2.aGR()) {
                bcVar.a(connection, aVar2, this.mode);
            }
        }
        bcVar.a(connection, this.mode);
    }
}
