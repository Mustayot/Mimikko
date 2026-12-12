.class public Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;
.super Landroid/widget/FrameLayout;
.source "ProgressAdjustPanel.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 34
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 39
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 44
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->bw(Landroid/content/Context;)V

    return-void
.end method

.method private bw(Landroid/content/Context;)V
    .locals 1

    .line 48
    sget v0, Lcom/jungle/mediaplayer/c$i;->layout_progress_adjust_panel:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    return-void
.end method

.method private m(III)V
    .locals 3

    .line 60
    sget v0, Lcom/jungle/mediaplayer/c$g;->adjust_icon:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 61
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 63
    sget p1, Lcom/jungle/mediaplayer/c$g;->curr_progress:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 64
    sget v0, Lcom/jungle/mediaplayer/c$g;->total_duration:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    int-to-long v1, p2

    .line 66
    invoke-static {v1, v2}, Lcom/jungle/mediaplayer/base/d;->bC(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-long p1, p3

    .line 67
    invoke-static {p1, p2}, Lcom/jungle/mediaplayer/base/d;->bC(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 69
    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public Rh()V
    .locals 1

    const/16 v0, 0x8

    .line 73
    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->setVisibility(I)V

    return-void
.end method

.method public aY(II)V
    .locals 1

    .line 52
    sget v0, Lcom/jungle/mediaplayer/c$f;->ic_fast_forward_white_50dp:I

    invoke-direct {p0, v0, p1, p2}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->m(III)V

    return-void
.end method

.method public aZ(II)V
    .locals 1

    .line 56
    sget v0, Lcom/jungle/mediaplayer/c$f;->ic_fast_rewind_white_50dp:I

    invoke-direct {p0, v0, p1, p2}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->m(III)V

    return-void
.end method
