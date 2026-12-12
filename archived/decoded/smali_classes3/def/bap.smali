.class public Ldef/bap;
.super Ljava/lang/Object;
.source "DateUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static eM(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 18
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 19
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 20
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Ldef/bak$c;->CurrentTimes:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0xb

    .line 21
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/4 v2, 0x4

    if-ge v0, v2, :cond_0

    const/4 v0, 0x0

    .line 24
    aget-object p0, p0, v0

    goto :goto_0

    :cond_0
    const/4 v3, 0x6

    if-ge v0, v3, :cond_1

    const/4 v0, 0x1

    .line 26
    aget-object p0, p0, v0

    goto :goto_0

    :cond_1
    if-ge v0, v1, :cond_2

    const/4 v0, 0x2

    .line 28
    aget-object p0, p0, v0

    goto :goto_0

    :cond_2
    const/16 v1, 0xd

    if-ge v0, v1, :cond_3

    const/4 v0, 0x3

    .line 30
    aget-object p0, p0, v0

    goto :goto_0

    :cond_3
    const/16 v1, 0x10

    if-ge v0, v1, :cond_4

    .line 32
    aget-object p0, p0, v2

    goto :goto_0

    :cond_4
    const/4 v0, 0x5

    .line 34
    aget-object p0, p0, v0

    :goto_0
    return-object p0
.end method
