.class public Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;
.super Ldef/chq;
.source "NoteContentEntityDao.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao$Properties;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/chq<",
        "Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# static fields
.field public static final TABLENAME:Ljava/lang/String; = "note_content"


# direct methods
.method public constructor <init>(Ldef/cik;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Ldef/chq;-><init>(Ldef/cik;)V

    return-void
.end method

.method public constructor <init>(Ldef/cik;Lcom/mimikko/mimikkoui/note/model/db/b;)V
    .locals 0

    .line 37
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

    .line 43
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CREATE TABLE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"note_content\" (\"_id\" INTEGER PRIMARY KEY AUTOINCREMENT ,\"content\" TEXT);"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ldef/cid;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public static d(Ldef/cid;Z)V
    .locals 2

    .line 50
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

    const-string p1, "\"note_content\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 51
    invoke-interface {p0, p1}, Ldef/cid;->execSQL(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/database/Cursor;I)Ljava/lang/Long;
    .locals 1

    add-int/lit8 p2, p2, 0x0

    .line 86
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

.method public a(Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)Ljava/lang/Long;
    .locals 0

    if-eqz p1, :cond_0

    .line 113
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getId()Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected final a(Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;J)Ljava/lang/Long;
    .locals 0

    .line 106
    invoke-virtual {p1, p2, p3}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->setId(J)V

    .line 107
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/database/Cursor;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;I)V
    .locals 3

    add-int/lit8 v0, p3, 0x0

    .line 100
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
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->setId(Ljava/lang/Long;)V

    add-int/lit8 p3, p3, 0x1

    .line 101
    invoke-interface {p1, p3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {p2, v2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->setContent(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Landroid/database/Cursor;Ljava/lang/Object;I)V
    .locals 0

    .line 18
    check-cast p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->a(Landroid/database/Cursor;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;I)V

    return-void
.end method

.method protected final a(Landroid/database/sqlite/SQLiteStatement;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)V
    .locals 4

    .line 71
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 73
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 75
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 78
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getContent()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    const/4 v0, 0x2

    .line 80
    invoke-virtual {p1, v0, p2}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_1
    return-void
.end method

.method protected bridge synthetic a(Landroid/database/sqlite/SQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->a(Landroid/database/sqlite/SQLiteStatement;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)V

    return-void
.end method

.method protected final a(Ldef/cif;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)V
    .locals 4

    .line 56
    invoke-interface {p1}, Ldef/cif;->clearBindings()V

    .line 58
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 60
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Ldef/cif;->bindLong(IJ)V

    .line 63
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getContent()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    const/4 v0, 0x2

    .line 65
    invoke-interface {p1, v0, p2}, Ldef/cif;->bindString(ILjava/lang/String;)V

    :cond_1
    return-void
.end method

.method protected bridge synthetic a(Ldef/cif;Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p2, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->a(Ldef/cif;Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)V

    return-void
.end method

.method public synthetic aK(Ljava/lang/Object;)Z
    .locals 0

    .line 18
    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->b(Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)Z

    move-result p1

    return p1
.end method

.method public synthetic aL(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 18
    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->a(Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method protected final aov()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public b(Landroid/database/Cursor;I)Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;
    .locals 4

    .line 91
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    add-int/lit8 v1, p2, 0x0

    .line 92
    invoke-interface {p1, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v1, v3

    goto :goto_0

    :cond_0
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    :goto_0
    add-int/lit8 p2, p2, 0x1

    .line 93
    invoke-interface {p1, p2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-direct {v0, v1, v3}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;-><init>(Ljava/lang/Long;Ljava/lang/String;)V

    return-object v0
.end method

.method protected synthetic b(Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 0

    .line 18
    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->a(Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;)Z
    .locals 0

    .line 121
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;->getId()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public synthetic c(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 0

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->a(Landroid/database/Cursor;I)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 0

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->b(Landroid/database/Cursor;I)Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    move-result-object p1

    return-object p1
.end method
