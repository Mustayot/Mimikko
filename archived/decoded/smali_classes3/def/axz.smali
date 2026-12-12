.class public Ldef/axz;
.super Ljava/lang/Object;
.source "DailyAmwayTaskUtils.java"


# static fields
.field public static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final bXT:I = 0x2

.field private static final bXU:I = 0x3

.field private static final bXV:I = 0x4

.field private static final bXW:I = 0x5

.field private static bYb:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->AMWAY_DAILY:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/axz;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v0, 0x0

    .line 32
    sput v0, Ldef/axz;->bYb:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static A(Landroid/app/Activity;)V
    .locals 1
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 152
    sget-object v0, Ldef/axz;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method

.method private static synthetic B(Landroid/app/Activity;)V
    .locals 3

    .line 80
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fK(Landroid/content/Context;)Lcom/mimikko/mimikkoui/task/c;

    move-result-object v0

    .line 81
    instance-of v1, v0, Lcom/mimikko/mimikkoui/task/ui/b;

    if-eqz v1, :cond_1

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/task/c;->asL()Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    iget v1, v1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_1

    .line 82
    sget v1, Ldef/axz;->bYb:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Ldef/axz;->bYb:I

    .line 83
    sget v1, Ldef/axz;->bYb:I

    const/4 v2, 0x3

    if-le v1, v2, :cond_0

    return-void

    .line 86
    :cond_0
    check-cast v0, Lcom/mimikko/mimikkoui/task/ui/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->eD(Z)V

    .line 87
    invoke-static {p0, v0}, Ldef/axz;->i(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    :cond_1
    return-void
.end method

.method private static ahP()Lcom/mimikko/mimikkoui/task/b;
    .locals 1

    .line 35
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic i(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 124
    invoke-static {p0, p1}, Ldef/axz;->l(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    return-void
.end method

.method private static i(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 56
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v1, 0x0

    .line 57
    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 58
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v2

    iput v2, v0, Landroid/graphics/Rect;->right:I

    .line 59
    iput v1, v0, Landroid/graphics/Rect;->top:I

    const v2, 0x43938000    # 295.0f

    .line 60
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/graphics/Rect;->bottom:I

    .line 61
    invoke-static {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-nez v2, :cond_0

    .line 63
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->close()V

    return v1

    .line 66
    :cond_0
    invoke-static {p0}, Ldef/axz;->z(Landroid/app/Activity;)V

    const/4 v3, 0x2

    .line 67
    invoke-virtual {p1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v3, 0x1

    .line 68
    invoke-virtual {p1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 v4, 0x5

    iget v5, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    .line 69
    invoke-virtual {p1, v2, v4, v5, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$o;->guide_tip_amway_02:I

    const/16 v2, 0x90

    const/high16 v4, 0x41a00000    # 20.0f

    .line 71
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 70
    invoke-virtual {p1, v0, v2, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$axz$9_tMGJn-jTa7-b92YpjEf70NElw;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$axz$9_tMGJn-jTa7-b92YpjEf70NElw;-><init>(Landroid/app/Activity;)V

    .line 72
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return v3
.end method

.method private static synthetic j(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 105
    invoke-static {p0, p1}, Ldef/axz;->k(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    return-void
.end method

.method public static j(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 93
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 94
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v1

    const/high16 v2, 0x426e0000    # 59.5f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 95
    iget v1, v0, Landroid/graphics/Rect;->right:I

    const v2, 0x4254cccd    # 53.2f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    const/high16 v1, 0x43960000    # 300.0f

    .line 96
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 97
    iget v1, v0, Landroid/graphics/Rect;->top:I

    const/high16 v2, 0x41c80000    # 25.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    const/high16 v1, 0x40a00000    # 5.0f

    .line 98
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x3

    .line 100
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    const/4 v3, 0x5

    .line 101
    invoke-virtual {p1, v1, v3, v2, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$o;->guide_tip_amway_03:I

    const/high16 v1, 0x41a00000    # 20.0f

    .line 103
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    const/16 v2, 0x82

    const/4 v3, 0x0

    .line 102
    invoke-virtual {p1, v0, v2, v3, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$axz$0FRHrzC4ERzwzG5Fg0BnHpIdJXk;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$axz$0FRHrzC4ERzwzG5Fg0BnHpIdJXk;-><init>(Landroid/app/Activity;)V

    .line 104
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static synthetic k(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 73
    invoke-static {p0, p1}, Ldef/axz;->j(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    return-void
.end method

.method public static k(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 112
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 113
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 114
    iget v1, v0, Landroid/graphics/Rect;->right:I

    const v3, 0x4254cccd    # 53.2f

    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Rect;->left:I

    const/high16 v1, 0x43960000    # 300.0f

    .line 115
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 116
    iget v1, v0, Landroid/graphics/Rect;->top:I

    const/high16 v3, 0x41c80000    # 25.0f

    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    add-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 117
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x4

    .line 119
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    const/4 v3, 0x5

    .line 120
    invoke-virtual {p1, v1, v3, v2, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$o;->guide_tip_amway_04:I

    const/high16 v1, 0x41a00000    # 20.0f

    .line 122
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    const/16 v2, 0x82

    const/4 v3, 0x0

    .line 121
    invoke-virtual {p1, v0, v2, v3, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$axz$mkKOFaaoMnOgOoePLNgk-5RfyDg;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$axz$mkKOFaaoMnOgOoePLNgk-5RfyDg;-><init>(Landroid/app/Activity;)V

    .line 123
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static l(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/mimikko/mimikkoui/task/ui/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 130
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->right_picture:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 134
    :cond_0
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 135
    invoke-virtual {v0, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    const/high16 v0, 0x40a00000    # 5.0f

    .line 136
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Rect;->inset(II)V

    .line 137
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v2, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v3, 0x5

    .line 139
    invoke-virtual {p1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    iget v4, v2, Landroid/graphics/Rect;->left:I

    iget v2, v2, Landroid/graphics/Rect;->top:I

    .line 140
    invoke-virtual {p1, v0, v3, v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$h;->guide_imge_click:I

    const/16 v2, 0x4080

    const/high16 v3, 0x41000000    # 8.0f

    .line 142
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    neg-int v3, v3

    .line 141
    invoke-virtual {p1, v0, v2, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$o;->guide_tip_amway_05:I

    const/16 v2, 0x82

    const/high16 v3, 0x41a00000    # 20.0f

    .line 144
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 143
    invoke-virtual {p1, v0, v2, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 145
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/b;->asW()Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/16 v0, 0x80

    .line 146
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 147
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic lambda$0FRHrzC4ERzwzG5Fg0BnHpIdJXk(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/axz;->j(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$9_tMGJn-jTa7-b92YpjEf70NElw(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/axz;->k(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static synthetic lambda$WcMXC6b1dxDo5qoJzZpvDoCWCkE(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Ldef/axz;->B(Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic lambda$mkKOFaaoMnOgOoePLNgk-5RfyDg(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/axz;->i(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method public static x(Landroid/app/Activity;)Z
    .locals 2
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 39
    invoke-static {}, Ldef/axz;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p0

    sget-object v0, Ldef/axz;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result p0

    return p0
.end method

.method public static y(Landroid/app/Activity;)Z
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 43
    invoke-static {}, Ldef/axz;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/axz;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 45
    invoke-static {}, Ldef/axz;->ahP()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v2, Ldef/axz;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 46
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    sput v2, Ldef/axz;->bYb:I

    .line 50
    new-instance v2, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v2, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    invoke-static {p0, v2}, Ldef/axz;->i(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/b;)Z

    goto :goto_1

    :cond_1
    :goto_0
    return v2

    :cond_2
    :goto_1
    return v0
.end method

.method private static z(Landroid/app/Activity;)V
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 79
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$axz$WcMXC6b1dxDo5qoJzZpvDoCWCkE;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$axz$WcMXC6b1dxDo5qoJzZpvDoCWCkE;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
