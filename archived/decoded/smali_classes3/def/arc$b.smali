.class final Ldef/arc$b;
.super Ljava/lang/Object;
.source "APS.java"

# interfaces
.implements Landroid/bluetooth/BluetoothAdapter$LeScanCallback;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/arc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field private synthetic bEq:Ldef/arc;


# direct methods
.method constructor <init>(Ldef/arc;)V
    .locals 0

    iput-object p1, p0, Ldef/arc$b;->bEq:Ldef/arc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 6

    :try_start_0
    iget-object v0, p0, Ldef/arc$b;->bEq:Ldef/arc;

    invoke-virtual {v0, p1, p2, p3}, Ldef/arc;->a(Landroid/bluetooth/BluetoothDevice;I[B)Ldef/arc$a;

    move-result-object p1

    iget-object p2, p0, Ldef/arc$b;->bEq:Ldef/arc;

    iget-object p2, p2, Ldef/arc;->a:Ljava/lang/Object;

    monitor-enter p2
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p3, 0x0

    :goto_0
    :try_start_1
    iget-object v0, p0, Ldef/arc$b;->bEq:Ldef/arc;

    invoke-static {v0}, Ldef/arc;->a(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p3, v0, :cond_2

    iget-object v0, p0, Ldef/arc$b;->bEq:Ldef/arc;

    invoke-static {v0}, Ldef/arc;->a(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/arc$a;

    iget-object v1, v0, Ldef/arc$a;->g:Ljava/lang/String;

    iget-object v2, p1, Ldef/arc$a;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p3, p0, Ldef/arc$b;->bEq:Ldef/arc;

    invoke-static {p3}, Ldef/arc;->a(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object p3, p0, Ldef/arc$b;->bEq:Ldef/arc;

    invoke-static {p3}, Ldef/arc;->a(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit p2

    return-void

    :cond_0
    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v1

    iget-wide v3, v0, Ldef/arc$a;->h:J

    const/4 v5, 0x0

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xbb8

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    iget-object v1, p0, Ldef/arc$b;->bEq:Ldef/arc;

    invoke-static {v1}, Ldef/arc;->a(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, -0x1

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    iget-object p3, p0, Ldef/arc$b;->bEq:Ldef/arc;

    invoke-static {p3}, Ldef/arc;->a(Ldef/arc;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p2

    throw p1
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    const-string p2, "APS"

    const-string p3, "onLeScan"

    invoke-static {p1, p2, p3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
