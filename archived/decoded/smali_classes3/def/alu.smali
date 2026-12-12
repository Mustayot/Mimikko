.class public abstract Ldef/alu;
.super Ljava/lang/Object;
.source "BaseMediaPlayer.java"

# interfaces
.implements Lcom/jungle/mediaplayer/base/b;
.implements Ldef/alw$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/alu$a;
    }
.end annotation


# static fields
.field protected static final TAG:Ljava/lang/String; = "BaseMediaPlayer"


# instance fields
.field protected aK:Landroid/os/Handler;

.field protected bqK:Ldef/alw;

.field protected bqL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/jungle/mediaplayer/base/c;",
            ">;"
        }
    .end annotation
.end field

.field protected bqM:Lcom/jungle/mediaplayer/base/VideoInfo;

.field protected bqN:I

.field protected bqO:I

.field protected bqP:Z

.field protected bqQ:Z

.field protected bqR:Z

.field protected bqS:Z

.field protected bqT:I

.field protected bqU:I

.field protected bqV:I

.field protected bqW:Z

.field protected bqX:Z

.field protected bqY:Z

.field protected bqZ:Ljava/lang/Runnable;

.field protected mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 69
    new-instance v0, Ldef/alx;

    invoke-direct {v0}, Ldef/alx;-><init>()V

    invoke-direct {p0, p1, v0}, Ldef/alu;-><init>(Landroid/content/Context;Ldef/alw;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ldef/alw;)V
    .locals 2

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/alu;->bqL:Ljava/util/List;

    .line 52
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldef/alu;->aK:Landroid/os/Handler;

    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Ldef/alu;->bqX:Z

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Ldef/alu;->bqY:Z

    .line 222
    new-instance v0, Ldef/alu$1;

    invoke-direct {v0, p0}, Ldef/alu$1;-><init>(Ldef/alu;)V

    iput-object v0, p0, Ldef/alu;->bqZ:Ljava/lang/Runnable;

    .line 73
    iput-object p1, p0, Ldef/alu;->mContext:Landroid/content/Context;

    .line 74
    iput-object p2, p0, Ldef/alu;->bqK:Ldef/alw;

    .line 75
    invoke-virtual {p2, p0}, Ldef/alw;->a(Ldef/alw$a;)V

    .line 76
    invoke-virtual {p2}, Ldef/alw;->Qk()V

    return-void
.end method

.method public static m(IIII)Lcom/jungle/mediaplayer/base/e;
    .locals 3

    if-eqz p2, :cond_3

    if-eqz p3, :cond_3

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    int-to-float v0, p0

    int-to-float v1, p1

    div-float v2, v0, v1

    int-to-float p2, p2

    int-to-float p3, p3

    div-float/2addr p2, p3

    cmpl-float p3, p2, v2

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    cmpl-float p3, v2, p2

    if-lez p3, :cond_2

    mul-float v1, v1, p2

    float-to-int p0, v1

    goto :goto_0

    :cond_2
    div-float/2addr v0, p2

    float-to-int p1, v0

    .line 193
    :goto_0
    new-instance p2, Lcom/jungle/mediaplayer/base/e;

    invoke-direct {p2, p0, p1}, Lcom/jungle/mediaplayer/base/e;-><init>(II)V

    return-object p2

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method protected Bj()V
    .locals 2

    const/4 v0, 0x0

    .line 258
    iput-boolean v0, p0, Ldef/alu;->bqP:Z

    const/4 v0, 0x1

    .line 259
    iput-boolean v0, p0, Ldef/alu;->bqQ:Z

    const-string v0, "BaseMediaPlayer"

    const-string v1, "MediaPlayer Load **Failed**!!"

    .line 260
    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    new-instance v0, Ldef/alu$7;

    invoke-direct {v0, p0}, Ldef/alu$7;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method public PM()Z
    .locals 1

    .line 123
    iget-boolean v0, p0, Ldef/alu;->bqQ:Z

    return v0
