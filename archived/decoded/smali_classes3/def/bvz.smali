.class public final Ldef/bvz;
.super Ljava/lang/Object;
.source "Timer.kt"


# annotations
.annotation build Ldef/bwz;
    name = "TimersKt"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u00004\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u001aJ\u0010\u0000\u001a\u00020\u00012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001aL\u0010\u0000\u001a\u00020\u00012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000f\u001a\u00020\t2\u0006\u0010\u0008\u001a\u00020\t2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001a\u001a\u0010\u0010\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0001\u001aJ\u0010\u0010\u001a\u00020\u00012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001aL\u0010\u0010\u001a\u00020\u00012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000f\u001a\u00020\t2\u0006\u0010\u0008\u001a\u00020\t2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001a$\u0010\u0011\u001a\u00020\u000c2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001a0\u0010\u0012\u001a\u00020\u000c*\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u00072\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001a8\u0010\u0012\u001a\u00020\u000c*\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001a0\u0010\u0012\u001a\u00020\u000c*\u00020\u00012\u0006\u0010\u0014\u001a\u00020\t2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001a8\u0010\u0012\u001a\u00020\u000c*\u00020\u00012\u0006\u0010\u0014\u001a\u00020\t2\u0006\u0010\u0008\u001a\u00020\t2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001a8\u0010\u0015\u001a\u00020\u000c*\u00020\u00012\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u001a8\u0010\u0015\u001a\u00020\u000c*\u00020\u00012\u0006\u0010\u0014\u001a\u00020\t2\u0006\u0010\u0008\u001a\u00020\t2\u0019\u0008\u0004\u0010\n\u001a\u0013\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000b\u00a2\u0006\u0002\u0008\u000eH\u0087\u0008\u00a8\u0006\u0016"
    }
    aMD = {
        "fixedRateTimer",
        "Ljava/util/Timer;",
        "name",
        "",
        "daemon",
        "",
        "startAt",
        "Ljava/util/Date;",
        "period",
        "",
        "action",
        "Lkotlin/Function1;",
        "Ljava/util/TimerTask;",
        "",
        "Lkotlin/ExtensionFunctionType;",
        "initialDelay",
        "timer",
        "timerTask",
        "schedule",
        "time",
        "delay",
        "scheduleAtFixedRate",
        "kotlin-stdlib"
    }
    k = 0x2
.end annotation


# direct methods
.method private static final a(Ljava/lang/String;ZJJLdef/bxp;)Ljava/util/Timer;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZJJ",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/Timer;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 90
    invoke-static {p0, p1}, Ldef/bvz;->s(Ljava/lang/String;Z)Ljava/util/Timer;

    move-result-object p0

    .line 91
    new-instance p1, Ldef/bvz$a;

    invoke-direct {p1, p6}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    move-object v1, p1

    check-cast v1, Ljava/util/TimerTask;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-object p0
.end method

.method static synthetic a(Ljava/lang/String;ZJJLdef/bxp;ILjava/lang/Object;)Ljava/util/Timer;
    .locals 6
    .annotation build Lkotlin/internal/f;
    .end annotation

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    const/4 p0, 0x0

    .line 89
    check-cast p0, Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    const/4 p1, 0x0

    :cond_1
    and-int/lit8 p7, p7, 0x4

    if-eqz p7, :cond_2

    const-wide/16 p2, 0x0

    :cond_2
    move-wide v2, p2

    .line 145
    invoke-static {p0, p1}, Ldef/bvz;->s(Ljava/lang/String;Z)Ljava/util/Timer;

    move-result-object p0

    .line 146
    new-instance p1, Ldef/bvz$a;

    invoke-direct {p1, p6}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    move-object v1, p1

    check-cast v1, Ljava/util/TimerTask;

    move-object v0, p0

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-object p0
.end method

.method private static final a(Ljava/lang/String;ZLjava/util/Date;JLdef/bxp;)Ljava/util/Timer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Date;",
            "J",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/Timer;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 104
    invoke-static {p0, p1}, Ldef/bvz;->s(Ljava/lang/String;Z)Ljava/util/Timer;

    move-result-object p0

    .line 105
    new-instance p1, Ldef/bvz$a;

    invoke-direct {p1, p5}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    check-cast p1, Ljava/util/TimerTask;

    invoke-virtual {p0, p1, p2, p3, p4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;Ljava/util/Date;J)V

    return-object p0
