package com.mimikko.mimikkoui.schedule_library.utils.db;

import android.database.Cursor;
import android.text.TextUtils;
import def.bgl;
import def.bpk;
import def.bts;
import io.requery.meta.a;
import io.requery.meta.r;
import io.requery.sql.TableCreationMode;
import io.requery.sql.bc;
import io.requery.sql.bk;
import io.requery.sql.m;
import io.requery.w;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;

/* loaded from: classes2.dex */
public class CustomSchemaUpdater extends bpk {
    private static final String TAG = "CustomSchemaUpdater";
    private final m configuration;
    private final TableCreationMode mode;
    private final bts<String, Cursor> queryFunction;

    public CustomSchemaUpdater(m mVar, bts<String, Cursor> btsVar, TableCreationMode tableCreationMode) {
        super(mVar, btsVar, tableCreationMode);
        this.configuration = mVar;
        this.queryFunction = btsVar;
        this.mode = tableCreationMode == null ? TableCreationMode.CREATE_NOT_EXISTS : tableCreationMode;
    }

    @Override // def.bpk
    public void update() {
        bgl.d(TAG, "update mode=" + this.mode);
        bc bcVar = new bc(this.configuration);
        if (this.mode == TableCreationMode.DROP_CREATE) {
            bcVar.a(this.mode);
            return;
        }
        try {
            Connection connection = bcVar.getConnection();
            try {
                connection.setAutoCommit(false);
                upgrade(connection, bcVar);
                connection.commit();
                if (connection != null) {
                    connection.close();
                }
            } finally {
            }
        } catch (SQLException e) {
            throw new bk(e);
        }
    }

    private void upgrade(Connection connection, bc bcVar) {
        bgl.d(TAG, "upgrade mode=" + bcVar);
        bcVar.a(connection, this.mode, false);
        bts<String, String> aJP = this.configuration.aJP();
        bts<String, String> aJO = this.configuration.aJO();
        ArrayList<a<?, ?>> arrayList = new ArrayList();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator<r<?>> it = this.configuration.aJK().aHm().iterator();
        while (it.hasNext()) {
            r<?> next = it.next();
            if (!next.aHd()) {
                String name = next.getName();
                if (aJO != null) {
                    name = aJO.apply(name);
                }
                bgl.d(TAG, "upgrade tableName=" + name);
                Cursor apply = this.queryFunction.apply("PRAGMA table_info(" + name + ")");
                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                ArrayList arrayList2 = new ArrayList();
                ArrayList arrayList3 = new ArrayList();
                Iterator<a<?, ?>> it2 = next.getAttributes().iterator();
                while (it2.hasNext()) {
                    a<?, ?> next2 = it2.next();
                    if (!next2.aGO() || next2.aGP()) {
                        bts<String, String> btsVar = aJO;
                        Iterator<r<?>> it3 = it;
                        StringBuilder sb = new StringBuilder();
                        Iterator<a<?, ?>> it4 = it2;
                        sb.append("upgrade attribute getName=");
                        sb.append(next2.getName());
                        bgl.d(TAG, sb.toString());
                        if (aJP == null) {
                            linkedHashMap2.put(next2.getName(), next2);
                        } else {
                            linkedHashMap2.put(aJP.apply(next2.getName()), next2);
                        }
                        aJO = btsVar;
                        it = it3;
                        it2 = it4;
                    }
                }
                bts<String, String> btsVar2 = aJO;
                Iterator<r<?>> it5 = it;
                if (apply.getCount() > 0) {
                    int columnIndex = apply.getColumnIndex("name");
                    while (apply.moveToNext()) {
                        String string = apply.getString(columnIndex);
                        StringBuilder sb2 = new StringBuilder();
                        bts<String, String> btsVar3 = aJP;
                        sb2.append("upgrade cursor name=");
                        sb2.append(string);
                        bgl.d(TAG, sb2.toString());
                        if (linkedHashMap2.containsKey(string)) {
                            linkedHashMap2.remove(string);
                            arrayList3.add(string);
                        } else {
                            arrayList2.add(string);
                        }
                        aJP = btsVar3;
                    }
                }
                bts<String, String> btsVar4 = aJP;
                apply.close();
                arrayList.addAll(linkedHashMap2.values());
                if (!arrayList2.isEmpty()) {
                    linkedHashMap.put(name, new TableChange(arrayList3, next.getAttributes()));
                }
                aJO = btsVar2;
                it = it5;
                aJP = btsVar4;
            }
        }
        Collections.sort(arrayList, new Comparator<a>() { // from class: com.mimikko.mimikkoui.schedule_library.utils.db.CustomSchemaUpdater.1
            @Override // java.util.Comparator
            public int compare(a aVar, a aVar2) {
                if (aVar.aGP() && aVar2.aGP()) {
                    return 0;
                }
                return aVar.aGP() ? 1 : -1;
            }
        });
        bgl.d(TAG, "upgrade changeMap=" + linkedHashMap);
        for (String str : linkedHashMap.keySet()) {
            try {
                Statement createStatement = connection.createStatement();
                Throwable th = null;
                try {
                    try {
                        String str2 = "create table tmp as select " + ((TableChange) linkedHashMap.get(str)).oldAttrString() + " from " + str + " where 1 = 1;";
                        bgl.d(TAG, "upgrade sql=" + str2);
                        createStatement.execute(str2);
                        String str3 = "drop table " + str + ";";
                        bgl.d(TAG, "upgrade sql=" + str3);
                        createStatement.execute(str3);
                        String str4 = "alter table tmp rename to " + str + ";";
                        bgl.d(TAG, "upgrade sql=" + str4);
                        createStatement.execute(str4);
                        if (createStatement != null) {
                            createStatement.close();
                        }
                    } catch (Throwable th2) {
                        if (createStatement == null) {
                            throw th2;
                        }
                        if (th == null) {
                            createStatement.close();
                            throw th2;
                        }
                        try {
                            createStatement.close();
                            throw th2;
                        } catch (Throwable th3) {
                            th.addSuppressed(th3);
                            throw th2;
                        }
                    }
                } catch (Throwable th4) {
                    th = th4;
                    throw th;
                }
            } catch (SQLException e) {
                throw new w(e);
            }
        }
        bgl.d(TAG, "upgrade missingAttributes=" + arrayList);
        for (a<?, ?> aVar : arrayList) {
            bcVar.a(connection, (a) aVar, false);
            if (aVar.aGV() && !aVar.aGR()) {
                bcVar.a(connection, aVar, this.mode);
            }
        }
        bcVar.a(connection, this.mode);
    }

    private class TableChange {
        private List<String> oldAttributes = new ArrayList();
        private List<a> attributes = new ArrayList();

        public TableChange(List<String> list, Set<? extends a<?, ?>> set) {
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

        public List<a> getAttributes() {
            return this.attributes;
        }

        public void setAttributes(List<a> list) {
            this.attributes = list;
        }
    }
}
