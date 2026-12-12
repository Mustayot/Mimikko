.class Lcom/jungle/mediaplayer/VideoPlayerActivity$1;
.super Lcom/jungle/mediaplayer/widgets/a;
.source "VideoPlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jungle/mediaplayer/VideoPlayerActivity;->PC()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bqy:Lcom/jungle/mediaplayer/VideoPlayerActivity;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/VideoPlayerActivity;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity$1;->bqy:Lcom/jungle/mediaplayer/VideoPlayerActivity;

    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/a;-><init>()V

    return-void
.end method


# virtual methods
.method public PD()V
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity$1;->bqy:Lcom/jungle/mediaplayer/VideoPlayerActivity;

    invoke-static {v0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->a(Lcom/jungle/mediaplayer/VideoPlayerActivity;)Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->isFullscreen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity$1;->bqy:Lcom/jungle/mediaplayer/VideoPlayerActivity;

    invoke-static {v0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->a(Lcom/jungle/mediaplayer/VideoPlayerActivity;)Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->ca(Z)V

    return-void

    .line 154
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity$1;->bqy:Lcom/jungle/mediaplayer/VideoPlayerActivity;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->finish()V

    return-void
.end method

.method public a(IZLjava/lang/String;)V
    .locals 0

    .line 167
    invoke-super {p0, p1, p2, p3}, Lcom/jungle/mediaplayer/widgets/a;->a(IZLjava/lang/String;)V

    return-void
.end method

.method public hr(I)V
    .locals 1

    .line 159
    invoke-super {p0, p1}, Lcom/jungle/mediaplayer/widgets/a;->hr(I)V

    const-string p1, "VideoPlayerActivity"

    const-string v0, "onReplayMedia..."

    .line 160
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    iget-object p1, p0, Lcom/jungle/mediaplayer/VideoPlayerActivity$1;->bqy:Lcom/jungle/mediaplayer/VideoPlayerActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/jungle/mediaplayer/VideoPlayerActivity;->a(Lcom/jungle/mediaplayer/VideoPlayerActivity;I)V

    return-void
.end method