.end method

.method public PN()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abstract PR()Z
.end method

.method protected abstract PS()V
.end method

.method protected abstract PT()V
.end method

.method public PU()Ldef/alw;
    .locals 1

    .line 113
    iget-object v0, p0, Ldef/alu;->bqK:Ldef/alw;

    return-object v0
.end method

.method public PV()Z
    .locals 1

    .line 127
    invoke-virtual {p0}, Ldef/alu;->isLoading()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ldef/alu;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public PW()V
    .locals 1

    .line 146
    iget-boolean v0, p0, Ldef/alu;->bqW:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 147
    iput-boolean v0, p0, Ldef/alu;->bqW:Z

    .line 148
    invoke-virtual {p0}, Ldef/alu;->PS()V

    goto :goto_0

    .line 150
    :cond_0
    invoke-virtual {p0}, Ldef/alu;->PT()V

    .line 152
    iget-boolean v0, p0, Ldef/alu;->bqX:Z

    if-eqz v0, :cond_1

    .line 153
    invoke-virtual {p0}, Ldef/alu;->resume()V

    :cond_1
    :goto_0
    return-void
.end method

.method public PX()V
    .locals 0

    .line 160
    invoke-virtual {p0}, Ldef/alu;->pause()V

    return-void
.end method

.method protected PY()V
    .locals 3

    .line 164
    iget v0, p0, Ldef/alu;->bqU:I

    iget v1, p0, Ldef/alu;->bqV:I

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Ldef/alu;->c(IIZ)V

    return-void
.end method

