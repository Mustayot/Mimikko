.class public Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;
.super Landroid/widget/FrameLayout;
.source "LockOrientationPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$a;
    }
.end annotation


# instance fields
.field private amI:Z

.field private bsO:Landroid/widget/ImageView;

.field private bsP:Landroid/widget/TextView;

.field private bsQ:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$a;

.field private bsR:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 44
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->amI:Z

    .line 106
    new-instance v0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$1;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$1;-><init>(Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsR:Ljava/lang/Runnable;

    .line 45
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 40
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->amI:Z

    .line 106
    new-instance p2, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$1;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$1;-><init>(Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsR:Ljava/lang/Runnable;

    .line 50
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 40
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->amI:Z

    .line 106
    new-instance p2, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$1;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$1;-><init>(Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsR:Ljava/lang/Runnable;

    .line 55
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bw(Landroid/content/Context;)V

    return-void
.end method

.method private Ri()V
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsO:Landroid/widget/ImageView;

    sget v1, Lcom/jungle/mediaplayer/c$f;->ic_player_lock_open_white:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 77
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsP:Landroid/widget/TextView;

    sget v1, Lcom/jungle/mediaplayer/c$j;->lock_orientation:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 78
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->Rl()V

    return-void
.end method

.method private Rj()V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsO:Landroid/widget/ImageView;

    sget v1, Lcom/jungle/mediaplayer/c$f;->ic_player_lock_outline_white:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 83
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsP:Landroid/widget/TextView;

    sget v1, Lcom/jungle/mediaplayer/c$j;->unlock_orientation:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 84
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->Rl()V

    return-void
.end method

.method private Rl()V
    .locals 3

    .line 100
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsR:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 101
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsR:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {p0, v0, v1, v2}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x0

    .line 103
    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->setVisibility(I)V

    return-void
.end method

.method private bw(Landroid/content/Context;)V
    .locals 1

    .line 59
    sget v0, Lcom/jungle/mediaplayer/c$i;->layout_lock_orientation_panel:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 60
    sget p1, Lcom/jungle/mediaplayer/c$g;->lock_icon:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsO:Landroid/widget/ImageView;

    .line 61
    sget p1, Lcom/jungle/mediaplayer/c$g;->lock_tips:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsP:Landroid/widget/TextView;

    const/4 p1, 0x1

    .line 63
    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->setClickable(Z)V

    .line 64
    invoke-virtual {p0, p0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public Ra()V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsR:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public Rk()V
    .locals 1

    .line 92
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->amI:Z

    if-nez v0, :cond_0

    .line 93
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->Ri()V

    goto :goto_0

    .line 95
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->Rj()V

    :goto_0
    return-void
.end method

.method public isLocked()Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->amI:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 115
    iget-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->amI:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->amI:Z

    .line 116
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->Rk()V

    .line 118
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsQ:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$a;

    if-eqz p1, :cond_0

    .line 119
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsQ:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$a;

    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->amI:Z

    invoke-interface {p1, v0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$a;->cb(Z)V

    :cond_0
    return-void
.end method

.method public setLockChangedListener(Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$a;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->bsQ:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$a;

    return-void
.end method
