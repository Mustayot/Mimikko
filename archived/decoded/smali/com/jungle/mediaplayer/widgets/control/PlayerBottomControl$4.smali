.class Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;
.super Ljava/lang/Object;
.source "PlayerBottomControl.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

    .line 119
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private i(IZ)V
    .locals 3

    int-to-float p1, p1

    .line 141
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->e(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 142
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->b(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getDuration()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    float-to-int p1, v0

    .line 144
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->f(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/TextView;

    move-result-object v0

    int-to-long v1, p1

    invoke-static {v1, v2}, Lcom/jungle/mediaplayer/base/d;->bC(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_0

    .line 147
    iget-object p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-static {p2}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->b(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->seekTo(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    if-nez p3, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 126
    invoke-direct {p0, p2, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;->i(IZ)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 131
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->b(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;Z)Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;->bsE:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->b(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;Z)Z

    .line 137
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;->i(IZ)V

    return-void
.end method
