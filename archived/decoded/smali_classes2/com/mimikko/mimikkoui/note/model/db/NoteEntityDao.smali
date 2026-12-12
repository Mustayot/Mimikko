.class public Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;
.super Ldef/chq;
.source "NoteEntityDao.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao$Properties;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/chq<",
        "Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# static fields
.field public static final TABLENAME:Ljava/lang/String; = "note"


# direct methods
.method public constructor <init>(Ldef/cik;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Ldef/chq;-><init>(Ldef/cik;)V

    return-void
.end method

.method public constructor <init>(Ldef/cik;Lcom/mimikko/mimikkoui/note/model/db/b;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Ldef/chq;-><init>(Ldef/cik;Ldef/chs;)V

    return-void
.end method

.method public static c(Ldef/cid;Z)V
    .locals 2

    if-eqz p1, :cond_0

    const-string p1, "IF NOT EXISTS "

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 56
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CREATE TABLE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"note\" (\"_id\" INTEGER PRIMARY KEY AUTOINCREMENT UNIQUE ,\"title\" TEXT,\"createTime\" INTEGER NOT NULL ,\"updateTime\" INTEGER NOT NULL ,\"type\" INTEGER NOT NULL ,\"parentId\" INTEGER NOT NULL ,\"path\" TEXT,\"childNum\" INTEGER NOT NULL ,\"contentId\" INTEGER NOT NULL ,\"letterId\" TEXT,\"cate\" INTEGER NOT NULL ,\"deleted\" INTEGER NOT NULL ,\"locked\" INTEGER NOT NULL ,\"flag\" INTEGER NOT NULL ,\"tag\" TEXT);"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ldef/cid;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public static d(Ldef/cid;Z)V
    .locals 2

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DROP TABLE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    const-string p1, "IF EXISTS "

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"note\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 77
    invoke-interface {p0, p1}, Ldef/cid;->execSQL(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/database/Cursor;I)Ljava/lang/Long;
    .locals 1

    add-int/lit8 p2, p2, 0x0

    .line 162
    invoke-interface {p1, p2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method protected final a(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;J)Ljava/lang/Long;
    .locals 1

    .line 208
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setId(Ljava/lang/Long;)V

    .line 209
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/database/Cursor;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;I)V
    .locals 4

    add-int/lit8 v0, p3, 0x0

    .line 189
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v0, v2

    goto :goto_0

    :cond_0
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    :goto_0
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setId(Ljava/lang/Long;)V

    add-int/lit8 v0, p3, 0x1

    .line 190
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v0, v2

    goto :goto_1

    :cond_1
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setTitle(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x2

    .line 191
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setCreateTime(J)V

    add-int/lit8 v0, p3, 0x3

    .line 192
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setUpdateTime(J)V

    add-int/lit8 v0, p3, 0x4

    .line 193
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setType(I)V

    add-int/lit8 v0, p3, 0x5

    .line 194
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setParentId(J)V

    add-int/lit8 v0, p3, 0x6

    .line 195
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v0, v2

    goto :goto_2

    :cond_2
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setPath(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x7

    .line 196
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setChildNum(I)V

    add-int/lit8 v0, p3, 0x8

    .line 197
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setContentId(J)V

    add-int/lit8 v0, p3, 0x9

    .line 198
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-eqz v1, :cond_3

    move-object v0, v2

    goto :goto_3

    :cond_3
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setLetterId(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0xa

    .line 199
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setCate(I)V

    add-int/lit8 v0, p3, 0xb

    .line 200
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getShort(I)S

    move-result v0

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setDeleted(Z)V

    add-int/lit8 v0, p3, 0xc

    .line 201
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getShort(I)S

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    :goto_5
    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setLocked(Z)V

    add-int/lit8 v0, p3, 0xd

    .line 202
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setFlag(I)V

    add-int/lit8 p3, p3, 0xe

    .line 203
    invoke-interface {p1, p3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_6

    :cond_6
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_6
    invoke-virtual {p2, v2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->setTag(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Landroid/database/Cursor;Ljava/lang/Object;I)V
    .locals 0

    .line 18
    check-cast p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->a(Landroid/database/Cursor;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;I)V

    return-void
.end method

.method protected final a(Landroid/database/sqlite/SQLiteStatement;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 8

    .line 122
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 124
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 126
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 129
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    .line 131
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_1
    const/4 v0, 0x3

    .line 133
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getCreateTime()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x4

    .line 134
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getUpdateTime()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x5

    .line 135
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getType()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x6

    .line 136
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getParentId()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 138
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x7

    .line 140
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_2
    const/16 v0, 0x8

    .line 142
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getChildNum()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0x9

    .line 143
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getContentId()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 145
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getLetterId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const/16 v1, 0xa

    .line 147
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_3
    const/16 v0, 0xb

    .line 149
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getCate()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xc

    .line 150
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getDeleted()Z

    move-result v1

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1

    if-eqz v1, :cond_4

    move-wide v6, v4

    goto :goto_0

    :cond_4
    move-wide v6, v2

    :goto_0
    invoke-virtual {p1, v0, v6, v7}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xd

    .line 151
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getLocked()Z

    move-result v1

    if-eqz v1, :cond_5

    move-wide v2, v4

    :cond_5
    invoke-virtual {p1, v0, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xe

    .line 152
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getFlag()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 154
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getTag()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_6

    const/16 v0, 0xf

    .line 156
    invoke-virtual {p1, v0, p2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_6
    return-void
.end method

.method protected bridge synthetic a(Landroid/database/sqlite/SQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->a(Landroid/database/sqlite/SQLiteStatement;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V

    return-void
.end method

.method protected final a(Ldef/cif;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V
    .locals 8

    .line 82
    invoke-interface {p1}, Ldef/cif;->clearBindings()V

    .line 84
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 86
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Ldef/cif;->bindLong(IJ)V

    .line 89
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    .line 91
    invoke-interface {p1, v1, v0}, Ldef/cif;->bindString(ILjava/lang/String;)V

    :cond_1
    const/4 v0, 0x3

    .line 93
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getCreateTime()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Ldef/cif;->bindLong(IJ)V

    const/4 v0, 0x4

    .line 94
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getUpdateTime()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Ldef/cif;->bindLong(IJ)V

    const/4 v0, 0x5

    .line 95
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getType()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Ldef/cif;->bindLong(IJ)V

    const/4 v0, 0x6

    .line 96
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getParentId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Ldef/cif;->bindLong(IJ)V

    .line 98
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x7

    .line 100
    invoke-interface {p1, v1, v0}, Ldef/cif;->bindString(ILjava/lang/String;)V

    :cond_2
    const/16 v0, 0x8

    .line 102
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getChildNum()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Ldef/cif;->bindLong(IJ)V

    const/16 v0, 0x9

    .line 103
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getContentId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Ldef/cif;->bindLong(IJ)V

    .line 105
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getLetterId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const/16 v1, 0xa

    .line 107
    invoke-interface {p1, v1, v0}, Ldef/cif;->bindString(ILjava/lang/String;)V

    :cond_3
    const/16 v0, 0xb

    .line 109
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getCate()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Ldef/cif;->bindLong(IJ)V

    const/16 v0, 0xc

    .line 110
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getDeleted()Z

    move-result v1

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1

    if-eqz v1, :cond_4

    move-wide v6, v4

    goto :goto_0

    :cond_4
    move-wide v6, v2

    :goto_0
    invoke-interface {p1, v0, v6, v7}, Ldef/cif;->bindLong(IJ)V

    const/16 v0, 0xd

    .line 111
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getLocked()Z

    move-result v1

    if-eqz v1, :cond_5

    move-wide v2, v4

    :cond_5
    invoke-interface {p1, v0, v2, v3}, Ldef/cif;->bindLong(IJ)V

    const/16 v0, 0xe

    .line 112
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getFlag()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Ldef/cif;->bindLong(IJ)V

    .line 114
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getTag()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_6

    const/16 v0, 0xf

    .line 116
    invoke-interface {p1, v0, p2}, Ldef/cif;->bindString(ILjava/lang/String;)V

    :cond_6
    return-void
.end method

.method protected bridge synthetic a(Ldef/cif;Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->a(Ldef/cif;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V

    return-void
.end method

.method public synthetic aK(Ljava/lang/Object;)Z
    .locals 0

    .line 18
    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->f(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Z

    move-result p1

    return p1
.end method

.method public synthetic aL(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 18
    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->e(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method protected final aov()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected synthetic b(Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 0

    .line 18
    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->a(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public synthetic c(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 0

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->a(Landroid/database/Cursor;I)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 0

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->e(Landroid/database/Cursor;I)Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    move-result-object p1

    return-object p1
.end method

.method public e(Landroid/database/Cursor;I)Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;
    .locals 23

    move-object/from16 v0, p1

    .line 167
    new-instance v20, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    add-int/lit8 v2, p2, 0x0

    .line 168
    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    :goto_0
    add-int/lit8 v3, p2, 0x1

    .line 169
    invoke-interface {v0, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    add-int/lit8 v5, p2, 0x2

    .line 170
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    add-int/lit8 v7, p2, 0x3

    .line 171
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    add-int/lit8 v9, p2, 0x4

    .line 172
    invoke-interface {v0, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    add-int/lit8 v10, p2, 0x5

    .line 173
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    add-int/lit8 v12, p2, 0x6

    .line 174
    invoke-interface {v0, v12}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_2

    const/4 v12, 0x0

    goto :goto_2

    :cond_2
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    :goto_2
    add-int/lit8 v13, p2, 0x7

    .line 175
    invoke-interface {v0, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    add-int/lit8 v14, p2, 0x8

    .line 176
    invoke-interface {v0, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    add-int/lit8 v4, p2, 0x9

    .line 177
    invoke-interface {v0, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v16

    if-eqz v16, :cond_3

    const/16 v16, 0x0

    goto :goto_3

    :cond_3
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v16, v4

    :goto_3
    add-int/lit8 v4, p2, 0xa

    .line 178
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    add-int/lit8 v4, p2, 0xb

    .line 179
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getShort(I)S

    move-result v4

    const/16 v18, 0x1

    const/16 v19, 0x0

    if-eqz v4, :cond_4

    const/16 v22, 0x1

    goto :goto_4

    :cond_4
    const/16 v22, 0x0

    :goto_4
    add-int/lit8 v4, p2, 0xc

    .line 180
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getShort(I)S

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_5

    :cond_5
    const/16 v18, 0x0

    :goto_5
    add-int/lit8 v4, p2, 0xd

    .line 181
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    add-int/lit8 v1, p2, 0xe

    .line 182
    invoke-interface {v0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v21, 0x0

    goto :goto_6

    :cond_6
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    :goto_6
    move-object/from16 v0, v20

    move-object v1, v2

    move-object v2, v3

    move-wide v3, v5

    move-wide v5, v7

    move v7, v9

    move-wide v8, v10

    move-object v10, v12

    move v11, v13

    move-wide v12, v14

    move-object/from16 v14, v16

    move/from16 v15, v17

    move/from16 v16, v22

    move/from16 v17, v18

    move/from16 v18, v19

    move-object/from16 v19, v21

    invoke-direct/range {v0 .. v19}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;-><init>(Ljava/lang/Long;Ljava/lang/String;JJIJLjava/lang/String;IJLjava/lang/String;IZZILjava/lang/String;)V

    return-object v20
.end method

.method public e(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Ljava/lang/Long;
    .locals 0

    if-eqz p1, :cond_0

    .line 215
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public f(Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Z
    .locals 0

    .line 223
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;->getId()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
