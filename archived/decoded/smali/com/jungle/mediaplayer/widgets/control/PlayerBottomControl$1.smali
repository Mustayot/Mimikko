.class Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;
.super Ljava/lang/Object;
.source "PlayerBottomControl.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->hx(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 93
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->a(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 94
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->b(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->setVolume(F)V

    goto :goto_0

    .line 96
    :cond_0
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->b(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->setVolume(F)V

    .line 99
    :goto_0
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->a(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->a(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;Z)Z

    .line 100
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->c(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->a(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Lcom/jungle/mediaplayer/c$f;->ic_player_volume_off_white:I

    goto :goto_1

    :cond_1
    sget v0, Lcom/jungle/mediaplayer/c$f;->ic_player_volume_white:I

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method
