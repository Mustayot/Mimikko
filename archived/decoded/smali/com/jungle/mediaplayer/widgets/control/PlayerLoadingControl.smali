.class public Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;
.super Landroid/widget/FrameLayout;
.source "PlayerLoadingControl.java"


# instance fields
.field private bsF:Landroid/widget/TextView;

.field private bsG:Landroid/widget/ProgressBar;

.field private bsH:Landroid/view/View;

.field private bsI:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 46
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 51
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bw(Landroid/content/Context;)V

    return-void
.end method

.method private bw(Landroid/content/Context;)V
    .locals 1

    .line 55
    sget v0, Lcom/jungle/mediaplayer/c$i;->layout_player_loading:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 57
    sget p1, Lcom/jungle/mediaplayer/c$g;->loading_text:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bsF:Landroid/widget/TextView;

    .line 58
    sget p1, Lcom/jungle/mediaplayer/c$g;->loading_progress:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bsG:Landroid/widget/ProgressBar;

    .line 59
    sget p1, Lcom/jungle/mediaplayer/c$g;->loading_container:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bsH:Landroid/view/View;

    .line 60
    sget p1, Lcom/jungle/mediaplayer/c$g;->loading_error_container:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bsI:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public bY(Z)V
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bsH:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 87
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bsI:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    :cond_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public bZ(Z)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bsH:Landroid/view/View;

    if-eqz p1, :cond_0

    const p1, 0x106000c

    goto :goto_0

    :cond_0
    sget p1, Lcom/jungle/mediaplayer/c$d;->seek_loading_bkg:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 82
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bsH:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public dl(Ljava/lang/String;)V
    .locals 5

    .line 64
    sget v0, Lcom/jungle/mediaplayer/c$g;->general_msg_container:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 65
    sget v1, Lcom/jungle/mediaplayer/c$g;->error_msg:I

    invoke-virtual {p0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 67
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 68
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 69
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 70
    invoke-virtual {p0, v4}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bY(Z)V

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 74
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x1

    .line 75
    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bY(Z)V

    :goto_0
    return-void
.end method
