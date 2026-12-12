.class Ldef/boz$1;
.super Ljava/lang/Object;
.source "SqlCipherDatabaseSource.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/boz;->a(Lnet/sqlcipher/database/SQLiteDatabase;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bts<",
        "Ljava/lang/String;",
        "Landroid/database/Cursor;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dDm:Lnet/sqlcipher/database/SQLiteDatabase;

.field final synthetic dDn:Ldef/boz;


# direct methods
.method constructor <init>(Ldef/boz;Lnet/sqlcipher/database/SQLiteDatabase;)V
    .locals 0

    .line 131
    iput-object p1, p0, Ldef/boz$1;->dDn:Ldef/boz;

    iput-object p2, p0, Ldef/boz$1;->dDm:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 2

    .line 134
    iget-object v0, p0, Ldef/boz$1;->dDm:Lnet/sqlcipher/database/SQLiteDatabase;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lnet/sqlcipher/database/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Lnet/sqlcipher/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 131
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldef/boz$1;->apply(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method
