.class public abstract Ldef/cie;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DatabaseOpenHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cie$a;
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private ecZ:Ldef/cie$a;

.field private eda:Z

.field private final name:Ljava/lang/String;

.field private final version:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-direct {p0, p1, p2, v0, p3}, Ldef/cie;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    const/4 p3, 0x1

    .line 34
    iput-boolean p3, p0, Ldef/cie;->eda:Z

    .line 42
    iput-object p1, p0, Ldef/cie;->context:Landroid/content/Context;

    .line 43
    iput-object p2, p0, Ldef/cie;->name:Ljava/lang/String;

    .line 44
    iput p4, p0, Ldef/cie;->version:I

    return-void
.end method

.method private aYl()Ldef/cie$a;
    .locals 7

    .line 120
    iget-object v0, p0, Ldef/cie;->ecZ:Ldef/cie$a;

    if-nez v0, :cond_0

    .line 121
    new-instance v0, Ldef/cie$a;

    iget-object v3, p0, Ldef/cie;->context:Landroid/content/Context;

    iget-object v4, p0, Ldef/cie;->name:Ljava/lang/String;

    iget v5, p0, Ldef/cie;->version:I

    iget-boolean v6, p0, Ldef/cie;->eda:Z

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Ldef/cie$a;-><init>(Ldef/cie;Landroid/content/Context;Ljava/lang/String;IZ)V

    iput-object v0, p0, Ldef/cie;->ecZ:Ldef/cie$a;

    .line 123
    :cond_0
    iget-object v0, p0, Ldef/cie;->ecZ:Ldef/cie$a;

    return-object v0
.end method


# virtual methods
.method public V([C)Ldef/cid;
    .locals 1

    .line 144
    invoke-direct {p0}, Ldef/cie;->aYl()Ldef/cie$a;

    move-result-object v0

    .line 145
    invoke-virtual {v0, p1}, Ldef/cie$a;->getWritableDatabase([C)Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/cie$a;->e(Lnet/sqlcipher/database/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    return-object p1
.end method

.method public W([C)Ldef/cid;
    .locals 1

    .line 166
    invoke-direct {p0}, Ldef/cie;->aYl()Ldef/cie$a;

    move-result-object v0

    .line 167
    invoke-virtual {v0, p1}, Ldef/cie$a;->getReadableDatabase([C)Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/cie$a;->e(Lnet/sqlcipher/database/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/cid;)V
    .locals 0

    return-void
.end method

.method public a(Ldef/cid;II)V
    .locals 0

    return-void
.end method

.method public aYj()Ldef/cid;
    .locals 1

    .line 59
    invoke-virtual {p0}, Ldef/cie;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/cie;->r(Landroid/database/sqlite/SQLiteDatabase;)Ldef/cid;

    move-result-object v0

    return-object v0
.end method

.method public aYk()Ldef/cid;
    .locals 1

    .line 67
    invoke-virtual {p0}, Ldef/cie;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/cie;->r(Landroid/database/sqlite/SQLiteDatabase;)Ldef/cid;

    move-result-object v0

    return-object v0
.end method

.method public c(Ldef/cid;)V
    .locals 0

    return-void
.end method

.method public gQ(Z)V
    .locals 0

    .line 51
    iput-boolean p1, p0, Ldef/cie;->eda:Z

    return-void
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 79
    invoke-virtual {p0, p1}, Ldef/cie;->r(Landroid/database/sqlite/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/cie;->a(Ldef/cid;)V

    return-void
.end method

.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 109
    invoke-virtual {p0, p1}, Ldef/cie;->r(Landroid/database/sqlite/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/cie;->c(Ldef/cid;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    .line 94
    invoke-virtual {p0, p1}, Ldef/cie;->r(Landroid/database/sqlite/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Ldef/cie;->a(Ldef/cid;II)V

    return-void
.end method

.method public pA(Ljava/lang/String;)Ldef/cid;
    .locals 1

    .line 155
    invoke-direct {p0}, Ldef/cie;->aYl()Ldef/cie$a;

    move-result-object v0

    .line 156
    invoke-virtual {v0, p1}, Ldef/cie$a;->getReadableDatabase(Ljava/lang/String;)Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/cie$a;->e(Lnet/sqlcipher/database/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    return-object p1
.end method

.method public pz(Ljava/lang/String;)Ldef/cid;
    .locals 1

    .line 133
    invoke-direct {p0}, Ldef/cie;->aYl()Ldef/cie$a;

    move-result-object v0

    .line 134
    invoke-virtual {v0, p1}, Ldef/cie$a;->getWritableDatabase(Ljava/lang/String;)Lnet/sqlcipher/database/SQLiteDatabase;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/cie$a;->e(Lnet/sqlcipher/database/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    return-object p1
.end method

.method protected r(Landroid/database/sqlite/SQLiteDatabase;)Ldef/cid;
    .locals 1

    .line 71
    new-instance v0, Ldef/cii;

    invoke-direct {v0, p1}, Ldef/cii;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    return-object v0
.end method
