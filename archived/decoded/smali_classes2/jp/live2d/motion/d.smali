.class public Ljp/live2d/motion/d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/live2d/motion/d$a;
    }
.end annotation


# instance fields
.field a:Ljava/util/ArrayList;

.field b:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/live2d/motion/d;->b:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public a(Ljp/live2d/motion/a;Z)I
    .locals 7

    iget-object p2, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    const/4 v3, 0x1

    if-lt v1, p2, :cond_2

    if-nez p1, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    new-instance v1, Ljp/live2d/motion/d$a;

    invoke-direct {v1}, Ljp/live2d/motion/d$a;-><init>()V

    iput-object p1, v1, Ljp/live2d/motion/d$a;->dMM:Ljp/live2d/motion/a;

    iget-object p1, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget p1, v1, Ljp/live2d/motion/d$a;->h:I

    iget-boolean v1, p0, Ljp/live2d/motion/d;->b:Z

    if-eqz v1, :cond_1

    const-string v1, "MotionQueueManager[size:%2d]->startMotion() / new motion (m%d)\n"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, v3

    invoke-static {v1, v2}, Ldef/bvi;->n(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return p1

    :cond_2
    iget-object v4, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljp/live2d/motion/d$a;

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    iget-object v5, v4, Ljp/live2d/motion/d$a;->dMM:Ljp/live2d/motion/a;

    invoke-virtual {v5}, Ljp/live2d/motion/a;->aLR()I

    move-result v5

    int-to-long v5, v5

    invoke-virtual {v4, v5, v6}, Ljp/live2d/motion/d$a;->dg(J)V

    iget-boolean v5, p0, Ljp/live2d/motion/d;->b:Z

    if-eqz v5, :cond_4

    const-string v5, "MotionQueueManager[size:%2d]->startMotion() / start fade out (m%d)\n"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v0

    iget v4, v4, Ljp/live2d/motion/d$a;->h:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v5, v2}, Ldef/bvi;->n(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public aLY()Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    return-object v0
.end method

.method public aLZ()V
    .locals 2

    iget-object v0, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/live2d/motion/d$a;

    if-nez v1, :cond_1

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    iget-object v1, v1, Ljp/live2d/motion/d$a;->dMM:Ljp/live2d/motion/a;

    goto :goto_1
.end method

.method public aMa()V
    .locals 7

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "-- Dump --\n"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/live2d/motion/d$a;

    iget-object v1, v1, Ljp/live2d/motion/d$a;->dMM:Ljp/live2d/motion/a;

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "MotionQueueEnt[%d] :: %s\n"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x1

    aput-object v1, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public b(Ljp/live2d/ALive2DModel;)Z
    .locals 7

    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    return v3

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljp/live2d/motion/d$a;

    if-nez v4, :cond_1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    iget-object v5, v4, Ljp/live2d/motion/d$a;->dMM:Ljp/live2d/motion/a;

    if-nez v5, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v5, p1, v4}, Ljp/live2d/motion/a;->a(Ljp/live2d/ALive2DModel;Ljp/live2d/motion/d$a;)V

    invoke-virtual {v4}, Ljp/live2d/motion/d$a;->a()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-boolean v3, p0, Ljp/live2d/motion/d;->b:Z

    if-eqz v3, :cond_3

    const-string v3, "MotionQueueManager[size:%2d]->updateParam() / finish motion (m%d)\n"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    iget v4, v4, Ljp/live2d/motion/d$a;->h:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v5, v0

    invoke-static {v3, v5}, Ldef/bvi;->n(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    const/4 v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v0
.end method

.method public gu(Z)V
    .locals 0

    iput-boolean p1, p0, Ljp/live2d/motion/d;->b:Z

    return-void
.end method

.method public isFinished()Z
    .locals 3

    iget-object v0, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/live2d/motion/d$a;

    if-nez v1, :cond_2

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_2
    iget-object v2, v1, Ljp/live2d/motion/d$a;->dMM:Ljp/live2d/motion/a;

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Ljp/live2d/motion/d$a;->a()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return v0
.end method

.method public rj(I)Z
    .locals 3

    iget-object v0, p0, Ljp/live2d/motion/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/live2d/motion/d$a;

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    iget v2, v1, Ljp/live2d/motion/d$a;->h:I

    if-ne v2, p1, :cond_0

    invoke-virtual {v1}, Ljp/live2d/motion/d$a;->a()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return p1
.end method
