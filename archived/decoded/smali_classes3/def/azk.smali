.class public Ldef/azk;
.super Ljava/lang/Object;
.source "AppDrawerTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AppDrawerTaskUtils"

.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;

.field private static final bXS:I = 0x1

.field private static final bXT:I = 0x2

.field private static final bXU:I = 0x3

.field private static final bXV:I = 0x4

.field private static final bXW:I = 0x5

.field private static final bXX:I = 0x6


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->APP_DRAWER:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static C(Landroid/app/Activity;)Z
    .locals 7
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 65
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 67
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    return v3

    .line 71
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/android/launcher3/ba$h;->guide_task_quick_menu_swipe_up:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 72
    new-instance v5, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v5, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 73
    invoke-virtual {v5, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/16 v2, 0x30

    .line 74
    invoke-virtual {v1, v4, v2, v3, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$q;->guide_tip_app_drawer_02:I

    const/16 v5, 0x14

    .line 77
    invoke-static {p0}, Ldef/bhk;->go(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x4

    add-int/2addr v6, v4

    .line 75
    invoke-virtual {v1, v2, v5, v3, v6}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    .line 78
    invoke-virtual {v1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_1
    return v0
.end method

.method public static D(Landroid/app/Activity;)Z
    .locals 1

    .line 193
    sget-object v0, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    move-result p0

    return p0
.end method

.method public static a(Landroid/content/Context;Landroid/view/View;)Z
    .locals 11
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 84
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 86
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    const/4 v3, 0x2

    .line 87
    new-array v4, v3, [I

    .line 88
    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 89
    invoke-static {p1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 90
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v6

    const/4 v7, 0x0

    aget v8, v4, v7

    sub-int/2addr v6, v8

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v8

    sub-int/2addr v6, v8

    if-eqz v5, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcom/android/launcher3/ba$h;->guide_task_arrow_to_right:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    .line 95
    new-instance v9, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v9, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 96
    invoke-virtual {v9, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/4 v2, 0x6

    const/4 v9, 0x1

    aget v10, v4, v9

    .line 97
    invoke-virtual {v1, v5, v2, v6, v10}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/16 v2, 0x104

    aget v4, v4, v9

    .line 100
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    div-int/2addr p1, v3

    add-int/2addr v4, p1

    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    div-int/2addr p1, v3

    sub-int/2addr v4, p1

    .line 98
    invoke-virtual {v1, v8, v2, v7, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v1, Lcom/android/launcher3/ba$q;->guide_tip_app_drawer_03:I

    const/16 v2, 0x880

    const/high16 v3, 0x41700000    # 15.0f

    .line 103
    invoke-static {p0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 101
    invoke-virtual {p1, v1, v2, v7, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    check-cast p0, Landroid/app/Activity;

    .line 104
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    goto :goto_1

    :cond_1
    :goto_0
    return v7

    :cond_2
    :goto_1
    return v0
.end method

.method public static b(Landroid/content/Context;Landroid/view/View;)Z
    .locals 8
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 110
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 112
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    sget-object v3, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v1

    .line 113
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 114
    invoke-virtual {p1, v3}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 115
    move-object p1, p0

    check-cast p1, Landroid/app/Activity;

    const/high16 v4, 0x40a00000    # 5.0f

    .line 116
    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 115
    invoke-static {p1, v3, v4}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    if-nez v1, :cond_0

    goto :goto_0

    .line 120
    :cond_0
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v6

    iget v7, v3, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v7

    .line 121
    new-instance v7, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v7, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 122
    invoke-virtual {v7, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    const/4 v1, 0x6

    iget v2, v3, Landroid/graphics/Rect;->top:I

    .line 123
    invoke-virtual {p0, v4, v1, v6, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    sget v1, Lcom/android/launcher3/ba$h;->guide_imge_click:I

    const/16 v2, 0x880

    .line 124
    invoke-virtual {p0, v1, v2, v5, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    sget v1, Lcom/android/launcher3/ba$q;->guide_tip_app_drawer_04:I

    .line 126
    invoke-virtual {p0, v1, v2, v5, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    const/16 v1, 0x8

    .line 128
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    .line 129
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    goto :goto_1

    :cond_1
    :goto_0
    return v5

    :cond_2
    :goto_1
    return v0
.end method

.method public static h(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z
    .locals 9
    .param p0    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 39
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 41
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jB()Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x2

    .line 42
    new-array v3, v3, [I

    .line 43
    invoke-virtual {v1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 44
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v4

    sget-object v5, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v4, v5}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v4

    .line 45
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/android/launcher3/ba$h;->guide_task_arrow_to_bottom:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 46
    invoke-static {v1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 47
    invoke-static {p0}, Lcom/mimikko/mimikkoui/task/h;->Z(Landroid/app/Activity;)I

    move-result v7

    aget v8, v3, v2

    sub-int/2addr v7, v8

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v7, v1

    const/4 v1, 0x0

    if-eqz v4, :cond_1

    if-nez v6, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    new-instance v8, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v8, p0, v4}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 52
    invoke-virtual {v8, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    const/16 v4, 0x9

    aget v3, v3, v1

    .line 53
    invoke-virtual {v2, v6, v4, v3, v7}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    const/16 v3, 0x50

    .line 55
    invoke-virtual {v2, v5, v3, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    sget v4, Lcom/android/launcher3/ba$q;->guide_tip_app_drawer_01:I

    .line 57
    invoke-virtual {v2, v4, v3, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    .line 59
    invoke-virtual {v1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    goto :goto_1

    :cond_1
    :goto_0
    return v1

    :cond_2
    :goto_1
    return v0
.end method

.method public static i(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z
    .locals 9
    .param p0    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 135
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 137
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jB()Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x2

    .line 138
    new-array v3, v3, [I

    .line 139
    invoke-virtual {v1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 140
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v4

    sget-object v5, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v4, v5}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v4

    .line 141
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcom/android/launcher3/ba$h;->guide_task_arrow_to_bottom:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 142
    invoke-static {v1}, Ldef/bhv;->cb(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 143
    invoke-static {p0}, Lcom/mimikko/mimikkoui/task/h;->Z(Landroid/app/Activity;)I

    move-result v7

    const/4 v8, 0x1

    aget v8, v3, v8

    sub-int/2addr v7, v8

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v7, v1

    const/4 v1, 0x0

    if-eqz v4, :cond_1

    if-nez v6, :cond_0

    goto :goto_0

    .line 147
    :cond_0
    new-instance v8, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v8, p0, v4}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 148
    invoke-virtual {v8, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    const/16 v4, 0x9

    aget v3, v3, v1

    .line 149
    invoke-virtual {v2, v6, v4, v3, v7}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    const/16 v3, 0x50

    .line 151
    invoke-virtual {v2, v5, v3, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    sget v4, Lcom/android/launcher3/ba$q;->guide_tip_app_drawer_05:I

    .line 153
    invoke-virtual {v2, v4, v3, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    .line 155
    invoke-virtual {v1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    goto :goto_1

    :cond_1
    :goto_0
    return v1

    :cond_2
    :goto_1
    return v0
.end method

.method public static j(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z
    .locals 10
    .param p0    # Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 161
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 163
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v3

    sget-object v4, Ldef/azk;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v3, v4}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v3

    .line 164
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->jr()Lcom/android/launcher3/BaseContainerView;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getSearchBar()Ldef/aye;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    .line 165
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->ajw()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 167
    sget v5, Lcom/android/launcher3/ba$j;->right_icon:I

    invoke-virtual {v4, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 168
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 169
    invoke-virtual {v4, v5}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 170
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget v7, Lcom/android/launcher3/ba$h;->guide_imge_click:I

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    const/high16 v7, 0x40a00000    # 5.0f

    .line 172
    invoke-static {p0, v7}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v7

    .line 171
    invoke-static {p0, v5, v7}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/app/Activity;Landroid/graphics/Rect;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 173
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v8

    iget v9, v5, Landroid/graphics/Rect;->left:I

    sub-int/2addr v8, v9

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    sub-int/2addr v8, v4

    if-eqz v3, :cond_1

    if-nez v7, :cond_0

    goto :goto_0

    .line 177
    :cond_0
    new-instance v4, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v4, p0, v3}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 178
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v3

    iget v4, v5, Landroid/graphics/Rect;->top:I

    .line 179
    invoke-virtual {v3, v7, v2, v8, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    const/16 v3, 0x880

    .line 180
    invoke-virtual {v2, v6, v3, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v2

    sget v4, Lcom/android/launcher3/ba$q;->guide_tip_app_drawer_06:I

    .line 181
    invoke-virtual {v2, v4, v3, v1, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    const/16 v2, 0x8

    .line 183
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nE(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v1

    .line 184
    invoke-virtual {v1, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    goto :goto_1

    :cond_1
    :goto_0
    return v1

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_1
    return v0
.end method
