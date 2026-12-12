.class public Lcom/android/launcher3/accessibility/h;
.super Lcom/android/launcher3/accessibility/b;
.source "WorkspaceAccessibilityHelper.java"


# instance fields
.field private final NG:[I

.field private final mTempRect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/CellLayout;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/android/launcher3/accessibility/b;-><init>(Lcom/android/launcher3/CellLayout;)V

    .line 40
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    const/4 p1, 0x2

    .line 41
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/launcher3/accessibility/h;->NG:[I

    return-void
.end method

.method public static a(Landroid/view/View;Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 171
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/aa;

    .line 172
    instance-of v0, p0, Lcom/android/launcher3/bb;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 173
    sget v0, Lcom/android/launcher3/ba$q;->create_folder_with:I

    new-array v2, v2, [Ljava/lang/Object;

    iget-object p0, p0, Lcom/android/launcher3/aa;->title:Ljava/lang/CharSequence;

    aput-object p0, v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 174
    :cond_0
    instance-of v0, p0, Lcom/android/launcher3/q;

    if-eqz v0, :cond_5

    .line 175
    iget-object v0, p0, Lcom/android/launcher3/aa;->title:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 177
    move-object v0, p0

    check-cast v0, Lcom/android/launcher3/q;

    const/4 v3, 0x0

    .line 179
    iget-object v0, v0, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/bb;

    if-eqz v3, :cond_2

    .line 180
    iget v5, v3, Lcom/android/launcher3/bb;->zh:I

    iget v6, v4, Lcom/android/launcher3/bb;->zh:I

    if-le v5, v6, :cond_1

    :cond_2
    move-object v3, v4

    goto :goto_0

    :cond_3
    if-eqz v3, :cond_4

    .line 186
    sget p0, Lcom/android/launcher3/ba$q;->add_to_folder_with_app:I

    new-array v0, v2, [Ljava/lang/Object;

    iget-object v2, v3, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    aput-object v2, v0, v1

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 189
    :cond_4
    sget v0, Lcom/android/launcher3/ba$q;->add_to_folder:I

    new-array v2, v2, [Ljava/lang/Object;

    iget-object p0, p0, Lcom/android/launcher3/aa;->title:Ljava/lang/CharSequence;

    aput-object p0, v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method protected aC(I)I
    .locals 16

    move-object/from16 v0, p0

    .line 53
    iget-object v2, v0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v2

    .line 54
    iget-object v3, v0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v3}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v3

    .line 56
    rem-int v4, p1, v2

    .line 57
    div-int v5, p1, v2

    .line 58
    iget-object v6, v0, Lcom/android/launcher3/accessibility/h;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    invoke-virtual {v6}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->nL()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    move-result-object v6

    .line 60
    iget-object v7, v6, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nt:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    sget-object v8, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;->WIDGET:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    const/4 v9, -0x1

    if-ne v7, v8, :cond_0

    iget-object v7, v0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v7}, Lcom/android/launcher3/CellLayout;->hv()Z

    move-result v7

    if-nez v7, :cond_0

    return v9

    .line 64
    :cond_0
    iget-object v7, v6, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nt:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    sget-object v8, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;->WIDGET:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    if-ne v7, v8, :cond_a

    .line 71
    iget-object v1, v6, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nu:Lcom/android/launcher3/aa;

    iget v1, v1, Lcom/android/launcher3/aa;->spanX:I

    .line 72
    iget-object v6, v6, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nu:Lcom/android/launcher3/aa;

    iget v6, v6, Lcom/android/launcher3/aa;->spanY:I

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v1, :cond_9

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v6, :cond_8

    sub-int v11, v4, v8

    sub-int v12, v5, v10

    if-ltz v11, :cond_7

    if-gez v12, :cond_1

    goto :goto_6

    :cond_1
    const/4 v13, 0x1

    move v13, v11

    const/4 v14, 0x1

    :goto_2
    add-int v15, v11, v1

    if-ge v13, v15, :cond_6

    if-nez v14, :cond_2

    goto :goto_5

    :cond_2
    move v15, v12

    :goto_3
    add-int v7, v12, v6

    if-ge v15, v7, :cond_5

    if-ge v13, v2, :cond_4

    if-ge v15, v3, :cond_4

    .line 86
    iget-object v7, v0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v7, v13, v15}, Lcom/android/launcher3/CellLayout;->l(II)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_4

    :cond_3
    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    :cond_4
    :goto_4
    const/4 v14, 0x0

    :cond_5
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_6
    :goto_5
    if-eqz v14, :cond_7

    mul-int v2, v2, v12

    add-int/2addr v11, v2

    return v11

    :cond_7
    :goto_6
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_9
    return v9

    .line 100
    :cond_a
    iget-object v2, v0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v2, v4, v5}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_e

    .line 101
    iget-object v3, v6, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nv:Landroid/view/View;

    if-ne v2, v3, :cond_b

    goto :goto_7

    .line 104
    :cond_b
    iget-object v3, v6, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nt:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    sget-object v4, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;->FOLDER:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$DragType;

    if-eq v3, v4, :cond_d

    .line 106
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/aa;

    .line 107
    instance-of v3, v2, Lcom/android/launcher3/e;

    if-nez v3, :cond_c

    instance-of v3, v2, Lcom/android/launcher3/q;

    if-nez v3, :cond_c

    instance-of v2, v2, Lcom/android/launcher3/bb;

    if-eqz v2, :cond_d

    :cond_c
    return p1

    :cond_d
    return v9

    :cond_e
    :goto_7
    return p1
.end method

.method protected aD(I)Ljava/lang/String;
    .locals 3

    .line 158
    iget-object v0, p0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    rem-int v0, p1, v0

    .line 159
    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v1

    div-int/2addr p1, v1

    .line 160
    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    invoke-virtual {v1}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->nL()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    move-result-object v1

    .line 162
    iget-object v2, p0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v2, v0, p1}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 163
    iget-object v1, v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nv:Landroid/view/View;

    if-ne v2, v1, :cond_0

    goto :goto_0

    .line 166
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/accessibility/h;->mContext:Landroid/content/Context;

    invoke-static {v2, p1}, Lcom/android/launcher3/accessibility/h;->a(Landroid/view/View;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 164
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v1, v0, p1}, Lcom/android/launcher3/CellLayout;->j(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected aE(I)Ljava/lang/String;
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    rem-int v0, p1, v0

    .line 119
    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v1

    div-int/2addr p1, v1

    .line 120
    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->Ne:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    invoke-virtual {v1}, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;->nL()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;

    move-result-object v1

    .line 122
    iget-object v2, p0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v2, v0, p1}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 123
    iget-object v0, v1, Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate$a;->Nv:Landroid/view/View;

    if-ne p1, v0, :cond_0

    goto :goto_1

    .line 126
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/aa;

    .line 127
    instance-of v0, p1, Lcom/android/launcher3/e;

    if-nez v0, :cond_3

    instance-of v0, p1, Lcom/android/launcher3/bb;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 130
    :cond_1
    instance-of p1, p1, Lcom/android/launcher3/q;

    if-eqz p1, :cond_2

    .line 131
    iget-object p1, p0, Lcom/android/launcher3/accessibility/h;->mContext:Landroid/content/Context;

    sget v0, Lcom/android/launcher3/ba$q;->added_to_folder:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const-string p1, ""

    return-object p1

    .line 128
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/accessibility/h;->mContext:Landroid/content/Context;

    sget v0, Lcom/android/launcher3/ba$q;->folder_created:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 124
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/android/launcher3/accessibility/h;->mContext:Landroid/content/Context;

    sget v0, Lcom/android/launcher3/ba$q;->item_moved:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected onPopulateNodeForVirtualView(ILandroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;)V
    .locals 5

    .line 139
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/accessibility/b;->onPopulateNodeForVirtualView(ILandroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;)V

    .line 144
    iget-object p1, p0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    .line 145
    iget-object v0, p0, Lcom/android/launcher3/accessibility/h;->NG:[I

    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->NG:[I

    const/4 v2, 0x1

    const/4 v3, 0x0

    aput v3, v1, v2

    aput v3, v0, v3

    .line 146
    iget-object v0, p0, Lcom/android/launcher3/accessibility/h;->Nd:Lcom/android/launcher3/CellLayout;

    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->NG:[I

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;[I)F

    move-result p1

    .line 148
    iget-object v0, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p2, v0}, Landroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;->getBoundsInParent(Landroid/graphics/Rect;)V

    .line 149
    iget-object v0, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->NG:[I

    aget v1, v1, v3

    iget-object v4, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    mul-float v4, v4, p1

    float-to-int v4, v4

    add-int/2addr v1, v4

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 150
    iget-object v0, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->NG:[I

    aget v1, v1, v3

    iget-object v3, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    mul-float v3, v3, p1

    float-to-int v3, v3

    add-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 151
    iget-object v0, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->NG:[I

    aget v1, v1, v2

    iget-object v3, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    mul-float v3, v3, p1

    float-to-int v3, v3

    add-int/2addr v1, v3

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 152
    iget-object v0, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/android/launcher3/accessibility/h;->NG:[I

    aget v1, v1, v2

    iget-object v2, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    mul-float v2, v2, p1

    float-to-int p1, v2

    add-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 153
    iget-object p1, p0, Lcom/android/launcher3/accessibility/h;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p2, p1}, Landroid/support/v4/view/accessibility/AccessibilityNodeInfoCompat;->setBoundsInScreen(Landroid/graphics/Rect;)V

    return-void
.end method
