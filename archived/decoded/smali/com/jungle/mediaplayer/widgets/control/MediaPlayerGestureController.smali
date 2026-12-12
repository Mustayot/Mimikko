.class public Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;
.super Ljava/lang/Object;
.source "MediaPlayerGestureController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;,
        Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;
    }
.end annotation


# static fields
.field private static final bsa:I = -0x1


# instance fields
.field private aSu:Landroid/view/GestureDetector;

.field private bsb:Landroid/view/View;

.field private bsc:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

.field private bsd:Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

.field private bse:Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;

.field private bsf:Landroid/widget/FrameLayout;

.field private bsg:Landroid/widget/FrameLayout;

.field private bsh:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

.field private bsi:F

.field private bsj:Z

.field private bsk:F

.field private bsl:I

.field private bsm:I

.field private bsn:Ljava/lang/Runnable;

.field private mContext:Landroid/content/Context;

.field private mCurrentVolume:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;)V
    .locals 2

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    sget-object v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->None:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsc:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    const/4 v0, 0x0

    .line 70
    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsi:F

    const/4 v1, 0x0

    .line 71
    iput v1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mCurrentVolume:I

    .line 72
    iput-boolean v1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsj:Z

    .line 73
    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsk:F

    const/4 v0, -0x1

    .line 74
    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsl:I

    .line 75
    iput v1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsm:I

    .line 149
    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$1;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$1;-><init>(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsn:Ljava/lang/Runnable;

    .line 81
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mContext:Landroid/content/Context;

    .line 82
    iput-object p3, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsh:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    .line 83
    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsb:Landroid/view/View;

    .line 84
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->QX()V

    .line 86
    invoke-static {p1}, Lcom/jungle/mediaplayer/base/d;->bs(Landroid/content/Context;)F

    move-result p1

    iput p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsi:F

    return-void
.end method

.method private QX()V
    .locals 3

    .line 157
    new-instance v0, Landroid/view/GestureDetector;

    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;

    invoke-direct {v2, p0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;-><init>(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)V

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->aSu:Landroid/view/GestureDetector;

    return-void
.end method

.method private QY()V
    .locals 2

    .line 200
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    .line 201
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    const/4 v1, 0x3

    .line 202
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mCurrentVolume:I

    .line 203
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsj:Z

    if-eqz v0, :cond_0

    .line 204
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/jungle/mediaplayer/base/d;->bt(Landroid/content/Context;)F

    move-result v0

    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsi:F

    goto :goto_0

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/jungle/mediaplayer/base/d;->bs(Landroid/content/Context;)F

    move-result v0

    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsi:F

    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsc:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    return-object p1
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsh:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    return-object p0
.end method

.method private a(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 211
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsc:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    sget-object p2, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->FastBackwardOrForward:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    if-ne p1, p2, :cond_0

    .line 213
    invoke-direct {p0, p3}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->ar(F)Z

    move-result p1

    return p1

    .line 214
    :cond_0
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsc:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    sget-object p2, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->Brightness:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    if-ne p1, p2, :cond_1

    .line 216
    invoke-direct {p0, p4}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->aq(F)Z

    move-result p1

    return p1

    .line 217
    :cond_1
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsc:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    sget-object p2, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->Volume:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    if-ne p1, p2, :cond_2

    .line 219
    invoke-direct {p0, p4}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->ap(F)Z

    move-result p1

    return p1

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->a(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p0

    return p0
.end method

.method private ap(F)Z
    .locals 8

    .line 226
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsd:Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    mul-float p1, p1, v0

    .line 231
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsb:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v0, p1, v0

    .line 233
    iget-object v2, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mContext:Landroid/content/Context;

    const-string v3, "audio"

    .line 234
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    const/4 v3, 0x3

    .line 235
    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v4

    int-to-float v5, v4

    mul-float v0, v0, v5

    const v6, 0x3f99999a    # 1.2f

    mul-float v0, v0, v6

    float-to-int v6, v0

    if-nez v6, :cond_2

    .line 239
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v7, 0x3e4ccccd    # 0.2f

    cmpl-float v0, v0, v7

    if-lez v0, :cond_2

    const/4 v0, 0x0

    cmpl-float v7, p1, v0

    if-lez v7, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    cmpg-float p1, p1, v0

    if-gez p1, :cond_2

    const/4 p1, -0x1

    goto :goto_0

    :cond_2
    move p1, v6

    .line 247
    :goto_0
    iget v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mCurrentVolume:I

    add-int/2addr p1, v0

    const/4 v0, 0x0

    if-gez p1, :cond_3

    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    if-lt p1, v4, :cond_4

    move p1, v4

    .line 254
    :cond_4
    :goto_1
    invoke-virtual {v2, v3, p1, v0}, Landroid/media/AudioManager;->setStreamVolume(III)V

    int-to-float p1, p1

    div-float/2addr p1, v5

    .line 257
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsd:Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

    invoke-virtual {v0, p1}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->as(F)V

    return v1
.end method

.method private aq(F)Z
    .locals 4

    .line 263
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsd:Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    mul-float p1, p1, v0

    .line 268
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsb:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    const v0, 0x3f99999a    # 1.2f

    mul-float p1, p1, v0

    .line 270
    iget v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsi:F

    add-float/2addr v0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-gez v3, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    cmpl-float v2, v0, p1

    if-lez v2, :cond_2

    goto :goto_0

    :cond_2
    move p1, v0

    .line 278
    :goto_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/jungle/mediaplayer/base/d;->c(Landroid/content/Context;F)V

    .line 279
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsd:Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

    invoke-virtual {v0, p1}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->at(F)V

    .line 280
    iput-boolean v1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsj:Z

    return v1
.end method

.method private ar(F)Z
    .locals 2

    .line 286
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsh:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    invoke-interface {v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;->QT()V

    .line 287
    iget v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsl:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 288
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsh:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    invoke-interface {v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;->getCurrentPosition()I

    move-result v0

    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsl:I

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsh:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    iget v1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsl:I

    invoke-interface {v0, v1, p1}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;->f(IF)V

    const/4 p1, 0x1

    return p1
.end method

.method static synthetic b(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Ljava/lang/Runnable;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsn:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic c(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Landroid/view/View;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsb:Landroid/view/View;

    return-object p0
.end method

.method static synthetic d(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsc:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    return-object p0
.end method

.method private reset()V
    .locals 1

    .line 116
    sget-object v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->None:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsc:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    .line 117
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bse:Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->Rh()V

    .line 118
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsd:Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

    if-eqz v0, :cond_0

    .line 119
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsd:Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;->Rh()V

    :cond_0
    return-void
.end method


# virtual methods
.method public QW()V
    .locals 1

    const/4 v0, -0x1

    .line 144
    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsl:I

    const/4 v0, 0x0

    .line 145
    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsm:I

    const/4 v0, 0x0

    .line 146
    iput v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsk:F

    return-void
.end method

.method public a(Landroid/widget/FrameLayout;)V
    .locals 3

    .line 134
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsg:Landroid/widget/FrameLayout;

    .line 136
    new-instance p1, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bse:Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;

    .line 137
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bse:Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->setVisibility(I)V

    .line 138
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsg:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bse:Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public a(ZII)V
    .locals 0

    .line 296
    iput p2, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsm:I

    if-eqz p1, :cond_0

    .line 299
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bse:Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;

    invoke-virtual {p1, p2, p3}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->aY(II)V

    goto :goto_0

    .line 301
    :cond_0
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bse:Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;

    invoke-virtual {p1, p2, p3}, Lcom/jungle/mediaplayer/widgets/panel/ProgressAdjustPanel;->aZ(II)V

    :goto_0
    return-void
.end method

.method public setAdjustPanelContainer(Landroid/widget/FrameLayout;)V
    .locals 3

    .line 124
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsf:Landroid/widget/FrameLayout;

    .line 126
    new-instance p1, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsd:Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

    .line 127
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsf:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 128
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsf:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsd:Lcom/jungle/mediaplayer/widgets/panel/AdjustPanel;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public y(Landroid/view/MotionEvent;)V
    .locals 3

    .line 90
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsh:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    invoke-interface {v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;->QU()Z

    move-result v0

    if-nez v0, :cond_0

    .line 91
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->reset()V

    return-void

    .line 95
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    .line 97
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsk:F

    .line 98
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->QY()V

    .line 101
    :cond_1
    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->aSu:Landroid/view/GestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 103
    :cond_2
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsc:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    sget-object v1, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->FastBackwardOrForward:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    if-ne v0, v1, :cond_3

    .line 104
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsh:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    iget v1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsm:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v2, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsk:F

    sub-float/2addr p1, v2

    invoke-interface {v0, v1, p1}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;->g(IF)V

    const/4 p1, -0x1

    .line 106
    iput p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsl:I

    const/4 p1, 0x0

    .line 107
    iput p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsm:I

    const/4 p1, 0x0

    .line 108
    iput p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->bsk:F

    .line 111
    :cond_3
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->reset()V

    :cond_4
    return-void
.end method
