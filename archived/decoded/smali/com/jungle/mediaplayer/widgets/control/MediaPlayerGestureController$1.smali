.class Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$1;
.super Ljava/lang/Object;
.source "MediaPlayerGestureController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$1;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$1;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->a(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;->QR()V

    return-void
.end method