.method protected PZ()V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "MediaPlayer Loading..."

    .line 236
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    new-instance v0, Ldef/alu$5;

    invoke-direct {v0, p0}, Ldef/alu$5;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method protected Qa()V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "MediaPlayer Finish Loading!"

    .line 247
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    new-instance v0, Ldef/alu$6;

    invoke-direct {v0, p0}, Ldef/alu$6;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method protected Qb()V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "MediaPlayer Will Play!"

    .line 288
    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    new-instance v0, Ldef/alu$9;

    invoke-direct {v0, p0}, Ldef/alu$9;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method protected Qc()V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "MediaPlayer Play Current Complete!"

    .line 299
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    new-instance v0, Ldef/alu$10;

    invoke-direct {v0, p0}, Ldef/alu$10;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method protected Qd()V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "Video Start Seek!"

    .line 310
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    new-instance v0, Ldef/alu$11;

    invoke-direct {v0, p0}, Ldef/alu$11;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method protected Qe()V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "Video Seek Complete!"

    .line 321
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    new-instance v0, Ldef/alu$12;

    invoke-direct {v0, p0}, Ldef/alu$12;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method protected Qf()V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "MediaPlayer Paused."

    .line 332
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    new-instance v0, Ldef/alu$2;

    invoke-direct {v0, p0}, Ldef/alu$2;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method protected Qg()V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "MediaPlayer Resumed."

    .line 343
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    new-instance v0, Ldef/alu$3;

    invoke-direct {v0, p0}, Ldef/alu$3;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method protected Qh()V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "MediaPlayer Stopped!"

    .line 354
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    new-instance v0, Ldef/alu$4;

    invoke-direct {v0, p0}, Ldef/alu$4;-><init>(Ldef/alu;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method protected a(Ldef/alu$a;)V
    .locals 2

    .line 230
    iget-object v0, p0, Ldef/alu;->bqL:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 231
    invoke-interface {p1, v1}, Ldef/alu$a;->c(Lcom/jungle/mediaplayer/base/c;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected b(IZLjava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    .line 275
    iput-boolean v0, p0, Ldef/alu;->bqP:Z

    const/4 v1, 0x1

    .line 276
    iput-boolean v1, p0, Ldef/alu;->bqQ:Z

    const-string v2, "BaseMediaPlayer"

    const-string v3, "MediaPlayer Error. what = %d, message = %s."

    const/4 v4, 0x2

    .line 277
    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v0

    aput-object p3, v4, v1

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    new-instance v0, Ldef/alu$8;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/alu$8;-><init>(Ldef/alu;IZLjava/lang/String;)V

    invoke-virtual {p0, v0}, Ldef/alu;->a(Ldef/alu$a;)V

    return-void
.end method

.method public b(Lcom/jungle/mediaplayer/base/VideoInfo;)V
    .locals 3

    const-string v0, "BaseMediaPlayer"

    const-string v1, "Pre-Play Video."

    .line 80
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 82
    iput-boolean v0, p0, Ldef/alu;->bqY:Z

    const/4 v1, 0x1

    .line 83
    iput-boolean v1, p0, Ldef/alu;->bqP:Z

    .line 84
    iput-boolean v0, p0, Ldef/alu;->bqQ:Z

    .line 85
    iput-boolean v0, p0, Ldef/alu;->bqS:Z

    .line 86
    iput-boolean v0, p0, Ldef/alu;->bqR:Z

    .line 87
    iput-object p1, p0, Ldef/alu;->bqM:Lcom/jungle/mediaplayer/base/VideoInfo;

    .line 89
    iget-object p1, p0, Ldef/alu;->aK:Landroid/os/Handler;

    iget-object v0, p0, Ldef/alu;->bqZ:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 90
    iget-object p1, p0, Ldef/alu;->aK:Landroid/os/Handler;

    iget-object v0, p0, Ldef/alu;->bqZ:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f40

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public b(Lcom/jungle/mediaplayer/base/c;)V
    .locals 1

    .line 94
    iget-object v0, p0, Ldef/alu;->bqL:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public c(IIZ)V
    .locals 1

    .line 197
    iget v0, p0, Ldef/alu;->bqU:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Ldef/alu;->bqV:I

    if-ne v0, p2, :cond_0

    if-nez p3, :cond_0

    return-void

    .line 203
    :cond_0
    iput p1, p0, Ldef/alu;->bqU:I

    .line 204
    iput p2, p0, Ldef/alu;->bqV:I

    .line 206
    iget p1, p0, Ldef/alu;->bqU:I

    iget p2, p0, Ldef/alu;->bqV:I

    iget p3, p0, Ldef/alu;->bqN:I

    iget v0, p0, Ldef/alu;->bqO:I

    invoke-static {p1, p2, p3, v0}, Ldef/alu;->m(IIII)Lcom/jungle/mediaplayer/base/e;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 213
    :cond_1
    iget-object p2, p0, Ldef/alu;->bqK:Ldef/alw;

    invoke-virtual {p2}, Ldef/alw;->Ql()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 215
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    .line 216
    iget v0, p1, Lcom/jungle/mediaplayer/base/e;->mWidth:I

    iput v0, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 217
    iget p1, p1, Lcom/jungle/mediaplayer/base/e;->mHeight:I

    iput p1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 218
    invoke-virtual {p2, p3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-void
.end method

.method public destroy()V
    .locals 2

    .line 99
    iget-object v0, p0, Ldef/alu;->aK:Landroid/os/Handler;

    iget-object v1, p0, Ldef/alu;->bqZ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getBufferPercent()I
    .locals 1

    .line 132
    iget v0, p0, Ldef/alu;->bqT:I

    return v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 141
    iget-object v0, p0, Ldef/alu;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 118
    iget-boolean v0, p0, Ldef/alu;->bqP:Z

    return v0
.end method

.method protected m(ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 271
    invoke-virtual {p0, p1, v0, p2}, Ldef/alu;->b(IZLjava/lang/String;)V

    return-void
.end method

.method public setAutoResume(Z)V
    .locals 0

    .line 103
    iput-boolean p1, p0, Ldef/alu;->bqX:Z

    return-void
.end method
