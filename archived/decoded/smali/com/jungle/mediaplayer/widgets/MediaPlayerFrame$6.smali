.class Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;
.super Ljava/lang/Object;
.source "MediaPlayerFrame.java"

# interfaces
.implements Lcom/jungle/mediaplayer/base/f$a;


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

    .line 367
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hs(I)V
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->isLoading()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 381
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-static {v0, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->a(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;I)V

    return-void
.end method
