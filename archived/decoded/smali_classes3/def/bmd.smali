.class public Ldef/bmd;
.super Ljava/lang/Object;
.source "VipRequestUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "VipRequestUtil"

.field private static dmn:Ldef/blo; = null

.field private static final dvP:J = 0x5265c00L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hs(Landroid/content/Context;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 25
    sget-object v0, Ldef/bmd;->dmn:Ldef/blo;

    if-nez v0, :cond_0

    .line 26
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p0

    const-class v0, Ldef/blo;

    invoke-virtual {p0, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/blo;

    sput-object p0, Ldef/bmd;->dmn:Ldef/blo;

    :cond_0
    return-void
.end method

.method public static ht(Landroid/content/Context;)V
    .locals 8
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "VipRequestUtil"

    const-string v1, "requestVipStatus"

    .line 31
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-static {p0}, Ldef/bmd;->hs(Landroid/content/Context;)V

    .line 33
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 37
    :cond_0
    invoke-static {p0}, Ldef/bhc;->bf(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1

    return-void

    .line 41
    :cond_1
    invoke-static {}, Lcom/mimikko/common/b;->Xn()J

    move-result-wide v0

    .line 42
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long v4, v2, v0

    .line 43
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/32 v6, 0x5265c00

    cmp-long p0, v4, v6

    if-gez p0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    const-string v4, "VipRequestUtil"

    .line 44
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " checked time = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " check time = "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ischecked = "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_3

    return-void

    :cond_3
    const-string p0, "VipRequestUtil"

    const-string v0, " need check vip status"

    .line 48
    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    sget-object p0, Ldef/bmd;->dmn:Ldef/blo;

    invoke-interface {p0}, Ldef/blo;->aCC()Lio/reactivex/Observable;

    move-result-object p0

    new-instance v0, Ldef/bmd$1;

    invoke-direct {v0, v2, v3}, Ldef/bmd$1;-><init>(J)V

    invoke-static {p0, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method
