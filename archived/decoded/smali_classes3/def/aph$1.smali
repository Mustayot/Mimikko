.class final Ldef/aph$1;
.super Ljava/lang/Object;
.source "SDKLogHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/aph;->a(Landroid/content/Context;Ldef/ast;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private synthetic a:Landroid/content/Context;

.field private synthetic bCr:Ldef/ast;

.field private synthetic bCs:Ldef/aph;

.field private synthetic c:Z


# direct methods
.method constructor <init>(Ldef/aph;Landroid/content/Context;Ldef/ast;Z)V
    .locals 0

    iput-object p1, p0, Ldef/aph$1;->bCs:Ldef/aph;

    iput-object p2, p0, Ldef/aph$1;->a:Landroid/content/Context;

    iput-object p3, p0, Ldef/aph$1;->bCr:Ldef/ast;

    iput-boolean p4, p0, Ldef/aph$1;->c:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v1, Ldef/apx;

    iget-object v2, p0, Ldef/aph$1;->a:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ldef/apx;-><init>(Landroid/content/Context;Z)V

    iget-object v2, p0, Ldef/aph$1;->bCr:Ldef/ast;

    invoke-virtual {v1, v2}, Ldef/apx;->a(Ldef/ast;)V

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-boolean v0, p0, Ldef/aph$1;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    monitor-enter v0
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    new-instance v1, Ldef/apy;

    iget-object v2, p0, Ldef/aph$1;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Ldef/apy;-><init>(Landroid/content/Context;)V

    new-instance v2, Ldef/apz;

    invoke-direct {v2}, Ldef/apz;-><init>()V

    invoke-virtual {v2, v3}, Ldef/apz;->c(Z)V

    invoke-virtual {v2, v3}, Ldef/apz;->a(Z)V

    invoke-virtual {v2, v3}, Ldef/apz;->b(Z)V

    invoke-virtual {v1, v2}, Ldef/apy;->a(Ldef/apz;)V

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    iget-object v0, p0, Ldef/aph$1;->bCs:Ldef/aph;

    invoke-static {v0}, Ldef/aph;->a(Ldef/aph;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/atc;->a(Landroid/content/Context;)V

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_0
    :goto_0
    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
