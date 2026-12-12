.class Ldef/bpn$1;
.super Landroid/database/CursorWrapper;
.source "SqliteMetaData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpn;->a(Ljava/io/Closeable;Landroid/database/Cursor;)Landroid/database/CursorWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dDP:Ljava/io/Closeable;

.field final synthetic dDQ:Ldef/bpn;


# direct methods
.method constructor <init>(Ldef/bpn;Landroid/database/Cursor;Ljava/io/Closeable;)V
    .locals 0

    .line 56
    iput-object p1, p0, Ldef/bpn$1;->dDQ:Ldef/bpn;

    iput-object p3, p0, Ldef/bpn$1;->dDP:Ljava/io/Closeable;

    invoke-direct {p0, p2}, Landroid/database/CursorWrapper;-><init>(Landroid/database/Cursor;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 59
    invoke-super {p0}, Landroid/database/CursorWrapper;->close()V

    .line 60
    iget-object v0, p0, Ldef/bpn$1;->dDP:Ljava/io/Closeable;

    if-eqz v0, :cond_0

    .line 62
    :try_start_0
    iget-object v0, p0, Ldef/bpn$1;->dDP:Ljava/io/Closeable;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
