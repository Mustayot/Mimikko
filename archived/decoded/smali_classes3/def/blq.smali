.class public Ldef/blq;
.super Ljava/lang/Object;
.source "RewardTaskUtils.java"


# static fields
.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final bXS:I = 0x1

.field private static final bXT:I = 0x2

.field private static final bXU:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->MY_REWARD:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/blq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic A(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 91
    invoke-static {p0, p1}, Ldef/blq;->u(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    return-void
.end method

.method private static synthetic B(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 64
    invoke-static {p0, p1}, Ldef/blq;->t(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    return-void
.end method

.method public static aq(Landroid/app/Activity;)Z
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 30
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 32
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/blq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 36
    :cond_0
    sget v4, Lcom/mimikko/user/b$i;->app_bar_layout:I

    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/support/design/widget/AppBarLayout;

    .line 37
    invoke-virtual {v4, v2, v3}, Landroid/support/design/widget/AppBarLayout;->setExpanded(ZZ)V

    .line 38
    new-instance v2, Ldef/-$$Lambda$blq$zbP6fJnLhxBb7UnUugXahpYw6Gg;

    invoke-direct {v2, p0, v1}, Ldef/-$$Lambda$blq$zbP6fJnLhxBb7UnUugXahpYw6Gg;-><init>(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    invoke-virtual {v4, v2}, Landroid/support/design/widget/AppBarLayout;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return v0
.end method

.method private static c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V
    .locals 7
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 44
    sget v0, Lcom/mimikko/user/b$i;->rlv_reward_progress:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 45
    sget v1, Lcom/mimikko/user/b$i;->tv_reward_next_value:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 46
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 47
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 48
    invoke-virtual {v0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 49
    invoke-virtual {v1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 50
    iget v1, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    add-int/2addr v1, v0

    iput v1, v2, Landroid/graphics/Rect;->left:I

    .line 51
    iget v0, v3, Landroid/graphics/Rect;->bottom:I

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    add-int/2addr v0, v3

    iput v0, v2, Landroid/graphics/Rect;->bottom:I

    .line 52
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    const/4 v1, 0x4

    .line 53
    new-array v1, v1, [F

    int-to-float v0, v0

    const/4 v3, 0x0

    aput v0, v1, v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    aput v4, v1, v5

    const/4 v6, 0x2

    aput v4, v1, v6

    const/4 v4, 0x3

    aput v0, v1, v4

    .line 54
    invoke-static {p0, v2, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;[F)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz p1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 59
    invoke-virtual {v1, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 60
    invoke-virtual {p1, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v1, 0x5

    iget v4, v2, Landroid/graphics/Rect;->left:I

    iget v2, v2, Landroid/graphics/Rect;->top:I

    .line 61
    invoke-virtual {p1, v0, v1, v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$q;->guide_tip_my_reward_01:I

    const/16 v1, 0x90

    const/high16 v2, 0x41a00000    # 20.0f

    .line 63
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    .line 62
    invoke-virtual {p1, v0, v1, v3, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$blq$flJOWsNSDKZWhxzL2PKGoqWuDqo;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$blq$flJOWsNSDKZWhxzL2PKGoqWuDqo;-><init>(Landroid/app/Activity;)V

    .line 64
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static synthetic d(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V
    .locals 0

    .line 38
    invoke-static {p0, p1}, Ldef/blq;->c(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    return-void
.end method

.method public static synthetic lambda$5RMQxqKNCfOcqC9Dm8pemCoWVhA(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blq;->A(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$bBQYy-HKn5IS8K1B1WKiyplVzPk(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blq;->z(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$flJOWsNSDKZWhxzL2PKGoqWuDqo(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blq;->B(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$zbP6fJnLhxBb7UnUugXahpYw6Gg(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/blq;->d(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    return-void
.end method

.method public static t(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 8
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 70
    sget v0, Lcom/mimikko/user/b$i;->rlv_reward_progress:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 71
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 72
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 73
    iget v2, v1, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->left:I

    const/high16 v0, 0x40a00000    # 5.0f

    .line 74
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    const/4 v2, 0x4

    .line 75
    new-array v2, v2, [F

    int-to-float v0, v0

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    aput v4, v2, v5

    const/4 v6, 0x2

    aput v4, v2, v6

    const/4 v4, 0x3

    aput v0, v2, v4

    .line 76
    invoke-static {p0, v1, v2}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;[F)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return v3

    .line 80
    :cond_0
    iget v2, v1, Landroid/graphics/Rect;->left:I

    .line 81
    iget v1, v1, Landroid/graphics/Rect;->top:I

    .line 82
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v7, Lcom/mimikko/user/b$h;->guide_task_quick_menu_swipe_left:I

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 83
    invoke-virtual {p1, v6}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v7, 0x5

    .line 84
    invoke-virtual {p1, v0, v7, v2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const v0, 0x8002

    .line 87
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    div-int/2addr v1, v6

    neg-int v1, v1

    .line 85
    invoke-virtual {p1, v4, v0, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$q;->guide_tip_my_reward_02:I

    const/16 v1, 0x82

    const/high16 v2, 0x41f00000    # 30.0f

    .line 89
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    .line 88
    invoke-virtual {p1, v0, v1, v3, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$blq$5RMQxqKNCfOcqC9Dm8pemCoWVhA;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$blq$5RMQxqKNCfOcqC9Dm8pemCoWVhA;-><init>(Landroid/app/Activity;)V

    .line 90
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return v5
.end method

.method public static u(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 97
    sget v0, Lcom/mimikko/user/b$i;->tv_reward_next_value:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 98
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 99
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 v0, 0x41200000    # 10.0f

    .line 100
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    neg-int v2, v2

    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    neg-int v0, v0

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Rect;->inset(II)V

    .line 101
    invoke-static {p0, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    :cond_0
    const/4 v3, 0x3

    .line 105
    invoke-virtual {p1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v3, 0x5

    iget v4, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    .line 106
    invoke-virtual {p1, v0, v3, v4, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p1, v0, v2, v2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$q;->guide_tip_my_reward_03:I

    const/16 v1, 0x90

    const/high16 v3, 0x41700000    # 15.0f

    .line 110
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 108
    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$blq$bBQYy-HKn5IS8K1B1WKiyplVzPk;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$blq$bBQYy-HKn5IS8K1B1WKiyplVzPk;-><init>(Landroid/app/Activity;)V

    .line 111
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static synthetic z(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 112
    sget-object p2, Ldef/blq;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, p2}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    .line 113
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return-void
.end method
