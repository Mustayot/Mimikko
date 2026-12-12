.class public Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;
.super Landroid/widget/FrameLayout;
.source "AdjustPanel.java"


# instance fields
.field private bsM:Landroid/widget/ImageView;

.field private bsN:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 38
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 43
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 48
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->bw(Landroid/content/Context;)V

    return-void
.end method

.method private bw(Landroid/content/Context;)V
    .locals 1

    .line 52
    sget v0, Lcom/jungle/mediaplayer/c$i;->layout_adjust_panel:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 53
    sget p1, Lcom/jungle/mediaplayer/c$g;->adjust_icon:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->bsM:Landroid/widget/ImageView;

    .line 54
    sget p1, Lcom/jungle/mediaplayer/c$g;->adjust_percent:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->bsN:Landroid/widget/ProgressBar;

    return-void
.end method

.method private h(IF)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->bsM:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 72
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->bsN:Landroid/widget/ProgressBar;

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p2, p2, v0

    float-to-int p2, p2

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 74
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    const/4 p2, 0x0

    .line 75
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public Rh()V
    .locals 2

    .line 66
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/16 v1, 0x8

    .line 67
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method public as(F)V
    .locals 1

    .line 58
    sget v0, Lcom/jungle/mediaplayer/c$f;->ic_adjust_volume_dp:I

    invoke-direct {p0, v0, p1}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->h(IF)V

    return-void
.end method

.method public at(F)V
    .locals 1

    .line 62
    sget v0, Lcom/jungle/mediaplayer/c$f;->ic_adjust_brightness_50dp:I

    invoke-direct {p0, v0, p1}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->h(IF)V

    return-void
.end method
