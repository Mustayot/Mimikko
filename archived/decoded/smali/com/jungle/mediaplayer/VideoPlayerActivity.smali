.class public Lcom/jungle/mediaplayer/VideoPlayerActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "VideoPlayerActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "VideoPlayerActivity"

.field static final bqr:Ljava/lang/String; = "extra_video_url"

.field static final bqs:Ljava/lang/String; = "is_need_cache"

.field static final bqt:Ljava/lang/String; = "extra_video_name"

.field private static final bqu:Ljava/lang/String; = "save_key_video_info"


# instance fields
.field private bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

.field private bqw:Z

.field private bqx:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqw:Z

    return-void
.end method

.method private PC()V
    .locals 3

    .line 140
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 142
    sget v0, Lcom/jungle/mediaplayer/c$g;->adjust_panel_container:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 143
    sget v1, Lcom/jungle/mediaplayer/c$g;->media_player:I

    invoke-virtual {p0, v1}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    iput-object v1, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    .line 144
    iget-object v1, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {v1, v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->setAdjustPanelContainer(Landroid/widget/FrameLayout;)V

    .line 145
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->setAutoReloadWhenError(Z)V

    .line 146
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    new-instance v2, Lcom/jungle/mediaplayer/VideoPlayerActivity$1;

    invoke-direct {v2, p0}, Lcom/jungle/mediaplayer/VideoPlayerActivity$1;-><init>(Lcom/jungle/mediaplayer/VideoPlayerActivity;)V

    invoke-virtual {v0, v2}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->setPlayerListener(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;)V

    .line 171
    invoke-direct {p0, v1}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bX(Z)V

    return-void
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/VideoPlayerActivity;)Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    return-object p0
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/VideoPlayerActivity;I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->hq(I)V

    return-void
.end method

.method private bW(Z)V
    .locals 1

    .line 123
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqw:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 127
    :cond_0
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqw:Z

    .line 129
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bX(Z)V

    return-void
.end method

.method private bX(Z)V
    .locals 1

    .line 133
    iget-object p1, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {p1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 v0, -0x1

    .line 134
    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 136
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {v0, p1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private hq(I)V
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    new-instance v1, Lcom/jungle/mediaplayer/base/VideoInfo;

    iget-object v2, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqx:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/jungle/mediaplayer/base/VideoInfo;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, p1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->b(Lcom/jungle/mediaplayer/base/VideoInfo;I)V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 113
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 115
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 116
    invoke-direct {p0, v1}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bW(Z)V

    goto :goto_0

    .line 117
    :cond_0
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne p1, v1, :cond_1

    const/4 p1, 0x0

    .line 118
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bW(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 38
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    sget v0, Lcom/jungle/mediaplayer/c$i;->activity_video_player:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->setContentView(I)V

    .line 41
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "extra_video_name"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 42
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 43
    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 45
    :cond_0
    sget v0, Lcom/jungle/mediaplayer/c$j;->player_video_name:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->setTitle(I)V

    .line 48
    :goto_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->PC()V

    .line 49
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "is_need_cache"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 50
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "extra_video_url"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqx:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 52
    invoke-static {p0}, Lcom/jungle/mediaplayer/d;->br(Landroid/content/Context;)Lcom/jungle/mediaplayer/d;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/d;->dj(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqx:Ljava/lang/String;

    :cond_1
    const-string v0, "VideoPlayerActivity"

    .line 54
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onCreate: sourceUrl="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mVideoUrl="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqx:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    const-string v0, "save_key_video_info"

    .line 56
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/jungle/mediaplayer/base/VideoInfo;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_3

    .line 57
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqx:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/jungle/mediaplayer/base/VideoInfo;->PQ()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 58
    invoke-virtual {p1}, Lcom/jungle/mediaplayer/base/VideoInfo;->getCurrentPosition()I

    move-result v2

    .line 59
    :cond_3
    invoke-direct {p0, v2}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->hq(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 107
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    .line 108
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->destroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 95
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onPause()V

    .line 96
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->pause()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 89
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onResume()V

    .line 90
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->resume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 4

    .line 68
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "save_key_video_info"

    .line 69
    new-instance v1, Lcom/jungle/mediaplayer/base/VideoInfo;

    iget-object v2, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqx:Ljava/lang/String;

    iget-object v3, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity;->bqv:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {v3}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->getCurrentPosition()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/jungle/mediaplayer/base/VideoInfo;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 101
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 74
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 76
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x1706

    .line 77
    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_0
    return-void
.end method
