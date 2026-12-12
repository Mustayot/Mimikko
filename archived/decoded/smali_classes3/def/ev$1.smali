.class Ldef/ev$1;
.super Ljava/lang/Object;
.source "InterceptorServiceImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ev;->a(Ldef/fb;Ldef/fg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic mp:Ldef/fb;

.field final synthetic mq:Ldef/fg;

.field final synthetic mr:Ldef/ev;


# direct methods
.method constructor <init>(Ldef/ev;Ldef/fb;Ldef/fg;)V
    .locals 0

    .line 43
    iput-object p1, p0, Ldef/ev$1;->mr:Ldef/ev;

    iput-object p2, p0, Ldef/ev$1;->mp:Ldef/fb;

    iput-object p3, p0, Ldef/ev$1;->mq:Ldef/fg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 46
    new-instance v0, Ldef/gc;

    sget-object v1, Ldef/ex;->interceptors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ldef/gc;-><init>(I)V

    const/4 v1, 0x0

    .line 48
    :try_start_0
    iget-object v2, p0, Ldef/ev$1;->mp:Ldef/fb;

    invoke-static {v1, v0, v2}, Ldef/ev;->b(ILdef/gc;Ldef/fb;)V

    .line 49
    iget-object v1, p0, Ldef/ev$1;->mp:Ldef/fb;

    invoke-virtual {v1}, Ldef/fb;->getTimeout()I

    move-result v1

    int-to-long v1, v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ldef/gc;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 50
    invoke-virtual {v0}, Ldef/gc;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 51
    iget-object v0, p0, Ldef/ev$1;->mq:Ldef/fg;

    new-instance v1, Ldef/ey;

    const-string v2, "The interceptor processing timed out."

    invoke-direct {v1, v2}, Ldef/ey;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ldef/fg;->j(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 52
    :cond_0
    iget-object v0, p0, Ldef/ev$1;->mp:Ldef/fb;

    invoke-virtual {v0}, Ldef/fb;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 53
    iget-object v0, p0, Ldef/ev$1;->mq:Ldef/fg;

    new-instance v1, Ldef/ey;

    iget-object v2, p0, Ldef/ev$1;->mp:Ldef/fb;

    invoke-virtual {v2}, Ldef/fb;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ldef/ey;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ldef/fg;->j(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 55
    :cond_1
    iget-object v0, p0, Ldef/ev$1;->mq:Ldef/fg;

    iget-object v1, p0, Ldef/ev$1;->mp:Ldef/fb;

    invoke-interface {v0, v1}, Ldef/fg;->a(Ldef/fb;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 58
    iget-object v1, p0, Ldef/ev$1;->mq:Ldef/fg;

    invoke-interface {v1, v0}, Ldef/fg;->j(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
