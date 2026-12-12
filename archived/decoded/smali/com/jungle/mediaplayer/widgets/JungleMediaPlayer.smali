.class public Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;
.super Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;
.source "JungleMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;,
        Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "JungleMediaPlayer"


# instance fields
.field private brA:Z

.field private brB:Z

.field private brC:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;

.field private brD:Ljava/lang/Runnable;

.field private brE:Lcom/jungle/mediaplayer/base/c;

.field private bry:Ldef/alu;

.field private brz:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    .line 75
    check-cast v0, Landroid/util/AttributeSet;

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 79
    invoke-direct {p0, p1, p2, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 69
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brA:Z

    .line 70
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brB:Z

    .line 133
    new-instance p2, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$2;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$2;-><init>(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brD:Ljava/lang/Runnable;

    .line 141
    new-instance p2, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;-><init>(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brE:Lcom/jungle/mediaplayer/base/c;

    .line 84
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->init(Landroid/content/Context;)V

    return-void
.end method

.method private PC()V
    .locals 2

    .line 114
    sget v0, Lcom/jungle/mediaplayer/c$g;->player_surface:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    .line 115
    new-instance v1, Ldef/aly;

    invoke-direct {v1, v0}, Ldef/aly;-><init>(Landroid/view/SurfaceView;)V

    invoke-virtual {p0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->a(Ldef/alw;)Ldef/alu;

    move-result-object v0

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    .line 116
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brE:Lcom/jungle/mediaplayer/base/c;

    invoke-virtual {v0, v1}, Ldef/alu;->b(Lcom/jungle/mediaplayer/base/c;)V

    .line 117
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->setMediaPlayer(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    return-void
.end method

.method private QA()V
    .locals 2

    .line 235
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->QO()V

    .line 236
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->QW()V

    .line 237
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brK:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->QW()V

    .line 238
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brD:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 240
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brC:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;

    iget-object v0, v0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;->bqM:Lcom/jungle/mediaplayer/base/VideoInfo;

    invoke-static {v0}, Lcom/jungle/mediaplayer/base/VideoInfo;->a(Lcom/jungle/mediaplayer/base/VideoInfo;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 241
    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bY(Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 245
    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bY(Z)V

    .line 246
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brC:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;

    iget-object v1, v1, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;->bqM:Lcom/jungle/mediaplayer/base/VideoInfo;

    invoke-virtual {v0, v1}, Ldef/alu;->b(Lcom/jungle/mediaplayer/base/VideoInfo;)V

    .line 247
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brC:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;

    iget v0, v0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;->brG:I

    if-lez v0, :cond_1

    .line 248
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->QN()V

    :cond_1
    return-void
.end method

.method private Qz()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brM:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->QZ()V

    .line 101
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->QZ()V

    .line 103
    sget v0, Lcom/jungle/mediaplayer/c$g;->loading_error_container:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$1;

    invoke-direct {v1, p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$1;-><init>(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brz:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;

    return-object p0
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brB:Z

    return p1
.end method

.method static synthetic b(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brB:Z

    return p0
.end method

.method static synthetic c(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brA:Z

    return p0
.end method

.method static synthetic d(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)Ljava/lang/Runnable;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brD:Ljava/lang/Runnable;

    return-object p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 2

    .line 88
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 92
    :cond_0
    sget v0, Lcom/jungle/mediaplayer/c$i;->layout_jungle_media_player:I

    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->getMediaRootLayout()Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-static {p1, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 94
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->Qz()V

    .line 95
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->PC()V

    .line 96
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->requestFocus()Z

    return-void
.end method


# virtual methods
.method public PM()Z
    .locals 1

    .line 327
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->PM()Z

    move-result v0

    return v0
.end method

.method public PN()Z
    .locals 1

    .line 282
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->PN()Z

    move-result v0

    return v0
.end method

.method public PR()Z
    .locals 1

    .line 257
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->PR()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected QB()Z
    .locals 2

    .line 351
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->getCurrentPosition()I

    move-result v0

    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brC:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;

    iget v1, v1, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;->brG:I

    mul-int/lit16 v1, v1, 0x3e8

    if-lt v0, v1, :cond_0

    .line 352
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->stop()V

    .line 353
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brz:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;

    invoke-interface {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;->QE()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public QC()V
    .locals 1

    .line 388
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brz:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;

    invoke-interface {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;->PD()V

    return-void
.end method

.method public QD()Landroid/graphics/Bitmap;
    .locals 1

    .line 393
    invoke-super {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QD()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method protected a(Ldef/alw;)Ldef/alu;
    .locals 2

    .line 121
    new-instance v0, Ldef/alv;

    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ldef/alv;-><init>(Landroid/content/Context;Ldef/alw;)V

    return-object v0
.end method

.method public a(Lcom/jungle/mediaplayer/base/VideoInfo;II)V
    .locals 0

    .line 229
    invoke-virtual {p1, p2}, Lcom/jungle/mediaplayer/base/VideoInfo;->ht(I)V

    .line 230
    new-instance p2, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;

    invoke-direct {p2, p1, p3}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;-><init>(Lcom/jungle/mediaplayer/base/VideoInfo;I)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brC:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;

    .line 231
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->QA()V

    return-void
.end method

.method protected aW(II)V
    .locals 2

    .line 342
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Ldef/alu;->c(IIZ)V

    return-void
.end method

.method public b(Lcom/jungle/mediaplayer/base/VideoInfo;I)V
    .locals 1

    const/4 v0, 0x0

    .line 225
    invoke-virtual {p0, p1, p2, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->a(Lcom/jungle/mediaplayer/base/VideoInfo;II)V

    return-void
.end method

.method public b(Lcom/jungle/mediaplayer/base/c;)V
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0, p1}, Ldef/alu;->b(Lcom/jungle/mediaplayer/base/c;)V

    return-void
.end method

.method public c(Lcom/jungle/mediaplayer/base/VideoInfo;)V
    .locals 1

    const/4 v0, 0x0

    .line 221
    invoke-virtual {p0, p1, v0, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->a(Lcom/jungle/mediaplayer/base/VideoInfo;II)V

    return-void
.end method

.method protected d(IF)V
    .locals 3

    .line 362
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brI:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p2, v0

    .line 363
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->getDuration()I

    move-result v0

    int-to-float v1, v0

    mul-float v1, v1, p2

    float-to-int p2, v1

    add-int/2addr p1, p2

    const/4 v1, 0x0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    if-le p1, v0, :cond_1

    move p1, v0

    .line 374
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brK:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    if-lez p2, :cond_2

    const/4 v1, 0x1

    :cond_2
    invoke-virtual {v2, v1, p1, v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->a(ZII)V

    .line 375
    iget-object p2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {p2, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->hy(I)V

    return-void
.end method

.method public destroy()V
    .locals 1

    .line 214
    invoke-super {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->destroy()V

    .line 216
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brD:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 217
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->destroy()V

    return-void
.end method

.method protected e(IF)V
    .locals 0

    .line 380
    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->seekTo(I)V

    .line 381
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_0

    .line 382
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->resume()V

    :cond_0
    return-void
.end method

.method public getBufferPercent()I
    .locals 1

    .line 292
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->getBufferPercent()I

    move-result v0

    return v0
.end method

.method public getCurrentPosition()I
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->getCurrentPosition()I

    move-result v0

    return v0
.end method

.method public getDuration()I
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->getDuration()I

    move-result v0

    return v0
.end method

.method public isLoading()Z
    .locals 1

    .line 322
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->isLoading()Z

    move-result v0

    return v0
.end method

.method public isPaused()Z
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->isPaused()Z

    move-result v0

    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .line 277
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected l(ZZ)V
    .locals 1

    .line 337
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brz:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;

    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brQ:Z

    invoke-interface {p1, v0, p2}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;->m(ZZ)V

    return-void
.end method

.method public pause()V
    .locals 2

    .line 297
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "JungleMediaPlayer"

    const-string v1, "pause: "

    .line 300
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->pause()V

    return-void
.end method

.method public resume()V
    .locals 2

    .line 306
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "JungleMediaPlayer"

    const-string v1, "resume: "

    .line 309
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->resume()V

    return-void
.end method

.method public seekTo(I)V
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0, p1}, Ldef/alu;->seekTo(I)V

    return-void
.end method

.method public setAutoReloadWhenError(Z)V
    .locals 0

    .line 130
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brA:Z

    return-void
.end method

.method public setAutoResume(Z)V
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0, p1}, Ldef/alu;->setAutoResume(Z)V

    return-void
.end method

.method public setPlayerListener(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;)V
    .locals 1

    .line 125
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brz:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;

    .line 126
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0, p1}, Ldef/alu;->b(Lcom/jungle/mediaplayer/base/c;)V

    return-void
.end method

.method public setVolume(F)V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0, p1}, Ldef/alu;->setVolume(F)V

    return-void
.end method

.method public stop()V
    .locals 2

    .line 315
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->QO()V

    const-string v0, "JungleMediaPlayer"

    const-string v1, "stop: "

    .line 316
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bry:Ldef/alu;

    invoke-virtual {v0}, Ldef/alu;->stop()V

    return-void
.end method
