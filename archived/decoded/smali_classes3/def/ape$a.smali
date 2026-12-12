.class Ldef/ape$a;
.super Ljava/lang/Object;
.source "FileDownloadSerialQueue.java"

# interfaces
.implements Ldef/amm$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final bBP:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ldef/ape;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/ref/WeakReference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Ldef/ape;",
            ">;)V"
        }
    .end annotation

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    iput-object p1, p0, Ldef/ape$a;->bBP:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public declared-synchronized a(Ldef/amm;)V
    .locals 1

    monitor-enter p0

    .line 198
    :try_start_0
    invoke-interface {p1, p0}, Ldef/amm;->c(Ldef/amm$a;)Z

    .line 200
    iget-object p1, p0, Ldef/ape$a;->bBP:Ljava/lang/ref/WeakReference;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    .line 201
    monitor-exit p0

    return-void

    .line 204
    :cond_0
    :try_start_1
    iget-object p1, p0, Ldef/ape$a;->bBP:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ape;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_1

    .line 206
    monitor-exit p0

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 209
    :try_start_2
    iput-object v0, p1, Ldef/ape;->bBN:Ldef/amm;

    .line 210
    iget-boolean v0, p1, Ldef/ape;->paused:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_2

    .line 211
    monitor-exit p0

    return-void

    .line 213
    :cond_2
    :try_start_3
    invoke-static {p1}, Ldef/ape;->b(Ldef/ape;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 214
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 197
    monitor-exit p0

    throw p1
.end method
