.class Ldef/cie$a;
.super Lnet/sqlcipher/database/SQLiteOpenHelper;
.source "DatabaseOpenHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/cie;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic edb:Ldef/cie;


# direct methods
.method public constructor <init>(Ldef/cie;Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 0

    .line 171
    iput-object p1, p0, Ldef/cie$a;->edb:Ldef/cie;

    const/4 p1, 0x0

    .line 172
    invoke-direct {p0, p2, p3, p1, p4}, Lnet/sqlcipher/database/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Lnet/sqlcipher/database/SQLiteDatabase$CursorFactory;I)V

    if-eqz p5, :cond_0

    .line 174
    invoke-static {p2}, Lnet/sqlcipher/database/SQLiteDatabase;->loadLibs(Landroid/content/Context;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Lnet/sqlcipher/database/SQLiteDatabase;II)V
    .locals 1

    .line 185
    iget-object v0, p0, Ldef/cie$a;->edb:Ldef/cie;

    invoke-virtual {p0, p1}, Ldef/cie$a;->e(Lnet/sqlcipher/database/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    invoke-virtual {v0, p1, p2, p3}, Ldef/cie;->a(Ldef/cid;II)V

    return-void
.end method

.method public b(Lnet/sqlcipher/database/SQLiteDatabase;)V
    .locals 1

    .line 180
    iget-object v0, p0, Ldef/cie$a;->edb:Ldef/cie;

    invoke-virtual {p0, p1}, Ldef/cie$a;->e(Lnet/sqlcipher/database/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/cie;->a(Ldef/cid;)V

    return-void
.end method

.method public d(Lnet/sqlcipher/database/SQLiteDatabase;)V
    .locals 1

    .line 190
    iget-object v0, p0, Ldef/cie$a;->edb:Ldef/cie;

    invoke-virtual {p0, p1}, Ldef/cie$a;->e(Lnet/sqlcipher/database/SQLiteDatabase;)Ldef/cid;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/cie;->c(Ldef/cid;)V

    return-void
.end method

.method protected e(Lnet/sqlcipher/database/SQLiteDatabase;)Ldef/cid;
    .locals 1

    .line 194
    new-instance v0, Ldef/cig;

    invoke-direct {v0, p1}, Ldef/cig;-><init>(Lnet/sqlcipher/database/SQLiteDatabase;)V

    return-object v0
.end method
