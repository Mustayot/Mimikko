.class Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;
.super Ljava/lang/Object;
.source "MediaPlayerFrame.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 286
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 289
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    iget-boolean v0, v0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brT:Z

    if-eqz v0, :cond_0

    .line 290
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QH()V

    :cond_0
    return-void
.end method
