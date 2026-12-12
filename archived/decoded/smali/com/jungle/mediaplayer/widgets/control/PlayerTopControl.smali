.class public Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;
.super Landroid/widget/FrameLayout;
.source "PlayerTopControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;
    }
.end annotation


# instance fields
.field private bsJ:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;

.field private bsK:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 46
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 105
    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$2;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$2;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bsK:Ljava/lang/Runnable;

    .line 47
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 105
    new-instance p2, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$2;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$2;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bsK:Ljava/lang/Runnable;

    .line 52
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 105
    new-instance p2, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$2;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$2;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bsK:Ljava/lang/Runnable;

    .line 57
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bw(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;)Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bsJ:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;

    return-object p0
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;Z)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->ce(Z)V

    return-void
.end method

.method private bw(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method private ce(Z)V
    .locals 4

    .line 113
    sget v0, Lcom/jungle/mediaplayer/c$g;->player_system_time:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 114
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 115
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_0

    .line 118
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bsK:Ljava/lang/Runnable;

    const-wide/16 v0, 0x2710

    invoke-virtual {p0, p1, v0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public QZ()V
    .locals 1

    .line 64
    sget v0, Lcom/jungle/mediaplayer/c$i;->layout_default_player_top_control:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->hx(I)V

    return-void
.end method

.method public Ra()V
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bsK:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getTitleBarExtraContainer()Landroid/view/ViewGroup;
    .locals 1

    .line 97
    sget v0, Lcom/jungle/mediaplayer/c$g;->player_title_extra_container:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    return-object v0
.end method

.method public hide()V
    .locals 1

    const/16 v0, 0x8

    .line 123
    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->setVisibility(I)V

    .line 124
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bsK:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public hx(I)V
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 70
    sget p1, Lcom/jungle/mediaplayer/c$g;->player_back_zone:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$1;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$1;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 77
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->ce(Z)V

    return-void
.end method

.method public setListener(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bsJ:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 92
    sget v0, Lcom/jungle/mediaplayer/c$g;->player_title:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 93
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public show()V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->bsK:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x1

    .line 86
    invoke-direct {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->ce(Z)V

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->setVisibility(I)V

    return-void
.end method
