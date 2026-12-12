.class public Ldef/bvl;
.super Ljava/lang/Object;


# static fields
.field public static final a:J = -0x1L

.field static b:J = -0x1L


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aMo()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static aMp()J
    .locals 5

    sget-wide v0, Ldef/bvl;->b:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ldef/bvl;->aMt()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    sget-wide v0, Ldef/bvl;->b:J

    :goto_0
    return-wide v0
.end method

.method public static aMq()J
    .locals 2

    invoke-static {}, Ldef/bvl;->aMt()J

    move-result-wide v0

    sput-wide v0, Ldef/bvl;->b:J

    return-wide v0
.end method

.method public static aMr()V
    .locals 2

    const-wide/16 v0, -0x1

    sput-wide v0, Ldef/bvl;->b:J

    return-void
.end method

.method public static aMs()J
    .locals 4

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public static aMt()J
    .locals 4

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public static dh(J)V
    .locals 0

    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static di(J)V
    .locals 0

    sput-wide p0, Ldef/bvl;->b:J

    return-void
.end method

.method public static exit(I)V
    .locals 0

    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void
.end method
