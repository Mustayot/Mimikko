.class Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$2;
.super Ljava/lang/Object;
.source "PlayerTopControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bsL:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$2;->bsL:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$2;->bsL:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->a(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;Z)V

    return-void
.end method
