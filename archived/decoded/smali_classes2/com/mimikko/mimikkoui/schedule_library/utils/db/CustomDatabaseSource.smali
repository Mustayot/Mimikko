.class public Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;
.super Ldef/bpi;
.source "CustomDatabaseSource.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CustomDatabaseSource"


# instance fields
.field private mode:Lio/requery/sql/TableCreationMode;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;I)V

    .line 31
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V
    .locals 0
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 35
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V

    .line 36
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 0
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Landroid/database/sqlite/SQLiteDatabase$CursorFactory;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 40
    invoke-direct/range {p0 .. p5}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 41
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILdef/bsr;)V
    .locals 0
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Landroid/database/sqlite/SQLiteDatabase$CursorFactory;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 45
    invoke-direct/range {p0 .. p6}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILdef/bsr;)V

    .line 46
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method


# virtual methods
.method public onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 77
    invoke-super {p0, p1}, Ldef/bpi;->onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V

    const/4 v0, 0x0

    .line 78
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->setForeignKeyConstraintsEnabled(Z)V

    return-void
.end method

.method public bridge synthetic onConfigure(Ljava/lang/Object;)V
    .locals 0

    .line 23
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 3

    .line 83
    invoke-super {p0, p1}, Ldef/bpi;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 89
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-le v0, v1, :cond_0

    .line 91
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->disableWriteAheadLogging()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "CustomDatabaseSource"

    .line 93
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

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1

    .line 59
    :try_start_0
    const-class p2, Ldef/bpi;

    const-string p3, "db"

    invoke-virtual {p2, p3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    const/4 p3, 0x1

    .line 60
    invoke-virtual {p2, p3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 61
    invoke-virtual {p2, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 63
    invoke-virtual {p2}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 65
    :goto_0
    new-instance p2, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->getConfiguration()Lio/requery/sql/m;

    move-result-object p3

    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource$1;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource$1;-><init>(Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;Landroid/database/sqlite/SQLiteDatabase;)V

    iget-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->mode:Lio/requery/sql/TableCreationMode;

    invoke-direct {p2, p3, v0, p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;-><init>(Lio/requery/sql/m;Ldef/bts;Lio/requery/sql/TableCreationMode;)V

    .line 72
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->update()V

    return-void
.end method

.method public bridge synthetic onUpgrade(Ljava/lang/Object;II)V
    .locals 0

    .line 23
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V

    return-void
.end method

.method public setTableCreationMode(Lio/requery/sql/TableCreationMode;)V
    .locals 0

    .line 51
    invoke-super {p0, p1}, Ldef/bpi;->setTableCreationMode(Lio/requery/sql/TableCreationMode;)V

    .line 52
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method
