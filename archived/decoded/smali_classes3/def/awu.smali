.class public Ldef/awu;
.super Ljava/lang/Object;
.source "MediaHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/awu$a;
    }
.end annotation


# static fields
.field private static final bZn:F = 1.0f

.field private static final bZo:F = 0.0f

.field private static final bZp:F = 0.5f

.field private static final bZq:I = 0x1

.field private static final bZr:I = 0x32


# instance fields
.field private bZl:Landroid/media/MediaPlayer;

.field private bZm:Z

.field private bZs:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Ldef/awu;->bZm:Z

    return-void
.end method

.method static synthetic a(Ldef/awu;)F
    .locals 0

    .line 13
    iget p0, p0, Ldef/awu;->bZs:F

    return p0
.end method

.method static synthetic a(Ldef/awu;F)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Ldef/awu;->aW(F)V

    return-void
.end method

.method private aW(F)V
    .locals 2

    .line 143
    invoke-direct {p0}, Ldef/awu;->adG()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 147
    :cond_0
    iget v0, p0, Ldef/awu;->bZs:F

    add-float/2addr v0, p1

    iput v0, p0, Ldef/awu;->bZs:F

    .line 150
    iget p1, p0, Ldef/awu;->bZs:F

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    goto :goto_0

    :cond_1
    iget v0, p0, Ldef/awu;->bZs:F

    :goto_0
    iput v0, p0, Ldef/awu;->bZs:F

    .line 152
    iget p1, p0, Ldef/awu;->bZs:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    goto :goto_1

    :cond_2
    iget v0, p0, Ldef/awu;->bZs:F

    :goto_1
    iput v0, p0, Ldef/awu;->bZs:F

    .line 154
    iget-object p1, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    iget v0, p0, Ldef/awu;->bZs:F

    iget v1, p0, Ldef/awu;->bZs:F

    invoke-virtual {p1, v0, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    return-void
.end method

.method private adG()Z
    .locals 1

    .line 36
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public a(Ldef/awu$a;)V
    .locals 7

    .line 111
    invoke-virtual {p0}, Ldef/awu;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 114
    iput v0, p0, Ldef/awu;->bZs:F

    const/4 v0, 0x0

    .line 116
    invoke-direct {p0, v0}, Ldef/awu;->aW(F)V

    .line 118
    new-instance v1, Ljava/util/Timer;

    const/4 v0, 0x1

    invoke-direct {v1, v0}, Ljava/util/Timer;-><init>(Z)V

    .line 119
    new-instance v2, Ldef/awu$2;

    invoke-direct {v2, p0, p1, v1}, Ldef/awu$2;-><init>(Ldef/awu;Ldef/awu$a;Ljava/util/Timer;)V

    const-wide/16 v3, 0x1

    const-wide/16 v5, 0x32

    .line 133
    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method public adF()V
    .locals 1

    const/4 v0, 0x0

    .line 137
    invoke-virtual {p0, v0}, Ldef/awu;->a(Ldef/awu$a;)V

    return-void
.end method

.method public adH()V
    .locals 7

    const/high16 v0, 0x3f000000    # 0.5f

    .line 86
    iput v0, p0, Ldef/awu;->bZs:F

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, v0}, Ldef/awu;->aW(F)V

    .line 90
    invoke-virtual {p0}, Ldef/awu;->start()V

    .line 92
    new-instance v1, Ljava/util/Timer;

    const/4 v0, 0x1

    invoke-direct {v1, v0}, Ljava/util/Timer;-><init>(Z)V

    .line 93
    new-instance v2, Ldef/awu$1;

    invoke-direct {v2, p0, v1}, Ldef/awu$1;-><init>(Ldef/awu;Ljava/util/Timer;)V

    const-wide/16 v3, 0x1

    const-wide/16 v5, 0x1

    .line 103
    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method public adI()Landroid/media/MediaPlayer;
    .locals 1

    .line 158
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method public isLooping()Z
    .locals 1

    .line 67
    invoke-direct {p0}, Ldef/awu;->adG()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isLooping()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .line 63
    invoke-direct {p0}, Ldef/awu;->adG()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public pause()V
    .locals 1

    .line 57
    invoke-direct {p0}, Ldef/awu;->adG()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/awu;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    :cond_0
    return-void
.end method

.method public recycle()V
    .locals 1

    .line 72
    invoke-direct {p0}, Ldef/awu;->adG()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 74
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 75
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    :cond_0
    return-void
.end method

.method public s(Landroid/content/Context;I)V
    .locals 0

    .line 40
    invoke-static {p1, p2}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    iput-object p1, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    return-void
.end method

.method public setLooping(Z)V
    .locals 0

    .line 45
    iput-boolean p1, p0, Ldef/awu;->bZm:Z

    return-void
.end method

.method public setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    .locals 1

    .line 162
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    :cond_0
    return-void
.end method

.method public start()V
    .locals 2

    .line 49
    invoke-direct {p0}, Ldef/awu;->adG()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/awu;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 50
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    iget-boolean v1, p0, Ldef/awu;->bZm:Z

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 51
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 52
    iget-object v0, p0, Ldef/awu;->bZl:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    :cond_0
    return-void
.end method
