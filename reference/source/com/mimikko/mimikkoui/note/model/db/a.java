package com.mimikko.mimikkoui.note.model.db;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.util.Log;
import def.chr;
import def.cid;
import def.cie;
import def.cii;
import org.greenrobot.greendao.identityscope.IdentityScopeType;

/* compiled from: DaoMaster.java */
/* loaded from: classes2.dex */
public class a extends chr {
    public static final int Dh = 5;

    public static void a(cid cidVar, boolean z) {
        NoteContentEntityDao.c(cidVar, z);
        NoteEntityDao.c(cidVar, z);
    }

    public static void b(cid cidVar, boolean z) {
        NoteContentEntityDao.d(cidVar, z);
        NoteEntityDao.d(cidVar, z);
    }

    public static com.mimikko.mimikkoui.note.model.db.b I(Context context, String str) {
        return new a(new C0068a(context, str).aYj()).aos();
    }

    public a(SQLiteDatabase sQLiteDatabase) {
        this(new cii(sQLiteDatabase));
    }

    public a(cid cidVar) {
        super(cidVar, 5);
        aW(NoteContentEntityDao.class);
        aW(NoteEntityDao.class);
    }

    @Override // def.chr
    /* renamed from: aor, reason: merged with bridge method [inline-methods] */
    public com.mimikko.mimikkoui.note.model.db.b aos() {
        return new com.mimikko.mimikkoui.note.model.db.b(this.ech, IdentityScopeType.Session, this.ecr);
    }

    @Override // def.chr
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public com.mimikko.mimikkoui.note.model.db.b b(IdentityScopeType identityScopeType) {
        return new com.mimikko.mimikkoui.note.model.db.b(this.ech, identityScopeType, this.ecr);
    }

    /* compiled from: DaoMaster.java */
    public static abstract class b extends cie {
        public b(Context context, String str) {
            super(context, str, 5);
        }

        public b(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory) {
            super(context, str, cursorFactory, 5);
        }

        @Override // def.cie
        public void a(cid cidVar) {
            Log.i("greenDAO", "Creating tables for schema version 5");
            a.a(cidVar, false);
        }
    }

    /* compiled from: DaoMaster.java */
    /* renamed from: com.mimikko.mimikkoui.note.model.db.a$a, reason: collision with other inner class name */
    public static class C0068a extends b {
        public C0068a(Context context, String str) {
            super(context, str);
        }

        public C0068a(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory) {
            super(context, str, cursorFactory);
        }

        @Override // def.cie
        public void a(cid cidVar, int i, int i2) {
            Log.i("greenDAO", "Upgrading schema from version " + i + " to " + i2 + " by dropping all tables");
            a.b(cidVar, true);
            a(cidVar);
        }
    }
}
