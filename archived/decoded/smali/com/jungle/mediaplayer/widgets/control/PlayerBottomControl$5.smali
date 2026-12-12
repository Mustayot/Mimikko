.class Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;
.super Ljava/lang/Object;
.source "PlayerBottomControl.java"

# interfaces
.implements Lcom/jungle/mediaplayer/base/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->setMediaPlayer(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V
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

    .line 206
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public PG()V
    .locals 0

    return-void
.end method

.method public PH()V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->h(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/ImageView;

    move-result-object v0

    sget v1, Lcom/jungle/mediaplayer/c$f;->ic_player_icon_media_pause:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 228
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->i(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    return-void
.end method

.method public PI()V
    .locals 2

    .line 233
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->h(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/ImageView;

    move-result-object v0

    sget v1, Lcom/jungle/mediaplayer/c$f;->ic_player_icon_media_play:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 234
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->g(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    return-void
.end method

.method public PJ()V
    .locals 0

    return-void
.end method

.method public PK()V
    .locals 0

    return-void
.end method

.method public a(IZLjava/lang/String;)V
    .locals 0

    .line 222
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->g(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    return-void
.end method

.method public onLoading()V
    .locals 2

    .line 209
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->a(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;II)V

    return-void
.end method

.method public onPaused()V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->h(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/ImageView;

    move-result-object v0

    sget v1, Lcom/jungle/mediaplayer/c$f;->ic_player_icon_media_play:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 254
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->g(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    return-void
.end method

.method public onResumed()V
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->h(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/ImageView;

    move-result-object v0

    sget v1, Lcom/jungle/mediaplayer/c$f;->ic_player_icon_media_pause:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 248
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->i(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    return-void
.end method

.method public onStopped()V
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->h(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/ImageView;

    move-result-object v0

    sget v1, Lcom/jungle/mediaplayer/c$f;->ic_player_icon_media_play:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 260
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->g(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    return-void
.end method

.method public xw()V
    .locals 0

    return-void
.end method
