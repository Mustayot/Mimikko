.class public Lcom/mimikko/mimikkoui/note/model/db/c;
.super Lcom/mimikko/mimikkoui/note/model/db/a$b;
.source "NoteSQLiteOpenHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NoteSQLiteOpenHelper"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/a$b;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/model/db/a$b;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/cid;II)V
    .locals 2

    .line 29
    new-instance p2, Lcom/mimikko/mimikkoui/note/model/db/c$1;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/note/model/db/c$1;-><init>(Lcom/mimikko/mimikkoui/note/model/db/c;)V

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Class;

    const-class v0, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    const/4 v1, 0x0

    aput-object v0, p3, v1

    const-class v0, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;

    const/4 v1, 0x1

    aput-object v0, p3, v1

    invoke-static {p1, p2, p3}, Ldef/bax;->a(Ldef/cid;Ldef/bax$a;[Ljava/lang/Class;)V

    return-void
.end method

.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 3

    .line 45
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/a$b;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 47
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-le v0, v1, :cond_0

    .line 49
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->disableWriteAheadLogging()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "NoteSQLiteOpenHelper"

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DatabaseHelper disableWriteAheadLogging e = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