.end method

.method static synthetic a(Ljava/lang/String;ZLjava/util/Date;JLdef/bxp;ILjava/lang/Object;)Ljava/util/Timer;
    .locals 0
    .annotation build Lkotlin/internal/f;
    .end annotation

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    const/4 p0, 0x0

    .line 103
    check-cast p0, Ljava/lang/String;

    :cond_0
    and-int/lit8 p6, p6, 0x2

    if-eqz p6, :cond_1

    const/4 p1, 0x0

    .line 148
    :cond_1
    invoke-static {p0, p1}, Ldef/bvz;->s(Ljava/lang/String;Z)Ljava/util/Timer;

    move-result-object p0

    .line 149
    new-instance p1, Ldef/bvz$a;

    invoke-direct {p1, p5}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    check-cast p1, Ljava/util/TimerTask;

    invoke-virtual {p0, p1, p2, p3, p4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;Ljava/util/Date;J)V

    return-object p0
.end method

.method private static final a(Ljava/util/Timer;JJLdef/bxp;)Ljava/util/TimerTask;
    .locals 7
    .param p0    # Ljava/util/Timer;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Timer;",
            "JJ",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/TimerTask;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 36
    new-instance v0, Ldef/bvz$a;

    invoke-direct {v0, p5}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    move-object p5, v0

    check-cast p5, Ljava/util/TimerTask;

    move-object v1, p0

    move-object v2, p5

    move-wide v3, p1

    move-wide v5, p3

    .line 37
    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-object p5
.end method

.method private static final a(Ljava/util/Timer;JLdef/bxp;)Ljava/util/TimerTask;
    .locals 1
    .param p0    # Ljava/util/Timer;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Timer;",
            "J",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/TimerTask;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 14
    new-instance v0, Ldef/bvz$a;

    invoke-direct {v0, p3}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    check-cast v0, Ljava/util/TimerTask;

    .line 15
    invoke-virtual {p0, v0, p1, p2}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-object v0
.end method

.method private static final a(Ljava/util/Timer;Ljava/util/Date;JLdef/bxp;)Ljava/util/TimerTask;
    .locals 1
    .param p0    # Ljava/util/Timer;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Timer;",
            "Ljava/util/Date;",
            "J",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/TimerTask;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 47
    new-instance v0, Ldef/bvz$a;

    invoke-direct {v0, p4}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    check-cast v0, Ljava/util/TimerTask;

    .line 48
    invoke-virtual {p0, v0, p1, p2, p3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;Ljava/util/Date;J)V

    return-object v0
.end method

.method private static final a(Ljava/util/Timer;Ljava/util/Date;Ldef/bxp;)Ljava/util/TimerTask;
    .locals 1
    .param p0    # Ljava/util/Timer;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Timer;",
            "Ljava/util/Date;",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/TimerTask;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 24
    new-instance v0, Ldef/bvz$a;

    invoke-direct {v0, p2}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    check-cast v0, Ljava/util/TimerTask;

    .line 25
    invoke-virtual {p0, v0, p1}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;Ljava/util/Date;)V

    return-object v0
.end method

.method private static final b(Ljava/lang/String;ZJJLdef/bxp;)Ljava/util/Timer;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZJJ",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/Timer;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 119
    invoke-static {p0, p1}, Ldef/bvz;->s(Ljava/lang/String;Z)Ljava/util/Timer;

    move-result-object p0

    .line 120
    new-instance p1, Ldef/bvz$a;

    invoke-direct {p1, p6}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    move-object v1, p1

    check-cast v1, Ljava/util/TimerTask;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    return-object p0
.end method

