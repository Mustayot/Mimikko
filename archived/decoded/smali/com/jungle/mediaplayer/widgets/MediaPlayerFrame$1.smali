.class Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$1;
.super Ljava/lang/Object;
.source "MediaPlayerFrame.java"

# interfaces
.implements Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->Qz()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$1;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public QP()V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$1;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$1;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->pause()V

    goto :goto_0

    .line 128
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$1;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->resume()V

    :goto_0
    return-void
.end method

.method public QQ()V
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$1;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$1;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    iget-boolean v1, v1, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->ca(Z)V

    return-void
.end method
