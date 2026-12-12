.class public Ldef/blx;
.super Ldef/bpi;
.source "UserDatabaseSource.java"


# instance fields
.field private mode:Lio/requery/sql/TableCreationMode;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;I)V

    .line 28
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/blx;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V
    .locals 0
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 36
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V

    .line 37
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/blx;->mode:Lio/requery/sql/TableCreationMode;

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

    .line 46
    invoke-direct/range {p0 .. p5}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 47
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/blx;->mode:Lio/requery/sql/TableCreationMode;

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

    .line 57
    invoke-direct/range {p0 .. p6}, Ldef/bpi;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILdef/bsr;)V

    .line 58
    sget-object p1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    iput-object p1, p0, Ldef/blx;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method


# virtual methods
.method public onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 89
    invoke-super {p0, p1}, Ldef/bpi;->onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->setForeignKeyConstraintsEnabled(Z)V

    return-void
.end method

.method public bridge synthetic onConfigure(Ljava/lang/Object;)V
    .locals 0

    .line 20
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1}, Ldef/blx;->onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1

    .line 71
    :try_start_0
    const-class p2, Ldef/bpi;

    const-string p3, "db"

    invoke-virtual {p2, p3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    const/4 p3, 0x1

    .line 72
    invoke-virtual {p2, p3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 73
    invoke-virtual {p2, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 75
    invoke-virtual {p2}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 77
    :goto_0
    new-instance p2, Ldef/blt;

    invoke-virtual {p0}, Ldef/blx;->getConfiguration()Lio/requery/sql/m;

    move-result-object p3

    new-instance v0, Ldef/blx$1;

    invoke-direct {v0, p0, p1}, Ldef/blx$1;-><init>(Ldef/blx;Landroid/database/sqlite/SQLiteDatabase;)V

    iget-object p1, p0, Ldef/blx;->mode:Lio/requery/sql/TableCreationMode;

    invoke-direct {p2, p3, v0, p1}, Ldef/blt;-><init>(Lio/requery/sql/m;Ldef/bts;Lio/requery/sql/TableCreationMode;)V

    .line 84
    invoke-virtual {p2}, Ldef/blt;->update()V

    return-void
.end method

.method public bridge synthetic onUpgrade(Ljava/lang/Object;II)V
    .locals 0

    .line 20
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1, p2, p3}, Ldef/blx;->onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V

    return-void
.end method

.method public setTableCreationMode(Lio/requery/sql/TableCreationMode;)V
    .locals 0

    .line 63
    invoke-super {p0, p1}, Ldef/bpi;->setTableCreationMode(Lio/requery/sql/TableCreationMode;)V

    .line 64
    iput-object p1, p0, Ldef/blx;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method
