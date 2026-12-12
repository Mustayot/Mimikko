.class final Ldef/arc$1;
.super Ljava/util/TimerTask;
.source "APS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/arc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private synthetic a:I

.field private synthetic bEp:Ldef/arc;


# direct methods
.method constructor <init>(Ldef/arc;I)V
    .locals 0

    iput-object p1, p0, Ldef/arc$1;->bEp:Ldef/arc;

    iput p2, p0, Ldef/arc$1;->a:I

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v0

    iget-object v2, p0, Ldef/arc$1;->bEp:Ldef/arc;

    invoke-static {v2}, Ldef/arc;->h(Ldef/arc;)J

    move-result-wide v2

    const/4 v4, 0x0

    sub-long/2addr v0, v2

    iget-object v2, p0, Ldef/arc$1;->bEp:Ldef/arc;

    invoke-static {v2}, Ldef/arc;->i(Ldef/arc;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Ldef/arc$1;->bEp:Ldef/arc;

    invoke-static {v2}, Ldef/arc;->j(Ldef/arc;)I

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Ldef/arc$1;->bEp:Ldef/arc;

    invoke-static {v2}, Ldef/arc;->k(Ldef/arc;)V

    :cond_0
    const-wide/16 v2, 0x2710

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Ldef/arc$1;->bEp:Ldef/arc;

    invoke-static {v0}, Ldef/arc;->g(Ldef/arc;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/arc$1;->bEp:Ldef/arc;

    iget v1, p0, Ldef/arc$1;->a:I

    invoke-static {v0, v1}, Ldef/arc;->a(Ldef/arc;I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Ldef/arc$1;->bEp:Ldef/arc;

    invoke-static {v0}, Ldef/arc;->k(Ldef/arc;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "APS"

    const-string v2, "timerTaskU run"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
