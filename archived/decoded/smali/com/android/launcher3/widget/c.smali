.class public Lcom/android/launcher3/widget/c;
.super Lcom/android/launcher3/graphics/DragPreviewProvider;
.source "PendingItemDragHelper.java"


# static fields
.field private static final aoF:F = 1.25f


# instance fields
.field private WN:Landroid/widget/RemoteViews;

.field private final aoG:Lcom/android/launcher3/av;

.field private aoH:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/android/launcher3/graphics/DragPreviewProvider;-><init>(Landroid/view/View;)V

    .line 57
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/av;

    iput-object p1, p0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Rect;IILandroid/graphics/Point;Lcom/android/launcher3/l;Lcom/android/launcher3/dragndrop/d;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    .line 75
    iget-object v5, v0, Lcom/android/launcher3/widget/c;->mView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v5

    .line 76
    invoke-static {v5}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v6

    .line 84
    iget-object v7, v0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    instance-of v7, v7, Lcom/android/launcher3/widget/b;

    const/4 v12, 0x0

    const/4 v8, 0x1

    const/4 v13, 0x0

    if-eqz v7, :cond_4

    .line 85
    iget-object v7, v0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    check-cast v7, Lcom/android/launcher3/widget/b;

    .line 86
    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v9

    invoke-virtual {v9, v7, v8, v13}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;ZZ)[I

    move-result-object v9

    int-to-float v10, v2

    const/high16 v11, 0x3fa00000    # 1.25f

    mul-float v10, v10, v11

    float-to-int v10, v10

    .line 88
    aget v9, v9, v13

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 90
    new-array v14, v8, [I

    .line 92
    iget-object v8, v0, Lcom/android/launcher3/widget/c;->WN:Landroid/widget/RemoteViews;

    if-eqz v8, :cond_0

    .line 93
    iget-object v8, v0, Lcom/android/launcher3/widget/c;->WN:Landroid/widget/RemoteViews;

    iget-object v10, v7, Lcom/android/launcher3/widget/b;->aoC:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    invoke-static {v5, v8, v10, v9, v14}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->a(Lcom/android/launcher3/BaseActivity;Landroid/widget/RemoteViews;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;I[I)Landroid/graphics/Bitmap;

    move-result-object v8

    goto :goto_0

    :cond_0
    move-object v8, v12

    :goto_0
    if-nez v8, :cond_1

    .line 97
    invoke-virtual {v6}, Lcom/android/launcher3/ad;->kz()Lcom/android/launcher3/bh;

    move-result-object v6

    iget-object v8, v7, Lcom/android/launcher3/widget/b;->aoC:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    const/4 v10, 0x0

    move-object v7, v5

    move-object v11, v14

    invoke-virtual/range {v6 .. v11}, Lcom/android/launcher3/bh;->a(Lcom/android/launcher3/BaseActivity;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;ILandroid/graphics/Bitmap;[I)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 101
    :cond_1
    aget v6, v14, v13

    if-ge v6, v2, :cond_3

    .line 103
    aget v6, v14, v13

    sub-int v6, v2, v6

    div-int/lit8 v6, v6, 0x2

    if-le v2, v3, :cond_2

    mul-int v6, v6, v3

    .line 105
    div-int/2addr v6, v2

    .line 108
    :cond_2
    iget v2, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v6

    iput v2, v1, Landroid/graphics/Rect;->left:I

    .line 109
    iget v2, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v6

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 111
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 112
    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v3

    new-instance v6, Lcom/android/launcher3/widget/d;

    iget-object v7, v0, Lcom/android/launcher3/widget/c;->mView:Landroid/view/View;

    invoke-direct {v6, v5, v7}, Lcom/android/launcher3/widget/d;-><init>(Lcom/android/launcher3/Launcher;Landroid/view/View;)V

    invoke-virtual {v3, v6}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    move/from16 v21, v2

    move-object v14, v8

    move-object/from16 v19, v12

    move-object/from16 v20, v19

    goto/16 :goto_1

    .line 117
    :cond_4
    iget-object v2, v0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    check-cast v2, Lcom/android/launcher3/widget/a;

    .line 118
    iget-object v2, v2, Lcom/android/launcher3/widget/a;->afh:Lcom/android/launcher3/compat/q;

    invoke-virtual {v6}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/compat/q;->c(Lcom/android/launcher3/t;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 119
    invoke-static {v2, v5, v13}, Lcom/android/launcher3/graphics/LauncherIcons;->createScaledBitmapWithoutShadow(Landroid/graphics/drawable/Drawable;Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 120
    iget-object v3, v0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    iget-object v6, v0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    iput v8, v6, Lcom/android/launcher3/av;->spanY:I

    iput v8, v3, Lcom/android/launcher3/av;->spanX:I

    .line 121
    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v3

    iget v3, v3, Lcom/android/launcher3/k;->vy:I

    int-to-float v3, v3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v3, v6

    .line 123
    new-instance v12, Landroid/graphics/Point;

    iget v6, v0, Lcom/android/launcher3/widget/c;->previewPadding:I

    div-int/lit8 v6, v6, 0x2

    iget v7, v0, Lcom/android/launcher3/widget/c;->previewPadding:I

    div-int/lit8 v7, v7, 0x2

    invoke-direct {v12, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    .line 127
    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v6

    iget-object v7, v0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    invoke-virtual {v6, v7, v13, v8}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;ZZ)[I

    move-result-object v6

    .line 128
    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v7

    .line 129
    iget v9, v7, Lcom/android/launcher3/k;->vy:I

    .line 131
    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    sget v11, Lcom/android/launcher3/ba$g;->widget_preview_shortcut_padding:I

    .line 132
    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    .line 133
    iget v11, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v11, v10

    iput v11, v1, Landroid/graphics/Rect;->left:I

    .line 134
    iget v11, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v11, v10

    iput v11, v1, Landroid/graphics/Rect;->top:I

    .line 136
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    .line 137
    aget v11, v6, v13

    sub-int/2addr v11, v9

    div-int/lit8 v11, v11, 0x2

    iput v11, v10, Landroid/graphics/Rect;->left:I

    .line 138
    iget v11, v10, Landroid/graphics/Rect;->left:I

    add-int/2addr v11, v9

    iput v11, v10, Landroid/graphics/Rect;->right:I

    .line 139
    aget v6, v6, v8

    sub-int/2addr v6, v9

    iget v8, v7, Lcom/android/launcher3/k;->vz:I

    sub-int/2addr v6, v8

    iget v7, v7, Lcom/android/launcher3/k;->vA:I

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    iput v6, v10, Landroid/graphics/Rect;->top:I

    .line 140
    iget v6, v10, Landroid/graphics/Rect;->top:I

    add-int/2addr v6, v9

    iput v6, v10, Landroid/graphics/Rect;->bottom:I

    move-object v14, v2

    move/from16 v21, v3

    move-object/from16 v20, v10

    move-object/from16 v19, v12

    .line 145
    :goto_1
    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/graphics/DragPreviewProvider;)V

    .line 147
    iget v2, v4, Landroid/graphics/Point;->x:I

    iget v3, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v3

    .line 148
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v21

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v3, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    float-to-int v3, v3

    add-int v15, v2, v3

    .line 149
    iget v2, v4, Landroid/graphics/Point;->y:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v1

    .line 150
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v21

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v1, v3

    div-float/2addr v1, v6

    float-to-int v1, v1

    add-int v16, v2, v1

    .line 152
    iput-object v14, v0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    .line 154
    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v13

    iget-object v1, v0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    move-object/from16 v17, p5

    move-object/from16 v18, v1

    move-object/from16 v22, p6

    invoke-virtual/range {v13 .. v22}, Lcom/android/launcher3/dragndrop/b;->a(Landroid/graphics/Bitmap;IILcom/android/launcher3/l;Lcom/android/launcher3/aa;Landroid/graphics/Point;Landroid/graphics/Rect;FLcom/android/launcher3/dragndrop/d;)Lcom/android/launcher3/dragndrop/DragView;

    return-void
.end method

.method public createDragOutline(Landroid/graphics/Canvas;)Landroid/graphics/Bitmap;
    .locals 10

    .line 161
    iget-object v0, p0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    instance-of v0, v0, Lcom/android/launcher3/widget/a;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 162
    iget-object v0, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 163
    iget-object v4, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 164
    iget v5, p0, Lcom/android/launcher3/widget/c;->blurSizeOutline:I

    add-int/2addr v0, v5

    iget v5, p0, Lcom/android/launcher3/widget/c;->blurSizeOutline:I

    add-int/2addr v4, v5

    sget-object v5, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 166
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 168
    iget-object v4, p0, Lcom/android/launcher3/widget/c;->mView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v4

    .line 169
    invoke-virtual {v4}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v4

    iget v4, v4, Lcom/android/launcher3/k;->vy:I

    .line 171
    new-instance v5, Landroid/graphics/Rect;

    iget-object v6, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iget-object v7, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-direct {v5, v3, v3, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 172
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6, v3, v3, v4, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 173
    iget v3, p0, Lcom/android/launcher3/widget/c;->blurSizeOutline:I

    div-int/2addr v3, v2

    iget v4, p0, Lcom/android/launcher3/widget/c;->blurSizeOutline:I

    div-int/2addr v4, v2

    invoke-virtual {v6, v3, v4}, Landroid/graphics/Rect;->offset(II)V

    .line 174
    iget-object v3, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {p1, v3, v5, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 176
    iget-object v2, p0, Lcom/android/launcher3/widget/c;->mView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->getInstance(Landroid/content/Context;)Lcom/android/launcher3/graphics/HolographicOutlineHelper;

    move-result-object v2

    .line 177
    invoke-virtual {v2, v0, p1}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->applyExpensiveOutlineWithBlur(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;)V

    .line 179
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-object v0

    .line 183
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/widget/c;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    .line 184
    iget-object v4, p0, Lcom/android/launcher3/widget/c;->aoG:Lcom/android/launcher3/av;

    invoke-virtual {v0, v4, v3, v3}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/aa;ZZ)[I

    move-result-object v0

    .line 186
    aget v4, v0, v3

    const/4 v5, 0x1

    .line 187
    aget v0, v0, v5

    .line 188
    sget-object v5, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v0, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 189
    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 191
    new-instance v6, Landroid/graphics/Rect;

    iget-object v7, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    iget-object v8, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-direct {v6, v3, v3, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 192
    iget v7, p0, Lcom/android/launcher3/widget/c;->blurSizeOutline:I

    sub-int v7, v4, v7

    int-to-float v7, v7

    iget-object v8, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    iget v8, p0, Lcom/android/launcher3/widget/c;->blurSizeOutline:I

    sub-int v8, v0, v8

    int-to-float v8, v8

    iget-object v9, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    .line 193
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v8, v9

    .line 192
    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 194
    iget-object v8, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v7

    float-to-int v8, v8

    .line 195
    iget-object v9, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float v7, v7, v9

    float-to-int v7, v7

    .line 196
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9, v3, v3, v8, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    sub-int/2addr v4, v8

    .line 199
    div-int/2addr v4, v2

    sub-int/2addr v0, v7

    div-int/2addr v0, v2

    invoke-virtual {v9, v4, v0}, Landroid/graphics/Rect;->offset(II)V

    .line 201
    iget-object v0, p0, Lcom/android/launcher3/widget/c;->aoH:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v6, v9, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 202
    iget-object v0, p0, Lcom/android/launcher3/widget/c;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->getInstance(Landroid/content/Context;)Lcom/android/launcher3/graphics/HolographicOutlineHelper;

    move-result-object v0

    .line 203
    invoke-virtual {v0, v5, p1}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->applyExpensiveOutlineWithBlur(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;)V

    .line 204
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-object v5
.end method

.method public setPreview(Landroid/widget/RemoteViews;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/android/launcher3/widget/c;->WN:Landroid/widget/RemoteViews;

    return-void
.end method
