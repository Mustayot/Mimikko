.class public Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;
.super Landroid/widget/FrameLayout;
.source "PlayerBottomControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$a;
    }
.end annotation


# instance fields
.field private bsA:I

.field private bsB:Z

.field private bsC:Z

.field private bsD:Ljava/lang/Runnable;

.field private bsq:Landroid/widget/ImageView;

.field private bsr:Landroid/widget/ImageView;

.field private bss:Landroid/widget/ImageView;

.field private bst:Landroid/widget/TextView;

.field private bsu:Landroid/widget/TextView;

.field private bsv:Landroid/widget/SeekBar;

.field private bsw:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$a;

.field private bsx:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

.field private bsy:Z

.field private bsz:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 60
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsy:Z

    .line 52
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsz:Z

    .line 53
    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsA:I

    .line 54
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsB:Z

    .line 56
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsC:Z

    .line 322
    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$6;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$6;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsD:Ljava/lang/Runnable;

    .line 61
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 51
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsy:Z

    .line 52
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsz:Z

    .line 53
    iput p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsA:I

    .line 54
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsB:Z

    .line 56
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsC:Z

    .line 322
    new-instance p2, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$6;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$6;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsD:Ljava/lang/Runnable;

    .line 66
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bw(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 51
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsy:Z

    .line 52
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsz:Z

    .line 53
    iput p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsA:I

    .line 54
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsB:Z

    .line 56
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsC:Z

    .line 322
    new-instance p2, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$6;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$6;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsD:Ljava/lang/Runnable;

    .line 71
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bw(Landroid/content/Context;)V

    return-void
.end method

.method private Rd()V
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsD:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 201
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsC:Z

    return-void
.end method

.method private Re()V
    .locals 1

    .line 276
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsC:Z

    if-nez v0, :cond_0

    .line 277
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsD:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->post(Ljava/lang/Runnable;)Z

    const/4 v0, 0x1

    .line 278
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsC:Z

    :cond_0
    return-void
.end method

.method private Rf()V
    .locals 3

    .line 283
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsD:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1, v2}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x1

    .line 284
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsC:Z

    .line 285
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsz:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsx:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 289
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->Rg()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private Rg()V
    .locals 2

    .line 293
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsx:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getCurrentPosition()I

    move-result v0

    .line 294
    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsx:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getDuration()I

    move-result v1

    .line 295
    invoke-direct {p0, v0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->aX(II)V

    return-void
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;II)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->aX(II)V

    return-void
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsy:Z

    return p0
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsy:Z

    return p1
.end method

.method private aX(II)V
    .locals 3

    const/4 v0, 0x0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    if-lt p1, p2, :cond_1

    move p1, p2

    .line 307
    :cond_1
    iput p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsA:I

    if-nez p2, :cond_2

    .line 310
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsv:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setSecondaryProgress(I)V

    .line 311
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsv:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 p1, 0x0

    goto :goto_0

    .line 313
    :cond_2
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsv:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsx:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getBufferPercent()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    int-to-float v2, p2

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setSecondaryProgress(I)V

    .line 314
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsv:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 315
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsv:Landroid/widget/SeekBar;

    invoke-virtual {v0, p2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 318
    :goto_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bst:Landroid/widget/TextView;

    int-to-long v1, p1

    invoke-static {v1, v2}, Lcom/jungle/mediaplayer/base/d;->bC(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 319
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsu:Landroid/widget/TextView;

    int-to-long v0, p2

    invoke-static {v0, v1}, Lcom/jungle/mediaplayer/base/d;->bC(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic b(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsx:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    return-object p0
.end method

.method static synthetic b(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsz:Z

    return p1
.end method

.method private bw(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method static synthetic c(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/ImageView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsq:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic d(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$a;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsw:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$a;

    return-object p0
.end method

.method static synthetic e(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/SeekBar;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsv:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic f(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bst:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic g(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->Rd()V

    return-void
.end method

.method static synthetic h(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)Landroid/widget/ImageView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsr:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic i(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->Re()V

    return-void
.end method

.method static synthetic j(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->Rf()V

    return-void
.end method


# virtual methods
.method public QW()V
    .locals 1

    const/4 v0, 0x0

    .line 179
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsz:Z

    return-void
.end method

.method public QZ()V
    .locals 1

    .line 78
    sget v0, Lcom/jungle/mediaplayer/c$i;->layout_default_player_bottom_control:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->hx(I)V

    return-void
.end method

.method public Ra()V
    .locals 0

    .line 171
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->Rd()V

    return-void
.end method

.method public Rb()V
    .locals 1

    const/4 v0, 0x1

    .line 183
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsz:Z

    return-void
.end method

.method public Rc()V
    .locals 1

    const/4 v0, 0x0

    .line 196
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsz:Z

    return-void
.end method

.method public cc(Z)V
    .locals 1

    .line 162
    sget v0, Lcom/jungle/mediaplayer/c$g;->player_switch_full_screen:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public cd(Z)V
    .locals 2

    const/16 v0, 0x8

    if-eqz p1, :cond_1

    .line 267
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsq:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsB:Z

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 270
    :cond_1
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsq:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public getPlayPosition()I
    .locals 1

    .line 175
    iget v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsA:I

    return v0
.end method

.method public getRightExtraContainer()Landroid/view/ViewGroup;
    .locals 1

    .line 154
    sget v0, Lcom/jungle/mediaplayer/c$g;->player_bottom_control_right_extra:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    return-object v0
.end method

.method public hx(I)V
    .locals 1

    .line 82
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 84
    sget p1, Lcom/jungle/mediaplayer/c$g;->player_curr_progress:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bst:Landroid/widget/TextView;

    .line 85
    sget p1, Lcom/jungle/mediaplayer/c$g;->player_total_duration:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsu:Landroid/widget/TextView;

    .line 86
    sget p1, Lcom/jungle/mediaplayer/c$g;->player_progress:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsv:Landroid/widget/SeekBar;

    .line 87
    sget p1, Lcom/jungle/mediaplayer/c$g;->player_play_or_pause_btn:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsr:Landroid/widget/ImageView;

    .line 88
    sget p1, Lcom/jungle/mediaplayer/c$g;->player_switch_full_screen:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bss:Landroid/widget/ImageView;

    .line 89
    sget p1, Lcom/jungle/mediaplayer/c$g;->player_volume_btn:I

    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsq:Landroid/widget/ImageView;

    .line 90
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsq:Landroid/widget/ImageView;

    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$1;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bss:Landroid/widget/ImageView;

    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$2;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$2;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsr:Landroid/widget/ImageView;

    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$3;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$3;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsv:Landroid/widget/SeekBar;

    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$4;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method public hy(I)V
    .locals 1

    .line 187
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsz:Z

    if-nez v0, :cond_0

    return-void

    .line 191
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsx:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getDuration()I

    move-result v0

    .line 192
    invoke-direct {p0, p1, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->aX(II)V

    return-void
.end method

.method public setMediaPlayer(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V
    .locals 1

    .line 205
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsx:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    .line 206
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsx:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;

    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$5;-><init>(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;)V

    invoke-virtual {p1, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->b(Lcom/jungle/mediaplayer/base/c;)V

    return-void
.end method

.method public setOperationHelper(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$a;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsw:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$a;

    return-void
.end method

.method public setShowVolumeView(Z)V
    .locals 0

    .line 158
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->bsB:Z

    return-void
.end method
