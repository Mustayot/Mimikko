package com.mimikko.mimikkoui.note.model.db;

import android.database.Cursor;
import android.database.sqlite.SQLiteStatement;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.mimikko.mimikkoui.note.model.entity.NoteContentEntity;
import def.chq;
import def.chy;
import def.cid;
import def.cif;
import def.cik;

/* loaded from: classes2.dex */
public class NoteContentEntityDao extends chq<NoteContentEntity, Long> {
    public static final String TABLENAME = "note_content";

    public static class Properties {
        public static final chy czC = new chy(0, Long.class, "id", true, FileDownloadModel.ID);
        public static final chy czD = new chy(1, String.class, "content", false, "content");
    }

    @Override // def.chq
    protected final boolean aov() {
        return true;
    }

    public NoteContentEntityDao(cik cikVar) {
        super(cikVar);
    }

    public NoteContentEntityDao(cik cikVar, b bVar) {
        super(cikVar, bVar);
    }

    public static void c(cid cidVar, boolean z) {
        cidVar.execSQL("CREATE TABLE " + (z ? "IF NOT EXISTS " : "") + "\"note_content\" (\"_id\" INTEGER PRIMARY KEY AUTOINCREMENT ,\"content\" TEXT);");
    }

    public static void d(cid cidVar, boolean z) {
        StringBuilder sb = new StringBuilder();
        sb.append("DROP TABLE ");
        sb.append(z ? "IF EXISTS " : "");
        sb.append("\"note_content\"");
        cidVar.execSQL(sb.toString());
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.chq
    public final void a(cif cifVar, NoteContentEntity noteContentEntity) {
        cifVar.clearBindings();
        Long id = noteContentEntity.getId();
        if (id != null) {
            cifVar.bindLong(1, id.longValue());
        }
        String content = noteContentEntity.getContent();
        if (content != null) {
            cifVar.bindString(2, content);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.chq
    public final void a(SQLiteStatement sQLiteStatement, NoteContentEntity noteContentEntity) {
        sQLiteStatement.clearBindings();
        Long id = noteContentEntity.getId();
        if (id != null) {
            sQLiteStatement.bindLong(1, id.longValue());
        }
        String content = noteContentEntity.getContent();
        if (content != null) {
            sQLiteStatement.bindString(2, content);
        }
    }

    @Override // def.chq
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public Long c(Cursor cursor, int i) {
        int i2 = i + 0;
        if (cursor.isNull(i2)) {
            return null;
        }
        return Long.valueOf(cursor.getLong(i2));
    }

    @Override // def.chq
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public NoteContentEntity d(Cursor cursor, int i) {
        int i2 = i + 0;
        int i3 = i + 1;
        return new NoteContentEntity(cursor.isNull(i2) ? null : Long.valueOf(cursor.getLong(i2)), cursor.isNull(i3) ? null : cursor.getString(i3));
    }

    @Override // def.chq
    public void a(Cursor cursor, NoteContentEntity noteContentEntity, int i) {
        int i2 = i + 0;
        noteContentEntity.setId(cursor.isNull(i2) ? null : Long.valueOf(cursor.getLong(i2)));
        int i3 = i + 1;
        noteContentEntity.setContent(cursor.isNull(i3) ? null : cursor.getString(i3));
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.chq
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Long b(NoteContentEntity noteContentEntity, long j) {
        noteContentEntity.setId(j);
        return Long.valueOf(j);
    }

    @Override // def.chq
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public Long aL(NoteContentEntity noteContentEntity) {
        if (noteContentEntity != null) {
            return noteContentEntity.getId();
        }
        return null;
    }

    @Override // def.chq
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public boolean aK(NoteContentEntity noteContentEntity) {
        return noteContentEntity.getId() != null;
    }
}
