.class Ldef/bpa$1;
.super Ljava/lang/Object;
.source "SqlCipherMetaData.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpa;->a(Ldef/bts;Ljava/lang/String;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dDo:Lnet/sqlcipher/database/SQLiteDatabase;

.field final synthetic dDp:Ldef/bpa;


# direct methods
.method constructor <init>(Ldef/bpa;Lnet/sqlcipher/database/SQLiteDatabase;)V
    .locals 0

    .line 42
    iput-object p1, p0, Ldef/bpa$1;->dDp:Ldef/bpa;

    iput-object p2, p0, Ldef/bpa$1;->dDo:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Ldef/bpa$1;->dDo:Lnet/sqlcipher/database/SQLiteDatabase;

    invoke-virtual {v0}, Lnet/sqlcipher/database/SQLiteDatabase;->close()V

    return-void
.end method
