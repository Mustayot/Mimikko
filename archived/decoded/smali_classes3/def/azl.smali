.class public Ldef/azl;
.super Ljava/lang/Object;
.source "AppInfoTaskUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AppInfoTaskUtils"

.field private static final bXR:Lcom/mimikko/mimikkoui/task/TaskType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    sget-object v0, Lcom/mimikko/mimikkoui/task/TaskType;->LAUNCHER_APP_INFO:Lcom/mimikko/mimikkoui/task/TaskType;

    sput-object v0, Ldef/azl;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static E(Landroid/app/Activity;)Z
    .locals 2
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 42
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azl;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/b;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskType;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 43
    invoke-static {p0}, Ldef/azl;->F(Landroid/app/Activity;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static F(Landroid/app/Activity;)Z
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 49
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azl;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 50
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v3, Ldef/azl;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v3}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v3, "AppInfoTaskUtils"

    .line 51
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tipLongClickWorkspace "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return v1

    .line 55
    :cond_0
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    const/high16 v4, 0x42880000    # 68.0f

    invoke-static {p0, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v3, v4

    .line 56
    new-instance v4, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v4, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 57
    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v4, Lcom/android/launcher3/ba$h;->guide_imge_click_large:I

    const/16 v5, 0x14

    .line 58
    invoke-virtual {v0, v4, v5, v1, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    sget v3, Lcom/android/launcher3/ba$q;->guide_tip_launcher_info_01:I

    const/16 v4, 0x90

    const/high16 v5, 0x42000000    # 32.0f

    .line 62
    invoke-static {p0, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    .line 60
    invoke-virtual {v0, v3, v4, v1, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 63
    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    return v2

    :cond_1
    return v1
.end method

.method public static a(Landroid/view/ViewGroup;Ljava/lang/Object;)V
    .locals 13
    .param p0    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 70
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azl;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskType;I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 71
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azl;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object v0

    const-string v1, "AppInfoTaskUtils"

    .line 72
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tipClickAppInfoItem "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return-void

    .line 76
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 77
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    .line 81
    :cond_1
    new-array p1, v2, [I

    .line 82
    invoke-virtual {p0, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    const-string v3, "AppInfoTaskUtils"

    .line 83
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tipClickAppInfoItem location="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", width="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", height="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 83
    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 88
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 89
    instance-of v5, p0, Landroid/widget/ImageView;

    const/4 v6, -0x1

    if-eqz v5, :cond_2

    const/high16 v3, 0x42000000    # 32.0f

    .line 90
    invoke-static {v1, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 91
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    sub-int/2addr v5, v3

    div-int/2addr v5, v2

    iput v5, v4, Landroid/graphics/Rect;->left:I

    .line 92
    iget v5, v4, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v3

    iput v5, v4, Landroid/graphics/Rect;->right:I

    .line 93
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v5

    sub-int/2addr v5, v3

    div-int/2addr v5, v2

    iput v5, v4, Landroid/graphics/Rect;->top:I

    .line 94
    iget v5, v4, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v3

    iput v5, v4, Landroid/graphics/Rect;->bottom:I

    .line 95
    invoke-static {p0, v4, v6}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/view/View;Landroid/graphics/Rect;I)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_0

    .line 96
    :cond_2
    instance-of v5, p0, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    if-eqz v5, :cond_3

    .line 97
    move-object v3, p0

    check-cast v3, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    .line 98
    invoke-virtual {v3}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getIconView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v5

    div-int/2addr v5, v2

    iput v5, v4, Landroid/graphics/Rect;->left:I

    .line 99
    invoke-virtual {v3}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getBubbleText()Lcom/android/launcher3/BubbleTextView;

    move-result-object v5

    .line 100
    invoke-virtual {v5}, Landroid/widget/TextView;->getTotalPaddingLeft()I

    move-result v7

    int-to-float v7, v7

    .line 101
    invoke-virtual {v5}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v8

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    add-float/2addr v7, v5

    const/high16 v5, 0x41f00000    # 30.0f

    .line 102
    invoke-static {v1, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v7, v8

    float-to-int v7, v7

    iput v7, v4, Landroid/graphics/Rect;->right:I

    .line 103
    invoke-static {v1, v5}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    .line 104
    invoke-virtual {v3}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getIconView()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    const/high16 v8, 0x40c00000    # 6.0f

    .line 105
    invoke-static {v1, v8}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v8

    mul-int/lit8 v8, v8, 0x2

    add-int/2addr v7, v8

    .line 103
    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 106
    invoke-virtual {v3}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getHeight()I

    move-result v3

    sub-int/2addr v3, v5

    div-int/2addr v3, v2

    iput v3, v4, Landroid/graphics/Rect;->top:I

    .line 107
    iget v3, v4, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v5

    iput v3, v4, Landroid/graphics/Rect;->bottom:I

    .line 108
    invoke-static {p0, v4, v6}, Lcom/mimikko/mimikkoui/task/h;->a(Landroid/view/View;Landroid/graphics/Rect;I)Landroid/graphics/Bitmap;

    move-result-object v3

    :cond_3
    :goto_0
    if-nez v3, :cond_4

    const-string p0, "AppInfoTaskUtils"

    const-string p1, "tipClickAppInfoItem can not get bitmap"

    .line 111
    invoke-static {p0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    const/4 p0, 0x0

    .line 114
    aget v5, p1, p0

    iget v6, v4, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v6

    aput v5, p1, p0

    const/4 v5, 0x1

    .line 115
    aget v6, p1, v5

    iget v4, v4, Landroid/graphics/Rect;->top:I

    add-int/2addr v6, v4

    aput v6, p1, v5

    .line 117
    invoke-static {v1}, Ldef/bhk;->gj(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v4

    .line 118
    new-instance v6, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-direct {v6, v7, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 119
    sget v3, Lcom/android/launcher3/ba$h;->guide_imge_click:I

    invoke-static {v1, v3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/high16 v7, 0x41700000    # 15.0f

    .line 121
    invoke-static {v1, v7}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    .line 123
    invoke-static {v1, v8}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, -0x40000000    # -2.0f

    .line 124
    invoke-static {v1, v9}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v9

    .line 125
    aget v10, p1, p0

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v11

    add-int/2addr v10, v11

    add-int/2addr v10, v8

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v11

    add-int/2addr v10, v11

    iget v11, v4, Landroid/graphics/Point;->x:I

    if-ge v10, v11, :cond_5

    const/16 v10, 0x200

    goto :goto_1

    .line 129
    :cond_5
    aget v10, p1, p0

    sub-int/2addr v10, v8

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v8

    sub-int v8, v10, v8

    const/4 v10, 0x1

    .line 131
    :goto_1
    aget v11, p1, v5

    sub-int/2addr v11, v9

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v12

    add-int/2addr v11, v12

    const/high16 v12, 0x42700000    # 60.0f

    .line 132
    invoke-static {v1, v12}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v12

    add-int/2addr v11, v12

    iget v4, v4, Landroid/graphics/Point;->y:I

    if-ge v11, v4, :cond_6

    or-int/lit16 v4, v10, 0x1000

    const/16 v10, 0x4080

    neg-int v9, v9

    goto :goto_2

    :cond_6
    or-int/lit16 v4, v10, 0x2000

    const/16 v10, 0x4040

    neg-int v7, v7

    .line 141
    :goto_2
    new-instance v11, Lcom/mimikko/mimikkoui/task/ui/b;

    invoke-direct {v11, v1, v0}, Lcom/mimikko/mimikkoui/task/ui/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    .line 142
    invoke-virtual {v11, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->nB(I)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    .line 143
    invoke-virtual {v0, v5}, Lcom/mimikko/mimikkoui/task/ui/b;->eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object v0

    const/4 v2, 0x5

    aget v11, p1, p0

    aget p1, p1, v5

    .line 144
    invoke-virtual {v0, v6, v2, v11, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    .line 145
    invoke-virtual {p1, v3, v4, v8, v9}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$q;->guide_tip_launcher_info_02:I

    .line 146
    invoke-virtual {p1, v0, v10, p0, v7}, Lcom/mimikko/mimikkoui/task/ui/b;->s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p0

    .line 149
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->aa(Landroid/app/Activity;)V

    :cond_7
    return-void
.end method

.method public static amw()V
    .locals 2

    .line 154
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Ldef/azl;->bXR:Lcom/mimikko/mimikkoui/task/TaskType;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->d(Lcom/mimikko/mimikkoui/task/TaskType;)Z

    return-void
.end method
