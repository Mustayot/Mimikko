package com.mimikko.mimikkoui.note.model.db;

import com.mimikko.mimikkoui.note.model.entity.NoteContentEntity;
import com.mimikko.mimikkoui.note.model.entity.NoteEntity;
import def.chq;
import def.chs;
import def.cid;
import def.cik;
import java.util.Map;
import org.greenrobot.greendao.identityscope.IdentityScopeType;

/* compiled from: DaoSession.java */
/* loaded from: classes2.dex */
public class b extends chs {
    private final NoteContentEntityDao czA;
    private final NoteEntityDao czB;
    private final cik czy;
    private final cik czz;

    public b(cid cidVar, IdentityScopeType identityScopeType, Map<Class<? extends chq<?, ?>>, cik> map) {
        super(cidVar);
        this.czy = map.get(NoteContentEntityDao.class).clone();
        this.czy.c(identityScopeType);
        this.czz = map.get(NoteEntityDao.class).clone();
        this.czz.c(identityScopeType);
        this.czA = new NoteContentEntityDao(this.czy, this);
        this.czB = new NoteEntityDao(this.czz, this);
        a(NoteContentEntity.class, this.czA);
        a(NoteEntity.class, this.czB);
    }

    public void clear() {
        this.czy.aYr();
        this.czz.aYr();
    }

    public NoteContentEntityDao aot() {
        return this.czA;
    }

    public NoteEntityDao aou() {
        return this.czB;
    }
}
