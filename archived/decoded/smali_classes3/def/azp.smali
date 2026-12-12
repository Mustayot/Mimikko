.class public Ldef/azp;
.super Ljava/lang/Object;
.source "QuickMenuTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "QuickMenuTaskUtils"

.field public static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field public static final bXS:I = 0x1

.field public static final bXT:I = 0x2

.field public static final bXU:I = 0x3

.field public static final bXV:I = 0x4

.field public static final bXW:I = 0x5

.field public static final bXX:I = 0x6


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->QUICK_MENU:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static M(Landroid/app/Activity;)Z
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 48
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 49
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v3, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v3, "QuickMenuTaskUtils"

    .line 50
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkAndTipStep1 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v3, "settings_key_quick_menu_type"

    .line 55
    invoke-static {p0, v3, v2}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 57
    :goto_0
    new-instance v4, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v4, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 58
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v2, Lcom/android/launcher3/ba$h;->guide_task_quick_menu_swipe_down:I

    const/16 v4, 0x10

    .line 59
    invoke-virtual {v0, v2, v4, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    if-eqz v3, :cond_2

    sget v2, Lcom/android/launcher3/ba$q;->guide_tip_quick_menu_00:I

    goto :goto_1

    :cond_2
    sget v2, Lcom/android/launcher3/ba$q;->guide_tip_quick_menu_01:I

    :goto_1
    const/16 v3, 0x90

    const/high16 v4, 0x41f00000    # 30.0f

    .line 63
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 60
    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 64
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_3
    return v1
.end method

.method private static a(Landroid/content/Context;Landroid/support/v7/widget/RecyclerView;)I
    .locals 2

    .line 167
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    const-string p0, "QuickMenuTaskUtils"

    .line 169
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hotTextTop: something error, childCount = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 172
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v1, 0x5

    .line 173
    invoke-virtual {p1, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 174
    iget p1, v0, Landroid/graphics/Rect;->bottom:I

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p0

    add-int/2addr p1, p0

    return p1
.end method

.method public static a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;)V
    .locals 8
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_2

    .line 71
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 72
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v1, "QuickMenuTaskUtils"

    .line 73
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkAndTipStep2 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return-void

    .line 77
    :cond_0
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v1

    const/4 v3, 0x6

    if-eq v1, v3, :cond_1

    const-string p0, "QuickMenuTaskUtils"

    .line 79
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "checkAndTipStep2: something error, childCount = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x4

    .line 82
    invoke-virtual {p1, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 83
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 84
    invoke-virtual {v1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 85
    iget v4, v3, Landroid/graphics/Rect;->top:I

    const-string v5, "QuickMenuTaskUtils"

    .line 86
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "checkAndTipStep2 child="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", rect="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    .line 87
    invoke-virtual {p1, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 88
    iget p1, v3, Landroid/graphics/Rect;->bottom:I

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr p1, v1

    .line 90
    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 91
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$h;->guide_task_quick_menu_swipe_left:I

    const/4 v3, 0x0

    .line 92
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->guide_tip_quick_menu_02:I

    const/16 v2, 0x14

    .line 93
    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 95
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_2
    return-void
.end method

.method public static a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_1

    .line 143
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x4

    .line 144
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 145
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v1, "QuickMenuTaskUtils"

    .line 146
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tryShowGuideStep4 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return-void

    .line 150
    :cond_0
    invoke-static {p0, p2}, Ldef/azp;->a(Landroid/content/Context;Landroid/support/v7/widget/RecyclerView;)I

    move-result v1

    .line 151
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 152
    invoke-virtual {p1, v3}, Landroid/support/v7/widget/RecyclerView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 153
    sget v4, Lcom/android/launcher3/ba$h;->guide_task_quick_menu_swipe_up:I

    invoke-static {p0, v4}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 154
    iget v3, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getWidth()I

    move-result p1

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    sub-int/2addr p1, v5

    div-int/lit8 p1, p1, 0x2

    add-int/2addr v3, p1

    .line 155
    new-instance p1, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 156
    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    const/16 v0, 0x21

    const/4 v2, 0x0

    .line 157
    invoke-virtual {p1, v4, v0, v3, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$q;->guide_tip_quick_menu_04:I

    const/16 v3, 0x14

    .line 159
    invoke-virtual {p1, v0, v3, v2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$azp$whYdZOwgl3KiYLeBrux8GUU5LZ8;

    invoke-direct {v0, p0, p2}, Ldef/-$$Lambda$azp$whYdZOwgl3KiYLeBrux8GUU5LZ8;-><init>(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;)V

    .line 161
    invoke-virtual {p1, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    :cond_1
    return-void
.end method

.method public static a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Landroid/view/View;)V
    .locals 7
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_4

    .line 100
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 101
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v1, "QuickMenuTaskUtils"

    .line 102
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tryShowGuideStep3 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return-void

    .line 107
    :cond_0
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v1

    const/4 v3, 0x6

    if-eq v1, v3, :cond_1

    const-string p0, "QuickMenuTaskUtils"

    .line 109
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "checkAndTipStep2: something error, childCount = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 112
    :cond_1
    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->indexOfChild(Landroid/view/View;)I

    move-result v1

    if-gez v1, :cond_2

    const-string v1, "QuickMenuTaskUtils"

    .line 114
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onItemOpen: can not find view in RecyclerView itemView="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    :cond_2
    sget v1, Lcom/android/launcher3/ba$j;->exchange:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 117
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 118
    invoke-virtual {p2, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 119
    invoke-static {p2}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-nez v3, :cond_3

    return-void

    .line 124
    :cond_3
    iget v4, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v5

    div-int/2addr v5, v2

    add-int/2addr v4, v5

    .line 125
    iget v5, v1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr v5, p2

    .line 127
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    const/4 v6, 0x5

    .line 128
    invoke-virtual {p1, v6}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 129
    iget p1, p2, Landroid/graphics/Rect;->bottom:I

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p0, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p2

    add-int/2addr p1, p2

    .line 130
    new-instance p2, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {p2, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 131
    invoke-virtual {p2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    const/4 v0, 0x1

    .line 132
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    iget v0, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    .line 133
    invoke-virtual {p2, v3, v6, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    sget v0, Lcom/android/launcher3/ba$h;->guide_imge_click_large:I

    .line 134
    invoke-virtual {p2, v0, v6, v5, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    sget v0, Lcom/android/launcher3/ba$q;->guide_tip_quick_menu_03:I

    const/16 v1, 0x14

    const/4 v2, 0x0

    .line 136
    invoke-virtual {p2, v0, v1, v2, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 138
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_4
    return-void
.end method

.method public static a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 179
    invoke-static {p0, p1}, Ldef/azp;->a(Landroid/content/Context;Landroid/support/v7/widget/RecyclerView;)I

    move-result p1

    const/high16 v0, 0x41c80000    # 25.0f

    .line 180
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p0

    const/4 v0, 0x5

    .line 181
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p2

    sget v0, Lcom/android/launcher3/ba$h;->guide_imge_click_large:I

    const/4 v1, 0x0

    const/16 v2, 0x21

    .line 182
    invoke-virtual {p2, v0, v2, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    sget p2, Lcom/android/launcher3/ba$q;->guide_tip_quick_menu_05:I

    const/16 v0, 0x14

    .line 185
    invoke-virtual {p0, p2, v0, v1, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    const/4 p1, 0x0

    .line 187
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method private static synthetic a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    .line 161
    invoke-static {p0, p1, p2}, Ldef/azp;->a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Lcom/mimikko/mimikkoui/task/ui/b;)V

    return-void
.end method

.method private static amx()Lcom/mimikko/mimikkoui/task/b;
    .locals 1

    .line 43
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    return-object v0
.end method

.method public static b(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;)V
    .locals 5
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_1

    .line 192
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 193
    invoke-static {}, Ldef/azp;->amx()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v1, "QuickMenuTaskUtils"

    .line 194
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkAndTipStep6 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return-void

    .line 198
    :cond_0
    invoke-static {p0, p1}, Ldef/azp;->a(Landroid/content/Context;Landroid/support/v7/widget/RecyclerView;)I

    move-result p1

    const/high16 v1, 0x41c80000    # 25.0f

    .line 199
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 200
    new-instance v3, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v3, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 201
    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v2, Lcom/android/launcher3/ba$h;->guide_task_quick_menu_swipe_up:I

    const/16 v3, 0x22

    const/4 v4, 0x0

    .line 202
    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->guide_tip_quick_menu_06:I

    const/16 v2, 0x14

    .line 205
    invoke-virtual {v0, v1, v2, v4, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 207
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method public static eD(Landroid/content/Context;)V
    .locals 2

    .line 214
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azp;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1, p0}, Lcom/mimikko/mimikkoui/task/b;->b(Lcom/mimikko/mimikkoui/task/TaskType;Landroid/content/Context;)Z

    return-void
.end method

.method public static synthetic lambda$whYdZOwgl3KiYLeBrux8GUU5LZ8(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Lcom/mimikko/mimikkoui/task/ui/b;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Ldef/azp;->a(Landroid/app/Activity;Landroid/support/v7/widget/RecyclerView;Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method
