.class Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;
.super Ljava/lang/Object;
.source "MediaPlayerFrame.java"

# interfaces
.implements Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;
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

    .line 313
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public QR()V
    .locals 1

    .line 316
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    iget-object v0, v0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brU:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    iget-object v0, v0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brU:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$a;

    invoke-interface {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$a;->QV()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 320
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QH()V

    return-void
.end method

.method public QS()V
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->isLoading()Z

    move-result v0

    if-nez v0, :cond_1

    .line 326
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 327
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->pause()V

    goto :goto_0

    .line 329
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->resume()V

    :cond_1
    :goto_0
    return-void
.end method

.method public QT()V
    .locals 1

    .line 336
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    iget-object v0, v0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->Rb()V

    return-void
.end method

.method public QU()Z
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->isLoading()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->PM()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public f(IF)V
    .locals 1

    .line 341
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0, p1, p2}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->d(IF)V

    return-void
.end method

.method public g(IF)V
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0, p1, p2}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->e(IF)V

    .line 347
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    iget-object p1, p1, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->Rc()V

    return-void
.end method

.method public getCurrentPosition()I
    .locals 1

    .line 357
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getCurrentPosition()I

    move-result v0

    return v0
.end method
