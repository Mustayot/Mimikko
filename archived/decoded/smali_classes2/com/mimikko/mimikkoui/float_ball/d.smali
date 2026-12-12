.class public Lcom/mimikko/mimikkoui/float_ball/d;
.super Ljava/lang/Object;
.source "FloatingWindowManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/float_ball/d$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FloatingWindowManager"

.field private static final bVt:I


# instance fields
.field private bVu:Landroid/view/WindowManager;

.field private btl:I

.field private cfK:Landroid/graphics/Point;

.field private cfL:I

.field private cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

.field private cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/16 v0, 0x7f6

    goto :goto_0

    :cond_0
    const/16 v0, 0x7d2

    :goto_0
    sput v0, Lcom/mimikko/mimikkoui/float_ball/d;->bVt:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 38
    iput v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->btl:I

    .line 41
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfK:Landroid/graphics/Point;

    return-void
.end method

.method public static agP()Lcom/mimikko/mimikkoui/float_ball/d;
    .locals 1

    .line 49
    sget-object v0, Lcom/mimikko/mimikkoui/float_ball/d$a;->cfO:Lcom/mimikko/mimikkoui/float_ball/d;

    return-object v0
.end method

.method private agQ()V
    .locals 4

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    new-instance v0, Lcom/mimikko/mimikkoui/float_ball/c;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/float_ball/c;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;Z)V

    .line 175
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfK:Landroid/graphics/Point;

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->a(Landroid/graphics/Point;)I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfL:I

    .line 176
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfK:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfK:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget v3, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfL:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/float_ball/c;->q(III)V

    .line 177
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/float_ball/c;->getAnimator()Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic dX(Landroid/content/Context;)V
    .locals 0

    .line 189
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dU(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic kN(I)V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setState(I)V

    return-void
.end method

.method public static synthetic lambda$2XZmy5Ud_ELnZ7M6x-qOeuypqtQ(Lcom/mimikko/mimikkoui/float_ball/d;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->kN(I)V

    return-void
.end method

.method public static synthetic lambda$xk7cOo_H4swMXj2CUfS2hz4MiHM(Lcom/mimikko/mimikkoui/float_ball/d;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dX(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public agR()Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    return-object v0
.end method

.method public agS()Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    return-object v0
.end method

.method public dA(Landroid/content/Context;)Landroid/view/WindowManager;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->bVu:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    .line 54
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "window"

    .line 55
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->bVu:Landroid/view/WindowManager;

    .line 57
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->bVu:Landroid/view/WindowManager;

    return-object p1
.end method

.method public dQ(Landroid/content/Context;)I
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 270
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->btl:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 271
    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/g;->dQ(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->btl:I

    .line 273
    :cond_0
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->btl:I

    return p1
.end method

.method public dR(Landroid/content/Context;)V
    .locals 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-nez v0, :cond_0

    .line 67
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object v0

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 69
    new-instance v2, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-direct {v2, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    .line 70
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v2}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    .line 71
    sget v3, Lcom/mimikko/mimikkoui/float_ball/f$g;->float_ball_parent_size:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    .line 72
    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/g;->ea(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v3

    .line 73
    iget v4, v3, Landroid/graphics/Point;->x:I

    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 74
    iget v3, v3, Landroid/graphics/Point;->y:I

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 75
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 76
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    const v1, 0x800033

    .line 77
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 78
    sget v1, Lcom/mimikko/mimikkoui/float_ball/d;->bVt:I

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 v1, 0x1

    .line 79
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->format:I

    const/16 v1, 0x28

    .line 80
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 82
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setLayoutParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 83
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dQ(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setTintColor(I)V

    .line 84
    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/g;->dZ(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lcom/mimikko/mimikkoui/float_ball/d;->w(Landroid/content/Context;I)V

    .line 85
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-interface {v0, p1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public dS(Landroid/content/Context;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "FloatingWindowManager"

    const-string v2, "toggleAddBallView..."

    .line 97
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setTempReorder(Z)V

    .line 99
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object p1

    .line 100
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-interface {p1, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 101
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getWindowParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setTempReorder(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v1, "FloatingWindowManager"

    const-string v2, "toggleAddBallView..."

    .line 104
    invoke-static {v1, v2, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 105
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setTempReorder(Z)V

    :cond_0
    :goto_0
    return-void
.end method

.method public dT(Landroid/content/Context;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-eqz v0, :cond_0

    .line 113
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object v0

    .line 114
    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;-><init>(Landroid/content/Context;Z)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    .line 115
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/4 v3, -0x1

    .line 116
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 117
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v3, 0x0

    .line 118
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 119
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    const v3, 0x800033

    .line 120
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 121
    sget v3, Lcom/mimikko/mimikkoui/float_ball/d;->bVt:I

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 122
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    const/high16 v2, 0x40000

    .line 123
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 124
    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dQ(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->setTintColor(I)V

    .line 125
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->setWindowParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 126
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->ahh()V

    .line 127
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-interface {v0, p1, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/d;->agQ()V

    :cond_0
    return-void
.end method

.method public dU(Landroid/content/Context;)V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object p1

    .line 136
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "FloatingWindowManager"

    const-string v1, "removeFloatWindowView"

    .line 138
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const/4 p1, 0x0

    .line 140
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    :cond_0
    return-void
.end method

.method public dV(Landroid/content/Context;)V
    .locals 2

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object p1

    .line 148
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "FloatingWindowManager"

    const-string v1, "removeBallView"

    .line 150
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const/4 p1, 0x0

    .line 152
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    :cond_0
    return-void
.end method

.method public dW(Landroid/content/Context;)Z
    .locals 0

    .line 210
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public dp(Z)V
    .locals 4

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-eqz v0, :cond_2

    .line 158
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setState(I)V

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 160
    :goto_0
    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$d$2XZmy5Ud_ELnZ7M6x-qOeuypqtQ;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$d$2XZmy5Ud_ELnZ7M6x-qOeuypqtQ;-><init>(Lcom/mimikko/mimikkoui/float_ball/d;I)V

    const-wide/16 v2, 0xc8

    if-eqz p1, :cond_1

    .line 162
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    goto :goto_1

    .line 164
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    :cond_2
    :goto_1
    return-void
.end method

.method public i(Landroid/content/Context;Z)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 186
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    if-nez v0, :cond_0

    return-void

    .line 189
    :cond_0
    new-instance v0, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$d$xk7cOo_H4swMXj2CUfS2hz4MiHM;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$d$xk7cOo_H4swMXj2CUfS2hz4MiHM;-><init>(Lcom/mimikko/mimikkoui/float_ball/d;Landroid/content/Context;)V

    if-eqz p2, :cond_1

    .line 190
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-eqz p1, :cond_1

    .line 191
    new-instance p1, Lcom/mimikko/mimikkoui/float_ball/c;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    const/4 v2, 0x0

    invoke-direct {p1, p2, v1, v2}, Lcom/mimikko/mimikkoui/float_ball/c;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;Z)V

    .line 192
    iget-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfK:Landroid/graphics/Point;

    iget p2, p2, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfK:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfL:I

    invoke-virtual {p1, p2, v1, v2}, Lcom/mimikko/mimikkoui/float_ball/c;->q(III)V

    .line 193
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/float_ball/c;->getAnimator()Landroid/animation/Animator;

    move-result-object p1

    .line 194
    iget-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->setIsAnim(Z)V

    .line 195
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/d$1;

    invoke-direct {p2, p0, v0}, Lcom/mimikko/mimikkoui/float_ball/d$1;-><init>(Lcom/mimikko/mimikkoui/float_ball/d;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 202
    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    goto :goto_0

    .line 204
    :cond_1
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public v(Landroid/content/Context;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 256
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->btl:I

    if-ne p2, v0, :cond_0

    return-void

    .line 259
    :cond_0
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/float_ball/g;->v(Landroid/content/Context;I)V

    .line 260
    iput p2, p0, Lcom/mimikko/mimikkoui/float_ball/d;->btl:I

    .line 261
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-eqz p1, :cond_1

    .line 262
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setTintColor(I)V

    .line 264
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    if-eqz p1, :cond_2

    .line 265
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->setTintColor(I)V

    :cond_2
    return-void
.end method

.method public w(Landroid/content/Context;I)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 228
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    if-nez v0, :cond_0

    return-void

    .line 231
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getFloatBallProxy()Lcom/mimikko/mimikkoui/float_ball/e;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 232
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/float_ball/e;->getType()I

    move-result v0

    if-ne v0, p2, :cond_1

    const-string p1, "FloatingWindowManager"

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateFloatBallProxy same type FloatBallProxy, type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x0

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 249
    :pswitch_0
    new-instance v0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/a;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/a;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 243
    :pswitch_1
    new-instance v0, Ldef/axv;

    invoke-direct {v0, p1}, Ldef/axv;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 240
    :pswitch_2
    new-instance v0, Ldef/axu;

    invoke-direct {v0, p1}, Ldef/axu;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 246
    :pswitch_3
    new-instance v0, Ldef/axw;

    invoke-direct {v0, p1}, Ldef/axw;-><init>(Landroid/content/Context;)V

    .line 251
    :goto_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/d;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setFloatBallProxy(Lcom/mimikko/mimikkoui/float_ball/e;)V

    .line 252
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/float_ball/g;->x(Landroid/content/Context;I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
