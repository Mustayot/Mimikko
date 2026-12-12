.class Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$2;
.super Ljava/lang/Object;
.source "MediaPlayerFrame.java"

# interfaces
.implements Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QG()V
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

    .line 156
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$2;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cb(Z)V
    .locals 1

    if-eqz p1, :cond_0

    return-void

    .line 163
    :cond_0
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$2;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    iget-object p1, p1, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brJ:Lcom/jungle/mediaplayer/base/f;

    invoke-virtual {p1}, Lcom/jungle/mediaplayer/base/f;->PO()I

    move-result p1

    .line 164
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$2;->brZ:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-static {v0, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->a(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;I)V

    return-void
.end method
