.class public abstract Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;
.super Landroid/widget/FrameLayout;
.source "MediaPlayerFrame.java"

# interfaces
.implements Lcom/jungle/mediaplayer/base/b;
.implements Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MediaPlayerFrame"

.field public static final brH:Z = false


# instance fields
.field protected brI:Landroid/widget/FrameLayout;

.field protected brJ:Lcom/jungle/mediaplayer/base/f;

.field protected brK:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

.field protected brL:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;

.field protected brM:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

.field protected brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

.field protected brO:Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;

.field protected brP:Landroid/graphics/Point;

.field protected brQ:Z

.field protected brR:Z

.field protected brS:Z

.field protected brT:Z

.field protected brU:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$a;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private brV:Ljava/lang/Runnable;

.field private brW:Ljava/lang/Runnable;

.field private brX:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

.field private brY:Lcom/jungle/mediaplayer/base/f$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 80
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 69
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brP:Landroid/graphics/Point;

    const/4 v0, 0x0

    .line 70
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    const/4 v1, 0x1

    .line 71
    iput-boolean v1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brR:Z

    .line 72
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brS:Z

    .line 73
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brT:Z

    .line 286
    new-instance v0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brV:Ljava/lang/Runnable;

    .line 303
    new-instance v0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$4;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$4;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brW:Ljava/lang/Runnable;

    .line 312
    new-instance v0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brX:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    .line 366
    new-instance v0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brY:Lcom/jungle/mediaplayer/base/f$a;

    .line 81
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 85
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 69
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brP:Landroid/graphics/Point;

    const/4 p2, 0x0

    .line 70
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    const/4 v0, 0x1

    .line 71
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brR:Z

    .line 72
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brS:Z

    .line 73
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brT:Z

    .line 286
    new-instance p2, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brV:Ljava/lang/Runnable;

    .line 303
    new-instance p2, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$4;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$4;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brW:Ljava/lang/Runnable;

    .line 312
    new-instance p2, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brX:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    .line 366
    new-instance p2, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brY:Lcom/jungle/mediaplayer/base/f$a;

    .line 86
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 69
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brP:Landroid/graphics/Point;

    const/4 p2, 0x0

    .line 70
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    const/4 p3, 0x1

    .line 71
    iput-boolean p3, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brR:Z

    .line 72
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brS:Z

    .line 73
    iput-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brT:Z

    .line 286
    new-instance p2, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$3;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brV:Ljava/lang/Runnable;

    .line 303
    new-instance p2, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$4;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$4;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brW:Ljava/lang/Runnable;

    .line 312
    new-instance p2, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$5;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brX:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    .line 366
    new-instance p2, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;

    invoke-direct {p2, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$6;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    iput-object p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brY:Lcom/jungle/mediaplayer/base/f$a;

    .line 91
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->init(Landroid/content/Context;)V

    return-void
.end method

.method private QF()V
    .locals 4

    .line 140
    sget v0, Lcom/jungle/mediaplayer/c$g;->video_container:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brI:Landroid/widget/FrameLayout;

    .line 141
    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    .line 142
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brI:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brX:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    invoke-direct {v0, v1, v2, v3}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brK:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    .line 143
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brK:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brI:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->a(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private QG()V
    .locals 3

    .line 147
    new-instance v0, Lcom/jungle/mediaplayer/base/f;

    .line 148
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/jungle/mediaplayer/base/f;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brJ:Lcom/jungle/mediaplayer/base/f;

    .line 150
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brJ:Lcom/jungle/mediaplayer/base/f;

    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brY:Lcom/jungle/mediaplayer/base/f$a;

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/base/f;->a(Lcom/jungle/mediaplayer/base/f$a;)V

    .line 151
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brJ:Lcom/jungle/mediaplayer/base/f;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/base/f;->canDetectOrientation()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brJ:Lcom/jungle/mediaplayer/base/f;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/base/f;->enable()V

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brL:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;

    new-instance v1, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$2;

    invoke-direct {v1, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$2;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->setLockChangedListener(Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel$a;)V

    return-void
.end method

.method private Qz()V
    .locals 3

    .line 108
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jungle/mediaplayer/base/d;->bu(Landroid/content/Context;)Lcom/jungle/mediaplayer/base/e;

    move-result-object v0

    .line 109
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 111
    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brP:Landroid/graphics/Point;

    iget v2, v0, Lcom/jungle/mediaplayer/base/e;->mHeight:I

    iget v0, v0, Lcom/jungle/mediaplayer/base/e;->mWidth:I

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Point;->set(II)V

    goto :goto_0

    .line 113
    :cond_0
    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brP:Landroid/graphics/Point;

    iget v2, v0, Lcom/jungle/mediaplayer/base/e;->mWidth:I

    iget v0, v0, Lcom/jungle/mediaplayer/base/e;->mHeight:I

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Point;->set(II)V

    .line 116
    :goto_0
    sget v0, Lcom/jungle/mediaplayer/c$g;->player_top_control:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brM:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    .line 117
    sget v0, Lcom/jungle/mediaplayer/c$g;->player_bottom_control:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    .line 118
    sget v0, Lcom/jungle/mediaplayer/c$g;->player_loading_control:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brO:Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;

    .line 119
    sget v0, Lcom/jungle/mediaplayer/c$g;->lock_orientation_panel:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;

    iput-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brL:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;

    .line 121
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brM:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    invoke-virtual {v0, p0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->setListener(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;)V

    .line 122
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    new-instance v1, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$1;

    invoke-direct {v1, p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$1;-><init>(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;)V

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->setOperationHelper(Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl$a;)V

    return-void
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;I)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->hw(I)V

    return-void
.end method

.method private hw(I)V
    .locals 2

    .line 386
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 387
    invoke-virtual {v0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 393
    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->ca(Z)V

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    if-ne p1, v1, :cond_2

    .line 395
    invoke-virtual {p0, v0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->n(ZZ)V

    goto :goto_0

    :cond_2
    if-ne p1, v0, :cond_3

    const/4 p1, 0x0

    .line 397
    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->ca(Z)V

    :cond_3
    :goto_0
    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    .line 95
    sget v0, Lcom/jungle/mediaplayer/c$i;->layout_jungle_media_player_frame:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 97
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->Qz()V

    .line 98
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QF()V

    .line 99
    invoke-direct {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QG()V

    .line 100
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QL()V

    return-void
.end method

.method private o(ZZ)V
    .locals 2

    .line 431
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const/16 v1, 0x400

    if-eqz p1, :cond_1

    .line 433
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    if-eqz p2, :cond_0

    const/16 p1, 0x8

    .line 435
    invoke-virtual {v0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 437
    invoke-virtual {v0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 440
    :cond_1
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    if-eqz p2, :cond_2

    const/16 p1, 0x9

    .line 442
    invoke-virtual {v0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    .line 444
    invoke-virtual {v0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected abstract QB()Z
.end method

.method public QD()Landroid/graphics/Bitmap;
    .locals 1

    .line 178
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getMediaRootLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-static {v0}, Lcom/jungle/mediaplayer/base/d;->aB(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method protected QH()V
    .locals 2

    .line 208
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brT:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 209
    iput-boolean v1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brT:Z

    .line 210
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->setVisibility(I)V

    .line 211
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QK()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 213
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brT:Z

    .line 214
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->isLoading()Z

    move-result v0

    if-nez v0, :cond_1

    .line 215
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->setVisibility(I)V

    .line 218
    :cond_1
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QJ()V

    .line 219
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QL()V

    :goto_0
    return-void
.end method

.method public QI()V
    .locals 2

    .line 237
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brO:Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->setVisibility(I)V

    return-void
.end method

.method protected QJ()V
    .locals 1

    .line 253
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brR:Z

    if-nez v0, :cond_0

    return-void

    .line 257
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brM:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->show()V

    return-void
.end method

.method protected QK()V
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brM:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->hide()V

    return-void
.end method

.method protected QL()V
    .locals 3

    .line 278
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QM()V

    .line 279
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brV:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v0, v1, v2}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected QM()V
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brV:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected QN()V
    .locals 3

    .line 296
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brW:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1388

    invoke-virtual {p0, v0, v1, v2}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected QO()V
    .locals 1

    .line 300
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brW:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected abstract aW(II)V
.end method

.method public abstract b(Lcom/jungle/mediaplayer/base/c;)V
.end method

.method public bY(Z)V
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brO:Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;

    invoke-virtual {v0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bY(Z)V

    return-void
.end method

.method public bZ(Z)V
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brO:Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;

    invoke-virtual {v0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->bZ(Z)V

    .line 233
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brO:Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->setVisibility(I)V

    return-void
.end method

.method public ca(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 402
    invoke-virtual {p0, p1, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->n(ZZ)V

    return-void
.end method

.method protected abstract d(IF)V
.end method

.method public destroy()V
    .locals 2

    const-string v0, "MediaPlayerFrame"

    const-string v1, "MediaPlayer Will **Destroy**!!"

    .line 183
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QO()V

    .line 186
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QM()V

    .line 188
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brM:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->Ra()V

    .line 189
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->Ra()V

    .line 190
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brJ:Lcom/jungle/mediaplayer/base/f;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/base/f;->disable()V

    .line 191
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brL:Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/panel/LockOrientationPanel;->Ra()V

    .line 192
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->Ra()V

    return-void
.end method

.method public dl(Ljava/lang/String;)V
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brO:Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;

    invoke-virtual {v0, p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerLoadingControl;->dl(Ljava/lang/String;)V

    return-void
.end method

.method protected abstract e(IF)V
.end method

.method public getBottomBar()Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    return-object v0
.end method

.method public getMediaRootLayout()Landroid/widget/FrameLayout;
    .locals 1

    .line 104
    sget v0, Lcom/jungle/mediaplayer/c$g;->media_root:I

    invoke-virtual {p0, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getTitleBar()Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brM:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    return-object v0
.end method

.method public isFullscreen()Z
    .locals 1

    .line 274
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    return v0
.end method

.method protected abstract l(ZZ)V
.end method

.method public n(ZZ)V
    .locals 1

    .line 406
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    .line 407
    iget-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    if-nez p1, :cond_0

    .line 408
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QK()V

    :cond_0
    const/4 p1, 0x0

    .line 411
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brS:Z

    .line 412
    iget-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    if-eqz p1, :cond_2

    .line 413
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 414
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QJ()V

    goto :goto_0

    .line 416
    :cond_1
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QK()V

    .line 419
    :goto_0
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brP:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brP:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {p0, p1, v0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->aW(II)V

    const/4 p1, 0x1

    .line 420
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brS:Z

    .line 423
    :cond_2
    iget-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    invoke-direct {p0, p1, p2}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->o(ZZ)V

    .line 425
    iget-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    invoke-virtual {p0, p1, p2}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->l(ZZ)V

    .line 426
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    iget-boolean p2, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brQ:Z

    invoke-virtual {p1, p2}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->cd(Z)V

    .line 427
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->requestLayout()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/16 v0, 0x42

    const/4 v1, 0x1

    if-eq p1, v0, :cond_0

    const/16 v0, 0x55

    if-eq p1, v0, :cond_0

    const/4 v0, 0x5

    const/4 v2, 0x3

    packed-switch p1, :pswitch_data_0

    .line 498
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 489
    :pswitch_0
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "audio"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    const/4 p2, -0x1

    .line 490
    invoke-virtual {p1, v2, p2, v0}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    return v1

    .line 483
    :pswitch_1
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "audio"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    .line 484
    invoke-virtual {p1, v2, v1, v0}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    return v1

    .line 467
    :pswitch_2
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getCurrentPosition()I

    move-result p1

    add-int/lit16 p1, p1, 0x2710

    .line 468
    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->seekTo(I)V

    return v1

    .line 461
    :pswitch_3
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getCurrentPosition()I

    move-result p1

    add-int/lit16 p1, p1, -0x2710

    .line 462
    invoke-virtual {p0, p1}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->seekTo(I)V

    return v1

    .line 475
    :cond_0
    :pswitch_4
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 476
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->pause()V

    goto :goto_0

    .line 478
    :cond_1
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->resume()V

    :goto_0
    return v1

    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_3
        :pswitch_2
        :pswitch_4
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 451
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 452
    iget-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brS:Z

    if-nez p1, :cond_0

    .line 453
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->aW(II)V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brK:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-virtual {v0, p1}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->y(Landroid/view/MotionEvent;)V

    const/4 p1, 0x1

    return p1
.end method

.method public setAdjustPanelContainer(Landroid/widget/FrameLayout;)V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brK:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-virtual {v0, p1}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->setAdjustPanelContainer(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method public setEnableAutoRotation(Z)V
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brJ:Lcom/jungle/mediaplayer/base/f;

    invoke-virtual {v0, p1}, Lcom/jungle/mediaplayer/base/f;->setEnableAutoRotation(Z)V

    return-void
.end method

.method public setFrameHandler(Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$a;)V
    .locals 0
    .param p1    # Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$a;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 174
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brU:Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame$a;

    return-void
.end method

.method public setShowTitleBar(Z)V
    .locals 0

    .line 265
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brR:Z

    .line 266
    iget-boolean p1, p0, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->brR:Z

    if-eqz p1, :cond_0

    .line 267
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QJ()V

    goto :goto_0

    .line 269
    :cond_0
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/widgets/MediaPlayerFrame;->QK()V

    :goto_0
    return-void
.end method
