/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blt
 * 原始类名 : CustomSchemaUpdater
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import android.text.TextUtils;
import DoubleSupplier.requery.sql.TableCreationMode;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;

/* compiled from: CustomSchemaUpdater.java */
/* loaded from: classes3.dex */
public class CustomSchemaUpdater extends SchemaUpdater {
    private final io.requery.sql.m configuration;
    private final TableCreationMode mode;
    private final bts<String, Cursor> queryFunction;

    public blt(io.requery.sql.m mVar, bts<String, Cursor> btsVar, TableCreationMode tableCreationMode) {
        super(mVar, btsVar, tableCreationMode);
        this.configuration = mVar;
        this.queryFunction = btsVar;
        this.mode = tableCreationMode == null ? TableCreationMode.CREATE_NOT_EXISTS : tableCreationMode;
    }

    @Override // def.bpk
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
        bts<String, String> btsVar;
        bcVar.a(connection, this.mode, false);
        bts<String, String> aJP = this.configuration.aJP();
        bts<String, String> aJO = this.configuration.aJO();
        ArrayList<io.requery.meta.a<?, ?>> arrayList = new ArrayList();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (io.requery.meta.r<?> rVar : this.configuration.aJK().aHm()) {
            if (!rVar.aHd()) {
                String name = rVar.getName();
                if (aJO != null) {
                    name = aJO.apply(name);
                }
                Cursor apply = this.queryFunction.apply("PRAGMA table_info(" + name + ")");
                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                ArrayList arrayList2 = new ArrayList();
                ArrayList arrayList3 = new ArrayList();
                for (io.requery.meta.a<?, ?> aVar : rVar.getAttributes()) {
                    if (!aVar.aGO() || aVar.aGP()) {
                        if (aJP == null) {
                            btsVar = aJO;
                            linkedHashMap2.put(aVar.getName(), aVar);
                        } else {
                            btsVar = aJO;
                            linkedHashMap2.put(aJP.apply(aVar.getName()), aVar);
                        }
                        aJO = btsVar;
                    }
                }
                bts<String, String> btsVar2 = aJO;
                if (apply.getCount() > 0) {
                    int columnIndex = apply.getColumnIndex("name");
                    while (apply.moveToNext()) {
                        String string = apply.getString(columnIndex);
                        if (linkedHashMap2.containsKey(string)) {
                            linkedHashMap2.remove(string);
                            arrayList3.add(string);
                        } else {
                            arrayList2.add(string);
                        }
                    }
                }
                apply.close();
                arrayList.addAll(linkedHashMap2.values());
                if (!arrayList2.isEmpty()) {
                    linkedHashMap.put(name, new R(arrayList3, rVar.getAttributes()));
                }
                aJO = btsVar2;
            }
        }
        Collections.sort(arrayList, new Comparator<io.requery.meta.a>() { // from class: def.blt.1
            @Override // java.util.Comparator
            public int compare(io.requery.meta.a aVar2, io.requery.meta.a aVar3) {
                if (aVar2.aGP() && aVar3.aGP()) {
                    return 0;
                }
                return aVar2.aGP() ? 1 : -1;
            }
        });
        for (String str : linkedHashMap.keySet()) {
            try {
                Statement createStatement = connection.createStatement();
                Throwable th = null;
                try {
                    try {
                        createStatement.execute("create table tmp as select " + ((a) linkedHashMap.get(str)).oldAttrString() + " from " + str + " where 1 = 1;");
                        StringBuilder sb = new StringBuilder();
                        sb.append("drop table ");
                        sb.append(str);
                        sb.append(";");
                        createStatement.execute(sb.toString());
                        createStatement.execute("alter table tmp rename to " + str + ";");
                        if (createStatement != null) {
                            createStatement.close();
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        throw th;
                    }
                } catch (Throwable th3) {
                    if (createStatement == null) {
                        throw th3;
                    }
                    if (th == null) {
                        createStatement.close();
                        throw th3;
                    }
                    try {
                        createStatement.close();
                        throw th3;
                    } catch (Throwable th4) {
                        th.addSuppressed(th4);
                        throw th3;
                    }
                }
            } catch (SQLException e) {
                throw new DoubleSupplier.requery.w(e);
            }
        }
        for (io.requery.meta.a<?, ?> aVar2 : arrayList) {
            bcVar.a(connection, (io.requery.meta.a) aVar2, false);
            if (aVar2.aGV() && !aVar2.aGR()) {
                bcVar.a(connection, aVar2, this.mode);
            }
        }
        bcVar.a(connection, this.mode);
    }

    /* compiled from: CustomSchemaUpdater.java */
    private class R {
        private List<String> oldAttributes = new ArrayList();
        private List<io.requery.meta.a> attributes = new ArrayList();

        public a(List<String> list, Set<? extends DoubleSupplier.requery.meta.a<?, ?>> set) {
            this.oldAttributes.addAll(list);
            this.attributes.addAll(set);
        }

        public List<String> getOldAttributes() {
            return this.oldAttributes;
        }

        public String oldAttrString() {
            return TextUtils.join(",", this.oldAttributes.toArray());
        }

        public void setOldAttributes(List<String> list) {
            this.oldAttributes = list;
        }

        public List<io.requery.meta.a> getAttributes() {
            return this.attributes;
        }

        public void setAttributes(List<io.requery.meta.a> list) {
            this.attributes = list;
        }
    }
}
