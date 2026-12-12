.class public Ldef/bhq;
.super Ljava/lang/Object;
.source "ThrottleHelper.java"


# static fields
.field private static cTH:J

.field private static cTI:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static auf()Z
    .locals 7

    .line 20
    invoke-static {}, Ldef/bhq;->auh()J

    move-result-wide v0

    .line 21
    sget-wide v2, Ldef/bhq;->cTH:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    .line 23
    sput-wide v0, Ldef/bhq;->cTH:J

    const/4 v0, 0x1

    return v0

    .line 26
    :cond_0
    sput-wide v0, Ldef/bhq;->cTH:J

    const/4 v0, 0x0

    return v0
.end method

.method public static aug()Z
    .locals 7

    .line 35
    invoke-static {}, Ldef/bhq;->auh()J

    move-result-wide v0

    .line 36
    sget-wide v2, Ldef/bhq;->cTI:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    const/4 v0, 0x1

    return v0

    .line 39
    :cond_0
    sput-wide v0, Ldef/bhq;->cTI:J

    const/4 v0, 0x0

    return v0
.end method

.method public static auh()J
    .locals 2

    .line 72
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public static cD(J)Z
    .locals 5

    .line 48
    invoke-static {}, Ldef/bhq;->auh()J

    move-result-wide v0

    .line 49
    sget-wide v2, Ldef/bhq;->cTI:J

    sub-long v2, v0, v2

    cmp-long v4, v2, p0

    if-gez v4, :cond_0

    const/4 p0, 0x1

    return p0

    .line 52
    :cond_0
    sput-wide v0, Ldef/bhq;->cTI:J

    const/4 p0, 0x0

    return p0
.end method

.method public static cE(J)Z
    .locals 5

    .line 61
    invoke-static {}, Ldef/bhq;->auh()J

    move-result-wide v0

    .line 62
    sget-wide v2, Ldef/bhq;->cTH:J

    sub-long v2, v0, v2

    cmp-long v4, v2, p0

    if-gez v4, :cond_0

    .line 64
    sput-wide v0, Ldef/bhq;->cTH:J

    const/4 p0, 0x1

    return p0

    .line 67
    :cond_0
    sput-wide v0, Ldef/bhq;->cTH:J

    const/4 p0, 0x0

    return p0
.end method
