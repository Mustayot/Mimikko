package com.mimikko.mimikkoui.note.model.db;

import android.database.Cursor;
import android.database.sqlite.SQLiteStatement;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.mimikko.mimikkoui.note.model.entity.NoteEntity;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.chq;
import def.chy;
import def.cid;
import def.cif;
import def.cik;

/* loaded from: classes2.dex */
public class NoteEntityDao extends chq<NoteEntity, Long> {
    public static final String TABLENAME = "note";

    public static class Properties {
        public static final chy czC = new chy(0, Long.class, "id", true, FileDownloadModel.ID);
        public static final chy czE = new chy(1, String.class, "title", false, "title");
        public static final chy czF = new chy(2, Long.TYPE, "createTime", false, "createTime");
        public static final chy czG = new chy(3, Long.TYPE, "updateTime", false, "updateTime");
        public static final chy czH = new chy(4, Integer.TYPE, "type", false, "type");
        public static final chy czI = new chy(5, Long.TYPE, "parentId", false, "parentId");
        public static final chy czJ = new chy(6, String.class, FileDownloadModel.bzY, false, FileDownloadModel.bzY);
        public static final chy czK = new chy(7, Integer.TYPE, "childNum", false, "childNum");
        public static final chy czL = new chy(8, Long.TYPE, "contentId", false, "contentId");
        public static final chy czM = new chy(9, String.class, "letterId", false, "letterId");
        public static final chy czN = new chy(10, Integer.TYPE, "cate", false, "cate");
        public static final chy czO = new chy(11, Boolean.TYPE, "deleted", false, "deleted");
        public static final chy czP = new chy(12, Boolean.TYPE, "locked", false, "locked");
        public static final chy czQ = new chy(13, Integer.TYPE, "flag", false, "flag");
        public static final chy czR = new chy(14, String.class, CommonNetImpl.TAG, false, CommonNetImpl.TAG);
    }

    @Override // def.chq
    protected final boolean aov() {
        return true;
    }

    public NoteEntityDao(cik cikVar) {
        super(cikVar);
    }

    public NoteEntityDao(cik cikVar, b bVar) {
        super(cikVar, bVar);
    }

    public static void c(cid cidVar, boolean z) {
        cidVar.execSQL("CREATE TABLE " + (z ? "IF NOT EXISTS " : "") + "\"note\" (\"_id\" INTEGER PRIMARY KEY AUTOINCREMENT UNIQUE ,\"title\" TEXT,\"createTime\" INTEGER NOT NULL ,\"updateTime\" INTEGER NOT NULL ,\"type\" INTEGER NOT NULL ,\"parentId\" INTEGER NOT NULL ,\"path\" TEXT,\"childNum\" INTEGER NOT NULL ,\"contentId\" INTEGER NOT NULL ,\"letterId\" TEXT,\"cate\" INTEGER NOT NULL ,\"deleted\" INTEGER NOT NULL ,\"locked\" INTEGER NOT NULL ,\"flag\" INTEGER NOT NULL ,\"tag\" TEXT);");
    }

