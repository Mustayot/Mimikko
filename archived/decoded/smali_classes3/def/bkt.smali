.class public Ldef/bkt;
.super Ldef/bpi;
.source "CustomDatabaseSource.java"


# instance fields
.field private mode:Lio/requery/sql/TableCreationMode;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;I)V

    .line 23
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/bkt;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V
    .locals 0
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 27
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V

    .line 28
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/bkt;->mode:Lio/requery/sql/TableCreationMode;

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

    .line 32
    invoke-direct/range {p0 .. p5}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 33
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/bkt;->mode:Lio/requery/sql/TableCreationMode;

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

    .line 37
    invoke-direct/range {p0 .. p6}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILdef/bsr;)V

    .line 38
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/bkt;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method private static synthetic c(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p0, p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$tho-fVmCUWajwWG_FBlY2dBSgj0(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    invoke-static {p0, p1}, Ldef/bkt;->c(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 64
    invoke-super {p0, p1}, Ldef/bpi;->onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V

    const/4 v0, 0x0

    .line 65
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->setForeignKeyConstraintsEnabled(Z)V

    return-void
.end method

.method public bridge synthetic onConfigure(Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1}, Ldef/bkt;->onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1

    .line 51
    :try_start_0
    const-class p2, Ldef/bpi;

    const-string p3, "db"

    invoke-virtual {p2, p3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    const/4 p3, 0x1

    .line 52
    invoke-virtual {p2, p3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 53
    invoke-virtual {p2, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 55
    invoke-virtual {p2}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 57
    :goto_0
    new-instance p2, Ldef/bku;

    invoke-virtual {p0}, Ldef/bkt;->getConfiguration()Lio/requery/sql/m;

    move-result-object p3

    new-instance v0, Ldef/-$$Lambda$bkt$tho-fVmCUWajwWG_FBlY2dBSgj0;

    invoke-direct {v0, p1}, Ldef/-$$Lambda$bkt$tho-fVmCUWajwWG_FBlY2dBSgj0;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    iget-object p1, p0, Ldef/bkt;->mode:Lio/requery/sql/TableCreationMode;

    invoke-direct {p2, p3, v0, p1}, Ldef/bku;-><init>(Lio/requery/sql/m;Ldef/bts;Lio/requery/sql/TableCreationMode;)V

    .line 59
    invoke-virtual {p2}, Ldef/bku;->update()V

    return-void
.end method

.method public bridge synthetic onUpgrade(Ljava/lang/Object;II)V
    .locals 0

    .line 18
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1, p2, p3}, Ldef/bkt;->onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V

    return-void
.end method

.method public setTableCreationMode(Lio/requery/sql/TableCreationMode;)V
    .locals 0

    .line 43
    invoke-super {p0, p1}, Ldef/bpi;->setTableCreationMode(Lio/requery/sql/TableCreationMode;)V

    .line 44
    iput-object p1, p0, Ldef/bkt;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method
