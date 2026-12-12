.class public Ldef/alv;
.super Ldef/alu;
.source "SystemImplMediaPlayer.java"


# instance fields
.field protected brd:Landroid/media/MediaPlayer;

.field private bre:Ljava/lang/Runnable;

.field private brf:Landroid/media/MediaPlayer$OnPreparedListener;

.field private brg:Landroid/media/MediaPlayer$OnSeekCompleteListener;

.field private brh:Landroid/media/MediaPlayer$OnCompletionListener;

.field private bri:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field private brj:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

.field private brk:Landroid/media/MediaPlayer$OnErrorListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 62
    new-instance v0, Ldef/alx;

    invoke-direct {v0}, Ldef/alx;-><init>()V

    invoke-direct {p0, p1, v0}, Ldef/alv;-><init>(Landroid/content/Context;Ldef/alw;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ldef/alw;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Ldef/alu;-><init>(Landroid/content/Context;Ldef/alw;)V

    .line 243
    new-instance p1, Ldef/alv$1;

    invoke-direct {p1, p0}, Ldef/alv$1;-><init>(Ldef/alv;)V

    iput-object p1, p0, Ldef/alv;->bre:Ljava/lang/Runnable;

    .line 251
    new-instance p1, Ldef/alv$2;

    invoke-direct {p1, p0}, Ldef/alv$2;-><init>(Ldef/alv;)V

    iput-object p1, p0, Ldef/alv;->brf:Landroid/media/MediaPlayer$OnPreparedListener;

    .line 282
    new-instance p1, Ldef/alv$3;

    invoke-direct {p1, p0}, Ldef/alv$3;-><init>(Ldef/alv;)V

    iput-object p1, p0, Ldef/alv;->brg:Landroid/media/MediaPlayer$OnSeekCompleteListener;

    .line 297
    new-instance p1, Ldef/alv$4;

    invoke-direct {p1, p0}, Ldef/alv$4;-><init>(Ldef/alv;)V

    iput-object p1, p0, Ldef/alv;->brh:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 307
    new-instance p1, Ldef/alv$5;

    invoke-direct {p1, p0}, Ldef/alv$5;-><init>(Ldef/alv;)V

    iput-object p1, p0, Ldef/alv;->bri:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    .line 320
    new-instance p1, Ldef/alv$6;

    invoke-direct {p1, p0}, Ldef/alv$6;-><init>(Ldef/alv;)V

    iput-object p1, p0, Ldef/alv;->brj:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    .line 327
    new-instance p1, Ldef/alv$7;

    invoke-direct {p1, p0}, Ldef/alv$7;-><init>(Ldef/alv;)V

    iput-object p1, p0, Ldef/alv;->brk:Landroid/media/MediaPlayer$OnErrorListener;

    return-void
.end method

.method private Qi()V
    .locals 2

    .line 240
    iget-object v0, p0, Ldef/alv;->aK:Landroid/os/Handler;

    iget-object v1, p0, Ldef/alv;->bqZ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private Qj()V
    .locals 2

    .line 272
    iget-object v0, p0, Ldef/alv;->bqM:Lcom/jungle/mediaplayer/base/VideoInfo;

    if-nez v0, :cond_0

    return-void

    .line 276
    :cond_0
    iget-object v0, p0, Ldef/alv;->bqM:Lcom/jungle/mediaplayer/base/VideoInfo;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/base/VideoInfo;->getCurrentPosition()I

    move-result v0

    .line 277
    iget-object v1, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Ldef/alv;->bqR:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Ldef/alv;->bqS:Z

    if-eqz v1, :cond_1

    if-lez v0, :cond_1

    .line 278
    iget-object v1, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_1
    return-void
.end method

.method static synthetic a(Ldef/alv;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ldef/alv;->Qi()V

    return-void
.end method

.method static synthetic b(Ldef/alv;)Ljava/lang/Runnable;
    .locals 0

    .line 56
    iget-object p0, p0, Ldef/alv;->bre:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic c(Ldef/alv;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ldef/alv;->Qj()V

    return-void
.end method

.method private init()V
    .locals 2

    .line 70
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    .line 71
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 72
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ldef/alv;->brk:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 73
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ldef/alv;->brf:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 74
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ldef/alv;->brh:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 75
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ldef/alv;->brg:Landroid/media/MediaPlayer$OnSeekCompleteListener;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnSeekCompleteListener(Landroid/media/MediaPlayer$OnSeekCompleteListener;)V

    .line 76
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ldef/alv;->brj:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    .line 77
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ldef/alv;->bri:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    return-void
.end method


# virtual methods
.method public PR()Z
    .locals 1

    .line 200
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected PS()V
    .locals 2

    .line 215
    iget-boolean v0, p0, Ldef/alv;->bqR:Z

    if-nez v0, :cond_0

    return-void

    .line 220
    :cond_0
    :try_start_0
    iget-object v0, p0, Ldef/alv;->bqK:Ldef/alw;

    iget-object v1, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v1}, Ldef/alw;->a(Landroid/media/MediaPlayer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 222
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 225
    :goto_0
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setScreenOnWhilePlaying(Z)V

    .line 226
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 227
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 229
    invoke-direct {p0}, Ldef/alv;->Qj()V

    return-void
.end method

.method protected PT()V
    .locals 2

    .line 234
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 235
    iget-object v0, p0, Ldef/alv;->bqK:Ldef/alw;

    iget-object v1, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v1}, Ldef/alw;->b(Landroid/media/MediaPlayer;)V

    :cond_0
    return-void
.end method

.method public b(Lcom/jungle/mediaplayer/base/VideoInfo;)V
    .locals 3

    .line 82
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {p0}, Ldef/alv;->destroy()V

    .line 86
    :cond_0
    invoke-direct {p0}, Ldef/alv;->init()V

    .line 87
    invoke-super {p0, p1}, Ldef/alu;->b(Lcom/jungle/mediaplayer/base/VideoInfo;)V

    const-string v0, "BaseMediaPlayer"

    const-string v1, "Reset MediaPlayer!"

    .line 90
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 92
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 95
    :try_start_0
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ldef/alv;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/jungle/mediaplayer/base/VideoInfo;->PQ()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 97
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const-string v0, "BaseMediaPlayer"

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Prepare MediaPlayer! url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/jungle/mediaplayer/base/VideoInfo;->PQ()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    :try_start_1
    iget-object p1, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 110
    invoke-virtual {p0}, Ldef/alv;->Qb()V

    .line 111
    invoke-virtual {p0}, Ldef/alv;->PZ()V

    return-void

    :catch_1
    move-exception p1

    .line 105
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, -0x1

    const/4 v0, 0x0

    const-string v1, "Video PrepareAsync FAILED! Video might be damaged!!"

    .line 106
    invoke-virtual {p0, p1, v0, v1}, Ldef/alv;->b(IZLjava/lang/String;)V

    return-void
.end method

.method public destroy()V
    .locals 2

    .line 185
    invoke-super {p0}, Ldef/alu;->destroy()V

    .line 187
    invoke-direct {p0}, Ldef/alv;->Qi()V

    .line 188
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {p0}, Ldef/alv;->stop()V

    .line 191
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 192
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 193
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 194
    iput-object v1, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    :cond_0
    return-void
.end method

.method public getCurrentPosition()I
    .locals 1

    .line 180
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getDuration()I
    .locals 1

    .line 175
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPaused()Z
    .locals 1

    .line 210
    iget-boolean v0, p0, Ldef/alv;->bqY:Z

    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .line 205
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public pause()V
    .locals 1

    .line 116
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Ldef/alv;->bqR:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 120
    :cond_0
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 121
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    const/4 v0, 0x1

    .line 122
    iput-boolean v0, p0, Ldef/alv;->bqY:Z

    .line 123
    invoke-virtual {p0}, Ldef/alv;->Qf()V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public resume()V
    .locals 3

    const-string v0, "BaseMediaPlayer"

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "resume: mMediaPlayer="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mMediaPlayerIsPrepared="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Ldef/alv;->bqR:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isRenderValid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/alv;->bqK:Ldef/alw;

    .line 131
    invoke-virtual {v2}, Ldef/alw;->Qn()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 129
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/alv;->bqR:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/alv;->bqK:Ldef/alw;

    invoke-virtual {v0}, Ldef/alw;->Qn()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 135
    iput-boolean v0, p0, Ldef/alv;->bqY:Z

    .line 136
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 137
    invoke-virtual {p0}, Ldef/alv;->Qg()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public seekTo(I)V
    .locals 3

    .line 155
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 160
    :cond_0
    iput-boolean v0, p0, Ldef/alv;->bqY:Z

    .line 161
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 162
    iget-object p1, p0, Ldef/alv;->aK:Landroid/os/Handler;

    iget-object v0, p0, Ldef/alv;->bre:Ljava/lang/Runnable;

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public setVolume(F)V
    .locals 1

    .line 168
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_0
    return-void
.end method

.method public stop()V
    .locals 1

    .line 142
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 146
    iput-boolean v0, p0, Ldef/alv;->bqY:Z

    .line 147
    iput-boolean v0, p0, Ldef/alv;->bqR:Z

    .line 148
    iget-object v0, p0, Ldef/alv;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 150
    invoke-virtual {p0}, Ldef/alv;->Qh()V

    return-void
.end method
