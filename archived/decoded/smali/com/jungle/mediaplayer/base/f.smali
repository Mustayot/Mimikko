.class public Lcom/jungle/mediaplayer/base/f;
.super Landroid/view/OrientationEventListener;
.source "ScreenOrientationSwitcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jungle/mediaplayer/base/f$a;
    }
.end annotation


# static fields
.field private static final bqD:J = 0xbb8L


# instance fields
.field private bqE:Z

.field private bqF:I

.field private bqG:J

.field private bqH:Z

.field private bqI:Lcom/jungle/mediaplayer/base/f$a;

.field private mContextRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 48
    invoke-direct {p0, p1}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/base/f;->bqE:Z

    const/4 v0, -0x1

    .line 41
    iput v0, p0, Lcom/jungle/mediaplayer/base/f;->bqF:I

    const-wide/16 v0, 0x0

    .line 42
    iput-wide v0, p0, Lcom/jungle/mediaplayer/base/f;->bqG:J

    const/4 v0, 0x1

    .line 43
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/base/f;->bqH:Z

    .line 49
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/base/f;->mContextRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 53
    invoke-direct {p0, p1, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;I)V

    const/4 p2, 0x0

    .line 40
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/base/f;->bqE:Z

    const/4 p2, -0x1

    .line 41
    iput p2, p0, Lcom/jungle/mediaplayer/base/f;->bqF:I

    const-wide/16 v0, 0x0

    .line 42
    iput-wide v0, p0, Lcom/jungle/mediaplayer/base/f;->bqG:J

    const/4 p2, 0x1

    .line 43
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/base/f;->bqH:Z

    .line 54
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/base/f;->mContextRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private PP()Z
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/f;->mContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 77
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "accelerometer_rotation"

    invoke-static {v0, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 80
    invoke-virtual {v0}, Landroid/provider/Settings$SettingNotFoundException;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method


# virtual methods
.method public PO()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/jungle/mediaplayer/base/f;->bqF:I

    return v0
.end method

.method public a(Lcom/jungle/mediaplayer/base/f$a;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/jungle/mediaplayer/base/f;->bqI:Lcom/jungle/mediaplayer/base/f$a;

    return-void
.end method

.method public onOrientationChanged(I)V
    .locals 8

    .line 88
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/base/f;->bqH:Z

    if-nez v0, :cond_0

    return-void

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/f;->mContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-eqz v0, :cond_d

    .line 93
    instance-of v1, v0, Landroid/app/Activity;

    if-nez v1, :cond_1

    goto :goto_3

    .line 97
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 98
    iget-wide v3, p0, Lcom/jungle/mediaplayer/base/f;->bqG:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0xbb8

    cmp-long v7, v3, v5

    if-lez v7, :cond_2

    .line 99
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/f;->PP()Z

    move-result v3

    iput-boolean v3, p0, Lcom/jungle/mediaplayer/base/f;->bqE:Z

    .line 100
    iput-wide v1, p0, Lcom/jungle/mediaplayer/base/f;->bqG:J

    .line 103
    :cond_2
    iget-boolean v1, p0, Lcom/jungle/mediaplayer/base/f;->bqE:Z

    if-nez v1, :cond_3

    return-void

    :cond_3
    const/4 v1, -0x1

    if-ne p1, v1, :cond_4

    return-void

    :cond_4
    const/16 v2, 0x15e

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gt p1, v2, :cond_8

    const/16 v2, 0xa

    if-ge p1, v2, :cond_5

    goto :goto_0

    :cond_5
    const/16 v2, 0x50

    if-le p1, v2, :cond_6

    const/16 v2, 0x64

    if-ge p1, v2, :cond_6

    const/16 p1, 0x8

    goto :goto_1

    :cond_6
    const/16 v2, 0x104

    if-le p1, v2, :cond_7

    const/16 v2, 0x118

    if-ge p1, v2, :cond_7

    const/4 p1, 0x0

    goto :goto_1

    :cond_7
    return-void

    :cond_8
    :goto_0
    const/4 p1, 0x1

    .line 122
    :goto_1
    iget v2, p0, Lcom/jungle/mediaplayer/base/f;->bqF:I

    if-ne p1, v2, :cond_9

    return-void

    .line 126
    :cond_9
    iget v2, p0, Lcom/jungle/mediaplayer/base/f;->bqF:I

    if-eq v2, v1, :cond_a

    const/4 v3, 0x1

    .line 127
    :cond_a
    iput p1, p0, Lcom/jungle/mediaplayer/base/f;->bqF:I

    if-eqz v3, :cond_c

    .line 130
    iget-object v1, p0, Lcom/jungle/mediaplayer/base/f;->bqI:Lcom/jungle/mediaplayer/base/f$a;

    if-eqz v1, :cond_b

    .line 131
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/f;->bqI:Lcom/jungle/mediaplayer/base/f$a;

    invoke-interface {v0, p1}, Lcom/jungle/mediaplayer/base/f$a;->hs(I)V

    goto :goto_2

    .line 133
    :cond_b
    check-cast v0, Landroid/app/Activity;

    .line 134
    invoke-virtual {v0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :cond_c
    :goto_2
    return-void

    :cond_d
    :goto_3
    return-void
.end method

.method public setEnableAutoRotation(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/base/f;->bqH:Z

    return-void
.end method