.method static synthetic b(Ljava/lang/String;ZJJLdef/bxp;ILjava/lang/Object;)Ljava/util/Timer;
    .locals 6
    .annotation build Lkotlin/internal/f;
    .end annotation

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    const/4 p0, 0x0

    .line 118
    check-cast p0, Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    const/4 p1, 0x0

    :cond_1
    and-int/lit8 p7, p7, 0x4

    if-eqz p7, :cond_2

    const-wide/16 p2, 0x0

    :cond_2
    move-wide v2, p2

    .line 151
    invoke-static {p0, p1}, Ldef/bvz;->s(Ljava/lang/String;Z)Ljava/util/Timer;

    move-result-object p0

    .line 152
    new-instance p1, Ldef/bvz$a;

    invoke-direct {p1, p6}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    move-object v1, p1

    check-cast v1, Ljava/util/TimerTask;

    move-object v0, p0

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    return-object p0
.end method

.method private static final b(Ljava/lang/String;ZLjava/util/Date;JLdef/bxp;)Ljava/util/Timer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Date;",
            "J",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/Timer;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 133
    invoke-static {p0, p1}, Ldef/bvz;->s(Ljava/lang/String;Z)Ljava/util/Timer;

    move-result-object p0

    .line 134
    new-instance p1, Ldef/bvz$a;

    invoke-direct {p1, p5}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    check-cast p1, Ljava/util/TimerTask;

    invoke-virtual {p0, p1, p2, p3, p4}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;Ljava/util/Date;J)V

    return-object p0
.end method

.method static synthetic b(Ljava/lang/String;ZLjava/util/Date;JLdef/bxp;ILjava/lang/Object;)Ljava/util/Timer;
    .locals 0
    .annotation build Lkotlin/internal/f;
    .end annotation

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    const/4 p0, 0x0

    .line 132
    check-cast p0, Ljava/lang/String;

    :cond_0
    and-int/lit8 p6, p6, 0x2

    if-eqz p6, :cond_1

    const/4 p1, 0x0

    .line 154
    :cond_1
    invoke-static {p0, p1}, Ldef/bvz;->s(Ljava/lang/String;Z)Ljava/util/Timer;

    move-result-object p0

    .line 155
    new-instance p1, Ldef/bvz$a;

    invoke-direct {p1, p5}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    check-cast p1, Ljava/util/TimerTask;

    invoke-virtual {p0, p1, p2, p3, p4}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;Ljava/util/Date;J)V

    return-object p0
.end method

.method private static final b(Ljava/util/Timer;JJLdef/bxp;)Ljava/util/TimerTask;
    .locals 7
    .param p0    # Ljava/util/Timer;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Timer;",
            "JJ",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/TimerTask;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 59
    new-instance v0, Ldef/bvz$a;

    invoke-direct {v0, p5}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    move-object p5, v0

    check-cast p5, Ljava/util/TimerTask;

    move-object v1, p0

    move-object v2, p5

    move-wide v3, p1

    move-wide v5, p3

    .line 60
    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    return-object p5
.end method

.method private static final b(Ljava/util/Timer;Ljava/util/Date;JLdef/bxp;)Ljava/util/TimerTask;
    .locals 1
    .param p0    # Ljava/util/Timer;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Timer;",
            "Ljava/util/Date;",
            "J",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/TimerTask;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 70
    new-instance v0, Ldef/bvz$a;

    invoke-direct {v0, p4}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    check-cast v0, Ljava/util/TimerTask;

    .line 71
    invoke-virtual {p0, v0, p1, p2, p3}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;Ljava/util/Date;J)V

    return-object v0
.end method

.method private static final d(Ldef/bxp;)Ljava/util/TimerTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bxp<",
            "-",
            "Ljava/util/TimerTask;",
            "Lkotlin/aq;",
            ">;)",
            "Ljava/util/TimerTask;"
        }
    .end annotation

    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 142
    new-instance v0, Ldef/bvz$a;

    invoke-direct {v0, p0}, Ldef/bvz$a;-><init>(Ldef/bxp;)V

    check-cast v0, Ljava/util/TimerTask;

    return-object v0
.end method

.method public static final s(Ljava/lang/String;Z)Ljava/util/Timer;
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    .annotation build Lkotlin/aa;
    .end annotation

    if-nez p0, :cond_0

    .line 78
    new-instance p0, Ljava/util/Timer;

    invoke-direct {p0, p1}, Ljava/util/Timer;-><init>(Z)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0, p0, p1}, Ljava/util/Timer;-><init>(Ljava/lang/String;Z)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method
