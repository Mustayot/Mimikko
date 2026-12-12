package io.requery.sql;

import def.bsn;
import def.bta;
import def.btt;
import io.requery.ReferentialAction;
import io.requery.sql.av;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.sql.DataSource;

/* compiled from: SchemaModifier.java */
/* loaded from: classes2.dex */
public class bc implements p {
    private final m configuration;
    private final p dHN;
    private final k dIp;
    private av.b dIu;
    private ak mapping;
    private final io.requery.meta.f model;
    private aq platform;

    public bc(DataSource dataSource, io.requery.meta.f fVar) {
        this(new n(dataSource, fVar).aJY());
    }

    public bc(m mVar) {
        this.configuration = mVar;
        this.dHN = mVar.aJG();
        this.platform = mVar.aJL();
        this.model = (io.requery.meta.f) io.requery.util.i.cO(mVar.aJK());
        this.mapping = mVar.aJJ();
        this.dIp = new k(mVar.aJR());
        if (mVar.aJV()) {
            this.dIp.a(new ai());
        }
    }

    @Override // io.requery.sql.p
    public synchronized Connection getConnection() throws SQLException {
        Connection connection;
        connection = this.dHN.getConnection();
        if (this.platform == null) {
            this.platform = new bsn(connection);
        }
        if (this.mapping == null) {
            this.mapping = new ae(this.platform);
        }
        return connection;
    }

    private av aKP() {
        if (this.dIu == null) {
            try {
                Connection connection = getConnection();
                Throwable th = null;
                try {
                    this.dIu = new av.b(connection.getMetaData().getIdentifierQuoteString(), true, this.configuration.aJO(), this.configuration.aJP(), this.configuration.aJM(), this.configuration.aJN());
                    if (connection != null) {
                        connection.close();
                    }
                } finally {
                }
            } catch (SQLException e) {
                throw new io.requery.w(e);
            }
        }
        return new av(this.dIu);
    }

