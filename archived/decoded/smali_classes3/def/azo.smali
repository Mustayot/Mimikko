.class public Ldef/azo;
.super Ljava/lang/Object;
.source "OverViewTaskUtils.java"


# static fields
.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final bXS:I = 0x1

.field private static final bXT:I = 0x2

.field private static final bXU:I = 0x3

.field private static final bXV:I = 0x4

.field private static final bXW:I = 0x5

.field private static final bXX:I = 0x6

.field private static final bXY:I = 0x7


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static H(Landroid/app/Activity;)Z
    .locals 6

    .line 41
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 43
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v3, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    .line 44
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$h;->guide_imge_click_large:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 45
    invoke-static {p0, v3}, Ldef/azo;->a(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;)I

    move-result v4

    .line 46
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 47
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/16 v5, 0x14

    .line 48
    invoke-virtual {v0, v3, v5, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v3, Lcom/android/launcher3/ba$q;->guide_tip_overview_01:I

    const/16 v4, 0x90

    const/high16 v5, 0x42000000    # 32.0f

    .line 51
    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    .line 50
    invoke-virtual {v0, v3, v4, v1, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 52
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    return v2

    :cond_0
    return v1
.end method

.method public static I(Landroid/app/Activity;)V
    .locals 7

    .line 59
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 61
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    .line 62
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/android/launcher3/ba$h;->guide_task_quick_menu_swipe_left:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 63
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v3

    .line 64
    invoke-static {p0, v1}, Ldef/azo;->a(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;)I

    move-result v4

    .line 65
    div-int/lit8 v5, v3, 0x2

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v6

    add-int/2addr v6, v5

    if-le v6, v3, :cond_0

    .line 66
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    sub-int v5, v3, v5

    .line 68
    :cond_0
    new-instance v3, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v3, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 69
    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x5

    .line 70
    invoke-virtual {v0, v1, v2, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->guide_tip_overview_02:I

    const/16 v2, 0x90

    const/4 v3, 0x0

    const/high16 v4, 0x42000000    # 32.0f

    .line 72
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 71
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 73
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method public static J(Landroid/app/Activity;)V
    .locals 6

    .line 109
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 111
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    .line 112
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/android/launcher3/ba$h;->guide_task_swipe_click_left:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 113
    invoke-static {p0}, Ldef/bhk;->gn(Landroid/content/Context;)I

    move-result v3

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v3, v4

    .line 114
    invoke-static {p0, v1}, Ldef/azo;->a(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;)I

    move-result v4

    .line 115
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 116
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x5

    .line 117
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->guide_tip_overview_04:I

    const/16 v2, 0x90

    const/4 v3, 0x0

    const/high16 v4, 0x42000000    # 32.0f

    .line 119
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 118
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 120
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public static K(Landroid/app/Activity;)V
    .locals 5

    .line 164
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 166
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    .line 167
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/android/launcher3/ba$h;->guide_imge_click_large:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 168
    invoke-static {p0, v1}, Ldef/azo;->a(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;)I

    move-result v3

    .line 169
    new-instance v4, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v4, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 170
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/16 v2, 0x14

    const/4 v4, 0x0

    .line 171
    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->guide_tip_overview_07:I

    const/16 v2, 0x90

    const/high16 v3, 0x42000000    # 32.0f

    .line 173
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 172
    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 174
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public static L(Landroid/app/Activity;)V
    .locals 2

    .line 179
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/task/TaskType;->OVERVIEW:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1, p0}, Lcom/mimikko/mimikkoui/task/b;->b(Lcom/mimikko/mimikkoui/task/TaskType;Landroid/content/Context;)Z

    return-void
.end method

.method private static a(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;)I
    .locals 2

    const/high16 v0, 0x42000000    # 32.0f

    .line 183
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 184
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 185
    invoke-static {p0}, Ldef/bhk;->go(Landroid/content/Context;)I

    move-result p0

    .line 186
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    add-int/2addr p1, v1

    add-int/2addr p1, v0

    div-int/lit8 p1, p1, 0x2

    sub-int/2addr p0, p1

    return p0
.end method

.method public static a(Landroid/app/Activity;Landroid/graphics/Point;ZF)V
    .locals 4

    .line 78
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 80
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 81
    sget v1, Lcom/android/launcher3/ba$q;->workspace_add_new_page_tip:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const/high16 v1, 0x41600000    # 14.0f

    mul-float v1, v1, p3

    .line 82
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, -0x1

    .line 83
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p2, :cond_0

    .line 84
    sget p2, Lcom/android/launcher3/ba$h;->workspace_add_new_page_01_40dp:I

    .line 85
    invoke-static {p0, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_0

    :cond_0
    sget p2, Lcom/android/launcher3/ba$h;->workspace_add_new_page_02_40dp:I

    .line 86
    invoke-static {p0, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 87
    :goto_0
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, p3

    float-to-int v1, v1

    .line 88
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, p3

    float-to-int p3, v3

    const/4 v3, 0x0

    .line 89
    invoke-virtual {p2, v3, v3, v1, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 p3, 0x0

    .line 90
    invoke-virtual {v0, p3, p2, p3, p3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 91
    invoke-virtual {v0, v3, v3}, Landroid/widget/TextView;->measure(II)V

    .line 92
    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result p3

    invoke-virtual {v0, v3, v3, p2, p3}, Landroid/widget/TextView;->layout(IIII)V

    .line 93
    invoke-static {v0}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 94
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p3

    sget-object v0, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {p3, v0}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p3

    .line 95
    new-instance v0, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v0, p0, p3}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 96
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p3

    const/4 v0, 0x5

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget v2, p1, Landroid/graphics/Point;->y:I

    .line 97
    invoke-virtual {p3, p2, v0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    sget p3, Lcom/android/launcher3/ba$h;->guide_imge_click:I

    const/16 v0, 0x204

    iget p1, p1, Landroid/graphics/Point;->y:I

    .line 98
    invoke-virtual {p2, p3, v0, v3, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$q;->guide_tip_overview_03:I

    const/16 p3, 0x82

    const/high16 v0, 0x41f00000    # 30.0f

    .line 101
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 100
    invoke-virtual {p1, p2, p3, v3, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/4 p2, 0x1

    .line 102
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 103
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method public static a(Landroid/app/Activity;Landroid/view/View;)V
    .locals 9

    .line 145
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 147
    new-array v0, v0, [I

    .line 148
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    .line 149
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$h;->guide_imge_click:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 150
    invoke-static {p1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 151
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 152
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 153
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/4 v2, 0x5

    const/4 v5, 0x0

    aget v6, v0, v5

    const/4 v7, 0x1

    aget v8, v0, v7

    .line 154
    invoke-virtual {v1, v4, v2, v6, v8}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/16 v2, 0x14

    aget v0, v0, v7

    .line 156
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr v0, p1

    .line 155
    invoke-virtual {v1, v3, v2, v5, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$q;->guide_tip_overview_06:I

    const/16 v1, 0x90

    const/high16 v2, 0x41a00000    # 20.0f

    .line 158
    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    .line 157
    invoke-virtual {p1, v0, v1, v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 159
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public static a(Landroid/app/Activity;Landroid/widget/ImageView;)V
    .locals 8

    .line 126
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 128
    new-array v0, v0, [I

    .line 129
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/azo;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    .line 130
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->getLocationOnScreen([I)V

    .line 131
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$h;->guide_task_swipe_click_top:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 132
    invoke-static {p1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 133
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v4

    invoke-virtual {v4}, Ldef/bja;->getSkinThemeColor()I

    move-result v4

    invoke-static {p1, v4}, Ldef/bhs;->c(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 134
    invoke-static {p0}, Ldef/bhk;->go(Landroid/content/Context;)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f666666    # 0.9f

    mul-float v5, v5, v6

    sub-float/2addr v4, v5

    float-to-int v4, v4

    .line 135
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 136
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/4 v5, 0x0

    aget v6, v0, v5

    const/4 v7, 0x1

    aget v0, v0, v7

    .line 137
    invoke-virtual {v1, p1, v2, v6, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/16 v0, 0x14

    .line 138
    invoke-virtual {p1, v3, v0, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$q;->guide_tip_overview_05:I

    const/16 v1, 0x30

    .line 139
    invoke-virtual {p1, v0, v1, v5, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 140
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
