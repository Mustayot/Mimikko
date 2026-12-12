.class public Ldef/blp;
.super Ljava/lang/Object;
.source "CustomSkinTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CustomSkinTaskUtils"

.field public static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->CUSTOM_SKIN:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/blp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ap(Landroid/app/Activity;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 84
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 87
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 92
    :cond_1
    sget v1, Lcom/mimikko/user/b$i;->diy_image_container:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 93
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 94
    invoke-virtual {v1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 95
    iget v1, v3, Landroid/graphics/Rect;->bottom:I

    iput v1, v3, Landroid/graphics/Rect;->top:I

    .line 96
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v1

    iput v1, v3, Landroid/graphics/Rect;->bottom:I

    const/4 v1, 0x0

    .line 97
    invoke-static {p0, v3, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 99
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 100
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/16 v2, 0x9

    iget v3, v3, Landroid/graphics/Rect;->left:I

    .line 101
    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v2, Lcom/mimikko/user/b$q;->guide_tip_custom_skin_04:I

    const/16 v3, 0x50

    const/high16 v4, 0x41a00000    # 20.0f

    .line 105
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 103
    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$blp$bBz9LnZ_2pAczDEJ6hfSf-zRj2U;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$blp$bBz9LnZ_2pAczDEJ6hfSf-zRj2U;-><init>(Landroid/app/Activity;)V

    .line 106
    invoke-virtual {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public static synthetic lambda$bBz9LnZ_2pAczDEJ6hfSf-zRj2U(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/blp;->y(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static s(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 61
    sget v0, Lcom/mimikko/user/b$i;->iv_skin_custom:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 62
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 63
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 64
    sget v0, Lcom/mimikko/user/b$i;->cb_skin_custom:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 65
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 66
    invoke-virtual {v0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 67
    iget v0, v2, Landroid/graphics/Rect;->bottom:I

    iput v0, v1, Landroid/graphics/Rect;->bottom:I

    const/high16 v0, 0x41700000    # 15.0f

    .line 68
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    neg-int v0, v0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    neg-int v2, v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Rect;->inset(II)V

    const/high16 v0, 0x40a00000    # 5.0f

    .line 69
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v1, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v2, 0x3

    .line 71
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    const/4 v3, 0x5

    .line 72
    invoke-virtual {p1, v0, v3, v2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$h;->guide_imge_click:I

    const/high16 v1, 0x41a00000    # 20.0f

    .line 74
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    neg-int v2, v2

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    neg-int v3, v3

    const/16 v4, 0x880

    .line 73
    invoke-virtual {p1, v0, v4, v2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$q;->guide_tip_custom_skin_03:I

    .line 76
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p0

    const/16 v1, 0x82

    const/4 v2, 0x0

    .line 75
    invoke-virtual {p1, v0, v1, v2, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    const/4 p1, 0x0

    .line 77
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public static u(Landroid/app/Activity;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 33
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 36
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/blp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 41
    :cond_1
    sget v1, Lcom/mimikko/user/b$i;->custom_skin_container:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 42
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 43
    invoke-virtual {v1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/4 v1, 0x0

    .line 44
    invoke-static {p0, v3, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 46
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 47
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x5

    iget v5, v3, Landroid/graphics/Rect;->left:I

    iget v3, v3, Landroid/graphics/Rect;->top:I

    .line 48
    invoke-virtual {v0, v4, v2, v5, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v2, Lcom/mimikko/user/b$q;->guide_tip_custom_skin_02:I

    const/16 v3, 0x90

    const/high16 v4, 0x41a00000    # 20.0f

    .line 50
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 49
    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    new-instance v1, Ldef/blp$1;

    invoke-direct {v1, p0}, Ldef/blp$1;-><init>(Landroid/app/Activity;)V

    .line 51
    invoke-virtual {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic y(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 107
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    .line 108
    sget-object p1, Ldef/blp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method