    public void a(TableCreationMode tableCreationMode) {
        try {
            Connection connection = getConnection();
            try {
                connection.setAutoCommit(false);
                a(connection, tableCreationMode, true);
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

    public void a(Connection connection, TableCreationMode tableCreationMode, boolean z) {
        ArrayList<io.requery.meta.r<?>> aKR = aKR();
        try {
            Statement createStatement = connection.createStatement();
            try {
                if (tableCreationMode == TableCreationMode.DROP_CREATE) {
                    ArrayList<io.requery.meta.r<?>> aKR2 = aKR();
                    Collections.reverse(aKR2);
                    a(createStatement, aKR2);
                }
                Iterator<io.requery.meta.r<?>> it = aKR.iterator();
                while (it.hasNext()) {
                    String a = a(it.next(), tableCreationMode);
                    this.dIp.a(createStatement, a, null);
                    createStatement.execute(a);
                    this.dIp.a(createStatement, 0);
                }
                if (z) {
                    Iterator<io.requery.meta.r<?>> it2 = aKR.iterator();
                    while (it2.hasNext()) {
                        a(connection, tableCreationMode, it2.next());
                    }
                }
                if (createStatement != null) {
                    createStatement.close();
                }
            } finally {
            }
        } catch (SQLException e) {
            throw new bk(e);
        }
    }

    public void a(Connection connection, TableCreationMode tableCreationMode) {
        Iterator<io.requery.meta.r<?>> it = aKR().iterator();
        while (it.hasNext()) {
            a(connection, tableCreationMode, it.next());
        }
    }

    public String b(TableCreationMode tableCreationMode) {
        ArrayList<io.requery.meta.r<?>> aKR = aKR();
        StringBuilder sb = new StringBuilder();
        Iterator<io.requery.meta.r<?>> it = aKR.iterator();
        while (it.hasNext()) {
            sb.append(a(it.next(), tableCreationMode));
            sb.append(";\n");
        }
        return sb.toString();
    }

    /* JADX WARN: Removed duplicated region for block: B:24:0x0029  */
    /* JADX WARN: Removed duplicated region for block: B:34:? A[Catch: all -> 0x0038, Throwable -> 0x003a, Merged into TryCatch #5 {all -> 0x0038, blocks: (B:6:0x0005, B:10:0x0015, B:28:0x002b, B:25:0x0034, B:32:0x0030, B:26:0x0037, B:38:0x003b), top: B:4:0x0005, outer: #2 }, SYNTHETIC, TRY_LEAVE] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void aKQ() {
        Throwable th;
        try {
            Connection connection = getConnection();
            try {
                Statement createStatement = connection.createStatement();
                try {
                    ArrayList<io.requery.meta.r<?>> aKR = aKR();
                    Collections.reverse(aKR);
                    a(createStatement, aKR);
                    if (createStatement != null) {
                        createStatement.close();
                    }
                    if (connection != null) {
                        connection.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    th = null;
                    if (createStatement != null) {
                    }
                }
            } finally {
            }
        } catch (SQLException e) {
            throw new bk(e);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0026  */
    /* JADX WARN: Removed duplicated region for block: B:33:? A[Catch: all -> 0x0035, Throwable -> 0x0037, SYNTHETIC, TRY_LEAVE, TryCatch #7 {, blocks: (B:5:0x0005, B:9:0x0012, B:24:0x0031, B:31:0x002d, B:25:0x0034), top: B:4:0x0005, outer: #4 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void e(io.requery.meta.r<?> rVar) {
        Throwable th;
        try {
            Connection connection = getConnection();
            try {
                Statement createStatement = connection.createStatement();
                try {
                    a(createStatement, Collections.singletonList(rVar));
                    if (createStatement != null) {
                        createStatement.close();
                    }
                    if (connection != null) {
                        connection.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    th = null;
                    if (createStatement != null) {
                    }
                }
            } finally {
            }
        } catch (SQLException e) {
            throw new bk(e);
        }
    }

    private void a(Statement statement, List<io.requery.meta.r<?>> list) throws SQLException {
        for (io.requery.meta.r<?> rVar : list) {
            av aKP = aKP();
            aKP.a(Keyword.DROP, Keyword.TABLE);
            if (this.platform.aKz()) {
                aKP.a(Keyword.IF, Keyword.EXISTS);
            }
            aKP.cL(rVar.getName());
            try {
                String avVar = aKP.toString();
                this.dIp.a(statement, avVar, null);
                statement.execute(avVar);
                this.dIp.a(statement, 0);
            } catch (SQLException e) {
                if (this.platform.aKz()) {
                    throw e;
                }
            }
        }
    }

    public <T> void s(io.requery.meta.a<T, ?> aVar) {
        try {
            Connection connection = getConnection();
            Throwable th = null;
            try {
                a(connection, aVar);
                if (connection != null) {
                    connection.close();
                }
            } finally {
            }
        } catch (SQLException e) {
            throw new bk(e);
        }
    }

    public <T> void a(Connection connection, io.requery.meta.a<T, ?> aVar) {
        a(connection, (io.requery.meta.a) aVar, true);
    }

    public <T> void a(Connection connection, io.requery.meta.a<T, ?> aVar, boolean z) {
        io.requery.meta.r<T> aGw = aVar.aGw();
        av aKP = aKP();
        aKP.a(Keyword.ALTER, Keyword.TABLE).cL(aGw.getName());
        if (aVar.aGP()) {
            if (this.platform.aKy()) {
                aKP.a(Keyword.ADD, Keyword.COLUMN);
                c(aKP, aVar);
                a(connection, aKP);
                aKP = aKP();
                aKP.a(Keyword.ALTER, Keyword.TABLE).cL(aGw.getName()).a(Keyword.ADD);
                a(aKP, aVar, false, false);
            } else {
                aKP = aKP();
                aKP.a(Keyword.ALTER, Keyword.TABLE).cL(aGw.getName()).a(Keyword.ADD);
                a(aKP, aVar, false, true);
            }
        } else {
            aKP.a(Keyword.ADD, Keyword.COLUMN);
            a(aKP, (io.requery.meta.a<?, ?>) aVar, z);
        }
        a(connection, aKP);
    }

    public <T> void t(io.requery.meta.a<T, ?> aVar) {
        io.requery.meta.r<T> aGw = aVar.aGw();
        aVar.aGP();
        av aKP = aKP();
        aKP.a(Keyword.ALTER, Keyword.TABLE).cL(aGw.getName()).a(Keyword.DROP, Keyword.COLUMN).r(aVar);
        try {
            Connection connection = getConnection();
            try {
                a(connection, aKP);
                if (connection != null) {
                    connection.close();
                }
            } finally {
            }
        } catch (SQLException e) {
            throw new bk(e);
        }
    }

    private void a(Connection connection, av avVar) {
        try {
            Statement createStatement = connection.createStatement();
            Throwable th = null;
            try {
                try {
                    String avVar2 = avVar.toString();
                    this.dIp.a(createStatement, avVar2, null);
                    createStatement.execute(avVar2);
                    this.dIp.a(createStatement, 0);
                    if (createStatement != null) {
                        createStatement.close();
                    }
                } catch (Throwable th2) {
                    th = th2;
                    throw th;
                }
            } finally {
            }
        } catch (SQLException e) {
            throw new io.requery.w(e);
        }
    }

    private ArrayList<io.requery.meta.r<?>> aKR() {
        ArrayDeque arrayDeque = new ArrayDeque(this.model.aHm());
        ArrayList<io.requery.meta.r<?>> arrayList = new ArrayList<>();
        while (!arrayDeque.isEmpty()) {
            io.requery.meta.r<?> rVar = (io.requery.meta.r) arrayDeque.poll();
            if (!rVar.aHd()) {
                Set<io.requery.meta.r<?>> f = f(rVar);
                for (io.requery.meta.r<?> rVar2 : f) {
                    if (f(rVar2).contains(rVar)) {
                        throw new h("circular reference detected between " + rVar.getName() + " and " + rVar2.getName());
                    }
                }
                if (f.isEmpty() || arrayList.containsAll(f)) {
                    arrayList.add(rVar);
                    arrayDeque.remove(rVar);
                } else {
                    arrayDeque.offer(rVar);
                }
            }
        }
        return arrayList;
    }

    private Set<io.requery.meta.r<?>> f(io.requery.meta.r<?> rVar) {
        Class<?> aGM;
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (io.requery.meta.a<?, ?> aVar : rVar.getAttributes()) {
            if (aVar.aGP()) {
                if (aVar.aGM() == null) {
                    aGM = aVar.aGr();
                } else {
                    aGM = aVar.aGM();
                }
                if (aGM != null) {
                    for (io.requery.meta.r<?> rVar2 : this.model.aHm()) {
                        if (rVar != rVar2 && aGM.isAssignableFrom(rVar2.aGr())) {
                            linkedHashSet.add(rVar2);
                        }
                    }
                }
            }
        }
        return Collections.unmodifiableSet(linkedHashSet);
    }

    public <T> String a(io.requery.meta.r<T> rVar, TableCreationMode tableCreationMode) {
        Object name = rVar.getName();
        av aKP = aKP();
        aKP.a(Keyword.CREATE);
        if (rVar.aHk() != null) {
            for (Object obj : rVar.aHk()) {
                aKP.e(obj, true);
            }
        }
        aKP.a(Keyword.TABLE);
        if (tableCreationMode == TableCreationMode.CREATE_NOT_EXISTS) {
            aKP.a(Keyword.IF, Keyword.NOT, Keyword.EXISTS);
        }
        aKP.cL(name);
        aKP.aKK();
        btt<io.requery.meta.a> bttVar = new btt<io.requery.meta.a>() { // from class: io.requery.sql.bc.1
            @Override // def.btt
            /* renamed from: p, reason: merged with bridge method [inline-methods] */
            public boolean test(io.requery.meta.a aVar) {
                if (!aVar.aGW() || bc.this.platform.aKI().aKV()) {
                    return bc.this.platform.aKx() ? (aVar.aGP() || aVar.aGO()) ? false : true : aVar.aGP() || !aVar.aGO();
                }
                return false;
            }
        };
        Set<io.requery.meta.a<T, ?>> attributes = rVar.getAttributes();
        int i = 0;
        for (io.requery.meta.a<T, ?> aVar : attributes) {
            if (bttVar.test(aVar)) {
                if (i > 0) {
                    aKP.aKN();
                }
                c(aKP, aVar);
                i++;
            }
        }
        for (io.requery.meta.a<T, ?> aVar2 : attributes) {
            if (aVar2.aGP()) {
                if (i > 0) {
                    aKP.aKN();
                }
                a(aKP, aVar2, true, false);
                i++;
            }
        }
        if (rVar.aHe().size() > 1) {
            if (i > 0) {
                aKP.aKN();
            }
            aKP.a(Keyword.PRIMARY, Keyword.KEY);
            aKP.aKK();
            aKP.a(rVar.aHe(), new av.a<io.requery.meta.a<T, ?>>() { // from class: io.requery.sql.bc.2
                @Override // io.requery.sql.av.a
                /* renamed from: b, reason: merged with bridge method [inline-methods] */
                public void a(av avVar, io.requery.meta.a<T, ?> aVar3) {
                    avVar.r(aVar3);
                }
            });
            aKP.aKL();
        }
        aKP.aKL();
        return aKP.toString();
    }

    private void a(av avVar, io.requery.meta.a<?, ?> aVar, boolean z, boolean z2) {
        io.requery.meta.a<?, ?> aVar2;
        io.requery.meta.r ap = this.model.ap(aVar.aGM() != null ? aVar.aGM() : aVar.aGr());
        if (aVar.aGL() != null) {
            aVar2 = aVar.aGL().get();
        } else {
            aVar2 = (io.requery.meta.a) ap.aHe().iterator().next();
        }
        if (!z2 && (!this.platform.aKx() || !z)) {
            avVar.a(Keyword.FOREIGN, Keyword.KEY).aKK().r(aVar).aKL().aKM();
        } else {
            avVar.r(aVar);
            z q = aVar2 != null ? this.mapping.q(aVar2) : null;
            if (q == null) {
                q = new bta(Integer.TYPE);
            }
            avVar.cN(q.aJC());
        }
        avVar.a(Keyword.REFERENCES);
        avVar.cL(ap.getName());
        if (aVar2 != null) {
            avVar.aKK().r(aVar2).aKL().aKM();
        }
        if (aVar.aGz() != null) {
            avVar.a(Keyword.ON, Keyword.DELETE);
            a(avVar, aVar.aGz());
        }
        if (this.platform.aKC() && aVar2 != null && !aVar2.aGQ() && aVar.aGN() != null) {
            avVar.a(Keyword.ON, Keyword.UPDATE);
            a(avVar, aVar.aGN());
        }
        if (this.platform.aKx()) {
            if (!aVar.aGU()) {
                avVar.a(Keyword.NOT, Keyword.NULL);
            }
            if (aVar.aGV()) {
                avVar.a(Keyword.UNIQUE);
            }
        }
    }

    private void a(av avVar, ReferentialAction referentialAction) {
        switch (referentialAction) {
            case CASCADE:
                avVar.a(Keyword.CASCADE);
                break;
            case NO_ACTION:
                avVar.a(Keyword.NO, Keyword.ACTION);
                break;
            case RESTRICT:
                avVar.a(Keyword.RESTRICT);
                break;
            case SET_DEFAULT:
                avVar.a(Keyword.SET, Keyword.DEFAULT);
                break;
            case SET_NULL:
                avVar.a(Keyword.SET, Keyword.NULL);
                break;
        }
    }

    private void c(av avVar, io.requery.meta.a<?, ?> aVar) {
        a(avVar, aVar, true);
    }

    private void a(av avVar, io.requery.meta.a<?, ?> aVar, boolean z) {
        avVar.r(aVar);
        z q = this.mapping.q(aVar);
        aa aKE = this.platform.aKE();
        if (!aVar.aGQ() || !aKE.aJx()) {
            Object aJC = q.aJC();
            io.requery.d<?, ?> aGv = aVar.aGv();
            if (aGv == null && (this.mapping instanceof ae)) {
                aGv = ((ae) this.mapping).aB(aVar.aGr());
            }
            boolean z2 = q.aJA() || !(aGv == null || aGv.getPersistedSize() == null);
            if (aVar.aGy() != null && aVar.aGy().length() > 0) {
                avVar.cM(aVar.aGy());
            } else if (z2) {
                int aGD = aVar.aGD();
                if (aGD == null && aGv != null) {
                    aGD = aGv.getPersistedSize();
                }
                if (aGD == null) {
                    aGD = q.aJB();
                }
                if (aGD == null) {
                    aGD = 255;
                }
                avVar.cM(aJC).aKK().cM(aGD).aKL();
            } else {
                avVar.cM(aJC);
            }
            avVar.aKM();
        }
        String aJD = q.aJD();
        if (aJD != null) {
            avVar.cM(aJD).aKM();
        }
        if (aVar.aGS() && !aVar.aGP()) {
            if (aVar.aGQ() && !aKE.aJy()) {
                aKE.a(avVar, aVar);
                avVar.aKM();
            }
            if (aVar.aGw().aHe().size() == 1) {
                avVar.a(Keyword.PRIMARY, Keyword.KEY);
            }
            if (aVar.aGQ() && aKE.aJy()) {
                aKE.a(avVar, aVar);
                avVar.aKM();
            }
        } else if (aVar.aGQ()) {
            aKE.a(avVar, aVar);
            avVar.aKM();
        }
        if (aVar.aGs() != null && aVar.aGs().length() > 0) {
            avVar.a(Keyword.COLLATE);
            avVar.cM(aVar.aGs());
            avVar.aKM();
        }
        if (aVar.aGx() != null && aVar.aGx().length() > 0) {
            avVar.a(Keyword.DEFAULT);
            avVar.cM(aVar.aGx());
            avVar.aKM();
        }
        if (!aVar.aGU()) {
            avVar.a(Keyword.NOT, Keyword.NULL);
        }
        if (z && aVar.aGV()) {
            avVar.a(Keyword.UNIQUE);
        }
    }

    public void a(Connection connection, io.requery.meta.a<?, ?> aVar, TableCreationMode tableCreationMode) {
        av aKP = aKP();
        a(aKP, aVar.getName() + "_index", Collections.singleton(aVar), aVar.aGw(), tableCreationMode);
        a(connection, aKP);
    }

    private <T> void a(Connection connection, TableCreationMode tableCreationMode, io.requery.meta.r<T> rVar) {
        Set<io.requery.meta.a<T, ?>> attributes = rVar.getAttributes();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (io.requery.meta.a<T, ?> aVar : attributes) {
            if (aVar.aGR()) {
                for (String str : new LinkedHashSet(aVar.aGB())) {
                    if (str.isEmpty()) {
                        str = aVar.getName() + "_index";
                    }
                    Set set = (Set) linkedHashMap.get(str);
                    if (set == null) {
                        set = new LinkedHashSet();
                        linkedHashMap.put(str, set);
                    }
                    set.add(aVar);
                }
            }
        }
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            av aKP = aKP();
            a(aKP, (String) entry.getKey(), (Set) entry.getValue(), rVar, tableCreationMode);
            a(connection, aKP);
        }
    }

    private void a(av avVar, String str, Set<? extends io.requery.meta.a<?, ?>> set, io.requery.meta.r<?> rVar, TableCreationMode tableCreationMode) {
        avVar.a(Keyword.CREATE);
        if ((set.size() >= 1 && set.iterator().next().aGV()) || (rVar.aHl() != null && Arrays.asList(rVar.aHl()).contains(str))) {
            avVar.a(Keyword.UNIQUE);
        }
        avVar.a(Keyword.INDEX);
        if (tableCreationMode == TableCreationMode.CREATE_NOT_EXISTS) {
            avVar.a(Keyword.IF, Keyword.NOT, Keyword.EXISTS);
        }
        avVar.cM(str).aKM().a(Keyword.ON).cL(rVar.getName()).aKK().a(set, new av.a<io.requery.meta.a>() { // from class: io.requery.sql.bc.3
            @Override // io.requery.sql.av.a
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public void a(av avVar2, io.requery.meta.a aVar) {
                avVar2.r(aVar);
            }
        }).aKL();
    }
}
