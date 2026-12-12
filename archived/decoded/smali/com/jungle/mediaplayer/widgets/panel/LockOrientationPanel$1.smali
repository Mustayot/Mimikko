.class Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$1;
.super Ljava/lang/Object;
.source "LockOrientationPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bsS:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$1;->bsS:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$1;->bsS:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->setVisibility(I)V

    return-void
.end method