    public static void d(cid cidVar, boolean z) {
        StringBuilder sb = new StringBuilder();
        sb.append("DROP TABLE ");
        sb.append(z ? "IF EXISTS " : "");
        sb.append("\"note\"");
        cidVar.execSQL(sb.toString());
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.chq
    public final void a(cif cifVar, NoteEntity noteEntity) {
        cifVar.clearBindings();
        Long id = noteEntity.getId();
        if (id != null) {
            cifVar.bindLong(1, id.longValue());
        }
        String title = noteEntity.getTitle();
        if (title != null) {
            cifVar.bindString(2, title);
        }
        cifVar.bindLong(3, noteEntity.getCreateTime());
        cifVar.bindLong(4, noteEntity.getUpdateTime());
        cifVar.bindLong(5, noteEntity.getType());
        cifVar.bindLong(6, noteEntity.getParentId());
        String path = noteEntity.getPath();
        if (path != null) {
            cifVar.bindString(7, path);
        }
        cifVar.bindLong(8, noteEntity.getChildNum());
        cifVar.bindLong(9, noteEntity.getContentId());
        String letterId = noteEntity.getLetterId();
        if (letterId != null) {
            cifVar.bindString(10, letterId);
        }
        cifVar.bindLong(11, noteEntity.getCate());
        cifVar.bindLong(12, noteEntity.getDeleted() ? 1L : 0L);
        cifVar.bindLong(13, noteEntity.getLocked() ? 1L : 0L);
        cifVar.bindLong(14, noteEntity.getFlag());
        String tag = noteEntity.getTag();
        if (tag != null) {
            cifVar.bindString(15, tag);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.chq
    public final void a(SQLiteStatement sQLiteStatement, NoteEntity noteEntity) {
        sQLiteStatement.clearBindings();
        Long id = noteEntity.getId();
        if (id != null) {
            sQLiteStatement.bindLong(1, id.longValue());
        }
        String title = noteEntity.getTitle();
        if (title != null) {
            sQLiteStatement.bindString(2, title);
        }
        sQLiteStatement.bindLong(3, noteEntity.getCreateTime());
        sQLiteStatement.bindLong(4, noteEntity.getUpdateTime());
        sQLiteStatement.bindLong(5, noteEntity.getType());
        sQLiteStatement.bindLong(6, noteEntity.getParentId());
        String path = noteEntity.getPath();
        if (path != null) {
            sQLiteStatement.bindString(7, path);
        }
        sQLiteStatement.bindLong(8, noteEntity.getChildNum());
        sQLiteStatement.bindLong(9, noteEntity.getContentId());
        String letterId = noteEntity.getLetterId();
        if (letterId != null) {
            sQLiteStatement.bindString(10, letterId);
        }
        sQLiteStatement.bindLong(11, noteEntity.getCate());
        sQLiteStatement.bindLong(12, noteEntity.getDeleted() ? 1L : 0L);
        sQLiteStatement.bindLong(13, noteEntity.getLocked() ? 1L : 0L);
        sQLiteStatement.bindLong(14, noteEntity.getFlag());
        String tag = noteEntity.getTag();
        if (tag != null) {
            sQLiteStatement.bindString(15, tag);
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
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public NoteEntity d(Cursor cursor, int i) {
        int i2 = i + 0;
        int i3 = i + 1;
        int i4 = i + 6;
        int i5 = i + 9;
        int i6 = i + 14;
        return new NoteEntity(cursor.isNull(i2) ? null : Long.valueOf(cursor.getLong(i2)), cursor.isNull(i3) ? null : cursor.getString(i3), cursor.getLong(i + 2), cursor.getLong(i + 3), cursor.getInt(i + 4), cursor.getLong(i + 5), cursor.isNull(i4) ? null : cursor.getString(i4), cursor.getInt(i + 7), cursor.getLong(i + 8), cursor.isNull(i5) ? null : cursor.getString(i5), cursor.getInt(i + 10), cursor.getShort(i + 11) != 0, cursor.getShort(i + 12) != 0, cursor.getInt(i + 13), cursor.isNull(i6) ? null : cursor.getString(i6));
    }

    @Override // def.chq
    public void a(Cursor cursor, NoteEntity noteEntity, int i) {
        int i2 = i + 0;
        noteEntity.setId(cursor.isNull(i2) ? null : Long.valueOf(cursor.getLong(i2)));
        int i3 = i + 1;
        noteEntity.setTitle(cursor.isNull(i3) ? null : cursor.getString(i3));
        noteEntity.setCreateTime(cursor.getLong(i + 2));
        noteEntity.setUpdateTime(cursor.getLong(i + 3));
        noteEntity.setType(cursor.getInt(i + 4));
        noteEntity.setParentId(cursor.getLong(i + 5));
        int i4 = i + 6;
        noteEntity.setPath(cursor.isNull(i4) ? null : cursor.getString(i4));
        noteEntity.setChildNum(cursor.getInt(i + 7));
        noteEntity.setContentId(cursor.getLong(i + 8));
        int i5 = i + 9;
        noteEntity.setLetterId(cursor.isNull(i5) ? null : cursor.getString(i5));
        noteEntity.setCate(cursor.getInt(i + 10));
        noteEntity.setDeleted(cursor.getShort(i + 11) != 0);
        noteEntity.setLocked(cursor.getShort(i + 12) != 0);
        noteEntity.setFlag(cursor.getInt(i + 13));
        int i6 = i + 14;
        noteEntity.setTag(cursor.isNull(i6) ? null : cursor.getString(i6));
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.chq
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Long b(NoteEntity noteEntity, long j) {
        noteEntity.setId(Long.valueOf(j));
        return Long.valueOf(j);
    }

    @Override // def.chq
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public Long aL(NoteEntity noteEntity) {
        if (noteEntity != null) {
            return noteEntity.getId();
        }
        return null;
    }

    @Override // def.chq
    /* renamed from: f, reason: merged with bridge method [inline-methods] */
    public boolean aK(NoteEntity noteEntity) {
        return noteEntity.getId() != null;
    }
}
