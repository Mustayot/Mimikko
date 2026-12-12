.class public Lcom/android/launcher3/p;
.super Ljava/lang/Object;
.source "FocusHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/p$a;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "FocusHelper"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;
    .locals 7

    .line 555
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 556
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v3

    if-ge v2, v3, :cond_4

    if-eqz p1, :cond_0

    const/4 v3, -0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x1

    :goto_1
    if-eqz p1, :cond_1

    add-int/lit8 v4, v0, -0x1

    goto :goto_2

    :cond_1
    const/4 v4, 0x0

    :goto_2
    if-ltz v4, :cond_3

    if-ge v4, v0, :cond_3

    .line 559
    invoke-virtual {p0, v4, v2}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->isFocusable()Z

    move-result v6

    if-eqz v6, :cond_2

    return-object v5

    :cond_2
    add-int/2addr v4, v3

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;IZ)Landroid/view/View;
    .locals 1

    add-int/lit8 p2, p2, -0x1

    if-gez p2, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 528
    :cond_0
    invoke-virtual {p0, p2}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 529
    invoke-static {v0, p3}, Lcom/android/launcher3/p;->b(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    .line 532
    invoke-static {p1, p3}, Lcom/android/launcher3/p;->b(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v0

    .line 533
    invoke-virtual {p0, p2}, Lcom/android/launcher3/Workspace;->ar(I)V

    :cond_1
    return-object v0
.end method

.method static a(Landroid/view/ViewGroup;I)Lcom/android/launcher3/ShortcutAndWidgetContainer;
    .locals 0

    .line 493
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/CellLayout;

    .line 494
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object p0

    return-object p0
.end method

.method static a(ILandroid/view/View;)V
    .locals 0

    sparse-switch p0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const/4 p0, 0x3

    .line 506
    invoke-virtual {p1, p0}, Landroid/view/View;->playSoundEffect(I)V

    goto :goto_0

    :sswitch_1
    const/4 p0, 0x1

    .line 503
    invoke-virtual {p1, p0}, Landroid/view/View;->playSoundEffect(I)V

    goto :goto_0

    :sswitch_2
    const/4 p0, 0x4

    .line 511
    invoke-virtual {p1, p0}, Landroid/view/View;->playSoundEffect(I)V

    goto :goto_0

    :sswitch_3
    const/4 p0, 0x2

    .line 516
    invoke-virtual {p1, p0}, Landroid/view/View;->playSoundEffect(I)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x13 -> :sswitch_3
        0x14 -> :sswitch_2
        0x15 -> :sswitch_1
        0x16 -> :sswitch_0
        0x5c -> :sswitch_3
        0x5d -> :sswitch_2
        0x7a -> :sswitch_3
        0x7b -> :sswitch_2
    .end sparse-switch
.end method

.method static a(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 202
    invoke-static/range {p1 .. p1}, Lcom/android/launcher3/util/g;->bE(I)Z

    move-result v2

    .line 203
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_a

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 207
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v3

    .line 208
    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v3

    .line 217
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v5

    sget v6, Lcom/android/launcher3/ba$j;->workspace:I

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/Workspace;

    .line 218
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/ShortcutAndWidgetContainer;

    .line 219
    invoke-virtual {v6}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/CellLayout;

    .line 221
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/launcher3/aa;

    .line 222
    invoke-virtual {v5}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v8

    .line 223
    invoke-virtual {v5}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v13

    .line 224
    invoke-virtual {v6, v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->indexOfChild(Landroid/view/View;)I

    move-result v9

    .line 225
    invoke-virtual {v7}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v10

    .line 226
    invoke-virtual {v10, v9}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    check-cast v10, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v10, v10, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 228
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Lcom/android/launcher3/CellLayout;

    if-nez v10, :cond_1

    return v2

    .line 235
    :cond_1
    invoke-virtual {v10}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v15

    const/16 v16, 0x0

    .line 238
    move-object/from16 v11, v16

    check-cast v11, [[I

    const/16 v12, 0x13

    if-ne v1, v12, :cond_2

    .line 241
    invoke-virtual {v3}, Lcom/android/launcher3/k;->ih()Z

    move-result v12

    if-nez v12, :cond_2

    .line 242
    invoke-static {v10, v7, v3}, Lcom/android/launcher3/util/g;->a(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/k;)[[I

    move-result-object v3

    .line 243
    invoke-virtual {v15}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    add-int/2addr v9, v6

    :goto_0
    move-object v10, v3

    move v11, v9

    move-object v6, v15

    goto :goto_2

    :cond_2
    const/16 v12, 0x15

    if-ne v1, v12, :cond_3

    .line 246
    invoke-virtual {v3}, Lcom/android/launcher3/k;->ih()Z

    move-result v12

    if-eqz v12, :cond_3

    .line 247
    invoke-static {v10, v7, v3}, Lcom/android/launcher3/util/g;->a(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/k;)[[I

    move-result-object v3

    .line 248
    invoke-virtual {v15}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    add-int/2addr v9, v6

    goto :goto_0

    :cond_3
    const/16 v10, 0x16

    if-ne v1, v10, :cond_4

    .line 251
    invoke-virtual {v3}, Lcom/android/launcher3/k;->ih()Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v1, 0x5d

    move-object v10, v11

    move-object/from16 v6, v16

    goto :goto_1

    .line 256
    :cond_4
    invoke-static {v7}, Lcom/android/launcher3/util/g;->g(Lcom/android/launcher3/CellLayout;)[[I

    move-result-object v3

    move-object v10, v3

    :goto_1
    move v11, v9

    .line 262
    :goto_2
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-static {v3}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v14

    move v9, v1

    move v12, v8

    .line 261
    invoke-static/range {v9 .. v14}, Lcom/android/launcher3/util/g;->a(I[[IIIIZ)I

    move-result v3

    const/4 v7, 0x0

    packed-switch v3, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_4

    :pswitch_1
    sub-int/2addr v8, v4

    .line 274
    invoke-static {v5, v8}, Lcom/android/launcher3/p;->a(Landroid/view/ViewGroup;I)Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v6

    .line 275
    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v16

    .line 278
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto/16 :goto_4

    :pswitch_2
    sub-int/2addr v8, v4

    .line 281
    invoke-static {v5, v8}, Lcom/android/launcher3/p;->a(Landroid/view/ViewGroup;I)Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v6

    .line 282
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    sub-int/2addr v7, v4

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v16

    .line 285
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto/16 :goto_4

    :pswitch_3
    sub-int/2addr v8, v4

    .line 290
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->ar(I)V

    .line 292
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/CellLayout;

    .line 293
    invoke-virtual {v4}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v9

    if-eqz v9, :cond_6

    invoke-virtual {v4}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v9

    invoke-virtual {v9, v7}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    if-eqz v9, :cond_6

    .line 295
    invoke-virtual {v4}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v4

    invoke-virtual {v4, v7}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget-boolean v4, v4, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    if-eqz v4, :cond_6

    .line 297
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->requestFocus()Z

    goto :goto_4

    :pswitch_4
    add-int/2addr v8, v4

    .line 267
    invoke-static {v5, v8}, Lcom/android/launcher3/p;->a(Landroid/view/ViewGroup;I)Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v6

    .line 268
    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v16

    .line 271
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto :goto_4

    :pswitch_5
    add-int/2addr v8, v4

    .line 304
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->ar(I)V

    .line 306
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/android/launcher3/CellLayout;

    if-eqz v9, :cond_5

    .line 307
    invoke-virtual {v9}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v10

    invoke-virtual {v10, v7}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_5

    invoke-virtual {v9}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v9

    .line 308
    invoke-virtual {v9, v7}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget-boolean v9, v9, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    if-eqz v9, :cond_5

    goto :goto_3

    :cond_5
    const/4 v4, 0x0

    :goto_3
    if-eqz v4, :cond_6

    .line 310
    invoke-virtual {v5, v8}, Lcom/android/launcher3/Workspace;->ah(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->requestFocus()Z

    :cond_6
    :goto_4
    if-ne v6, v15, :cond_7

    .line 316
    invoke-virtual {v15}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-lt v3, v4, :cond_7

    .line 317
    invoke-virtual {v15}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    sub-int/2addr v3, v4

    :cond_7
    if-eqz v6, :cond_9

    if-nez v16, :cond_8

    if-ltz v3, :cond_8

    .line 321
    invoke-virtual {v6, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v16

    :cond_8
    if-eqz v16, :cond_9

    .line 324
    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->requestFocus()Z

    .line 325
    invoke-static {v1, v0}, Lcom/android/launcher3/p;->a(ILandroid/view/View;)V

    :cond_9
    return v2

    :cond_a
    :goto_5
    return v2

    nop

    :pswitch_data_0
    .packed-switch -0xa
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method private static b(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;
    .locals 7

    .line 570
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v0

    .line 571
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-ltz v1, :cond_4

    if-eqz p1, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, -0x1

    :goto_1
    if-eqz p1, :cond_1

    const/4 v4, 0x0

    goto :goto_2

    :cond_1
    add-int/lit8 v4, v0, -0x1

    :goto_2
    if-ltz v4, :cond_3

    if-ge v4, v0, :cond_3

    .line 574
    invoke-virtual {p0, v4, v1}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->isFocusable()Z

    move-result v6

    if-eqz v6, :cond_2

    return-object v5

    :cond_2
    add-int/2addr v4, v3

    goto :goto_2

    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static b(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;IZ)Landroid/view/View;
    .locals 1

    add-int/lit8 p2, p2, 0x1

    .line 540
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace;->getPageCount()I

    move-result v0

    if-lt p2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 543
    :cond_0
    invoke-virtual {p0, p2}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 544
    invoke-static {v0, p3}, Lcom/android/launcher3/p;->a(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    .line 547
    invoke-static {p1, p3}, Lcom/android/launcher3/p;->a(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v0

    .line 548
    invoke-virtual {p0, p2}, Lcom/android/launcher3/Workspace;->ar(I)V

    :cond_1
    return-object v0
.end method

.method static b(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    move/from16 v7, p1

    .line 335
    invoke-static/range {p1 .. p1}, Lcom/android/launcher3/util/g;->bE(I)Z

    move-result v8

    .line 336
    invoke-virtual/range {p2 .. p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    const/4 v9, 0x1

    if-eq v1, v9, :cond_d

    if-nez v8, :cond_0

    goto/16 :goto_5

    .line 340
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v1

    .line 341
    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    .line 349
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/android/launcher3/ShortcutAndWidgetContainer;

    .line 350
    invoke-virtual {v10}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    .line 351
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/android/launcher3/Workspace;

    .line 352
    invoke-virtual {v11}, Lcom/android/launcher3/Workspace;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 353
    sget v4, Lcom/android/launcher3/ba$j;->drop_target_bar:I

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Landroid/view/ViewGroup;

    .line 354
    sget v4, Lcom/android/launcher3/ba$j;->hotseat:I

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/Hotseat;

    .line 356
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/aa;

    .line 357
    invoke-virtual {v10, v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 358
    invoke-virtual {v11, v2}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result v13

    .line 359
    invoke-virtual {v11}, Lcom/android/launcher3/Workspace;->getChildCount()I

    move-result v14

    const/4 v5, 0x0

    .line 361
    invoke-virtual {v3, v5}, Lcom/android/launcher3/Hotseat;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Lcom/android/launcher3/CellLayout;

    .line 362
    invoke-virtual {v15}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v6

    const/16 v3, 0x14

    if-ne v7, v3, :cond_1

    .line 368
    invoke-virtual {v1}, Lcom/android/launcher3/k;->ih()Z

    move-result v3

    if-nez v3, :cond_1

    .line 369
    invoke-static {v2, v15, v1}, Lcom/android/launcher3/util/g;->a(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/k;)[[I

    move-result-object v1

    :goto_0
    move-object v2, v1

    goto :goto_1

    :cond_1
    const/16 v3, 0x16

    if-ne v7, v3, :cond_2

    .line 371
    invoke-virtual {v1}, Lcom/android/launcher3/k;->ih()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 372
    invoke-static {v2, v15, v1}, Lcom/android/launcher3/util/g;->a(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/k;)[[I

    move-result-object v1

    goto :goto_0

    .line 374
    :cond_2
    invoke-static {v2}, Lcom/android/launcher3/util/g;->g(Lcom/android/launcher3/CellLayout;)[[I

    move-result-object v1

    goto :goto_0

    .line 379
    :goto_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v16

    move/from16 v1, p1

    move v3, v4

    move v4, v13

    move v5, v14

    move-object/from16 v17, v6

    move/from16 v6, v16

    .line 378
    invoke-static/range {v1 .. v6}, Lcom/android/launcher3/util/g;->a(I[[IIIIZ)I

    move-result v1

    .line 380
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v2}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v6

    const/4 v2, 0x0

    .line 382
    invoke-virtual {v11, v13}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    const/4 v5, -0x4

    const/4 v4, -0x8

    packed-switch v1, :pswitch_data_0

    if-ltz v1, :cond_9

    .line 469
    invoke-virtual {v10}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_9

    .line 470
    invoke-virtual {v10, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    goto/16 :goto_4

    :pswitch_0
    const/16 v1, 0x13

    if-ne v7, v1, :cond_a

    goto/16 :goto_4

    :pswitch_1
    sub-int/2addr v13, v9

    .line 415
    invoke-virtual {v11, v13}, Lcom/android/launcher3/Workspace;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    .line 416
    invoke-static {v1, v6}, Lcom/android/launcher3/p;->a(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v12

    if-nez v12, :cond_b

    .line 419
    invoke-static {v15, v6}, Lcom/android/launcher3/p;->a(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v12

    .line 420
    invoke-virtual {v11, v13}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto/16 :goto_4

    .line 424
    :pswitch_2
    invoke-static {v11, v15, v13, v6}, Lcom/android/launcher3/p;->a(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;IZ)Landroid/view/View;

    move-result-object v12

    goto/16 :goto_4

    .line 454
    :pswitch_3
    invoke-static {v3, v6}, Lcom/android/launcher3/p;->a(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v12

    if-nez v12, :cond_b

    .line 457
    invoke-static {v15, v6}, Lcom/android/launcher3/p;->a(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v12

    goto/16 :goto_4

    .line 461
    :pswitch_4
    invoke-static {v3, v6}, Lcom/android/launcher3/p;->b(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v12

    if-nez v12, :cond_b

    .line 464
    invoke-static {v15, v6}, Lcom/android/launcher3/p;->b(Lcom/android/launcher3/CellLayout;Z)Landroid/view/View;

    move-result-object v12

    goto/16 :goto_4

    .line 427
    :pswitch_5
    invoke-static {v11, v15, v13, v6}, Lcom/android/launcher3/p;->b(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;IZ)Landroid/view/View;

    move-result-object v12

    goto/16 :goto_4

    :pswitch_6
    add-int/lit8 v3, v13, 0x1

    const/4 v9, -0x5

    if-ne v1, v9, :cond_3

    add-int/lit8 v1, v13, -0x1

    move v9, v1

    goto :goto_2

    :cond_3
    move v9, v3

    .line 435
    :goto_2
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v1, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    .line 436
    invoke-static {v11, v9}, Lcom/android/launcher3/p;->a(Landroid/view/ViewGroup;I)Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v10

    if-eqz v10, :cond_a

    .line 438
    invoke-virtual {v10}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    const/4 v3, -0x1

    .line 439
    invoke-static {v2, v3, v1}, Lcom/android/launcher3/util/g;->c(Lcom/android/launcher3/CellLayout;II)[[I

    move-result-object v2

    const/16 v3, 0x64

    .line 441
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v12

    move/from16 v1, p1

    move v4, v9

    const/4 v9, -0x4

    move v5, v14

    move v14, v6

    move v6, v12

    .line 440
    invoke-static/range {v1 .. v6}, Lcom/android/launcher3/util/g;->a(I[[IIIIZ)I

    move-result v1

    const/4 v12, -0x8

    if-ne v1, v12, :cond_4

    .line 443
    invoke-static {v11, v15, v13, v14}, Lcom/android/launcher3/p;->b(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;IZ)Landroid/view/View;

    move-result-object v12

    goto/16 :goto_4

    :cond_4
    if-ne v1, v9, :cond_5

    .line 446
    invoke-static {v11, v15, v13, v14}, Lcom/android/launcher3/p;->a(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;IZ)Landroid/view/View;

    move-result-object v12

    goto/16 :goto_4

    .line 449
    :cond_5
    invoke-virtual {v10, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    goto/16 :goto_4

    :pswitch_7
    move v10, v6

    const/4 v9, -0x4

    const/4 v12, -0x8

    add-int/lit8 v3, v13, -0x1

    const/16 v4, -0xa

    if-ne v1, v4, :cond_6

    add-int/lit8 v1, v13, 0x1

    move v4, v1

    goto :goto_3

    :cond_6
    move v4, v3

    .line 395
    :goto_3
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v1, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    .line 396
    invoke-static {v11, v4}, Lcom/android/launcher3/p;->a(Landroid/view/ViewGroup;I)Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v6

    if-eqz v6, :cond_a

    .line 398
    invoke-virtual {v6}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/CellLayout;

    .line 400
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v3

    .line 399
    invoke-static {v2, v3, v1}, Lcom/android/launcher3/util/g;->c(Lcom/android/launcher3/CellLayout;II)[[I

    move-result-object v2

    const/16 v3, 0x64

    .line 402
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v16

    move/from16 v1, p1

    move v5, v14

    move-object v14, v6

    move/from16 v6, v16

    .line 401
    invoke-static/range {v1 .. v6}, Lcom/android/launcher3/util/g;->a(I[[IIIIZ)I

    move-result v1

    if-ne v1, v12, :cond_7

    .line 404
    invoke-static {v11, v15, v13, v10}, Lcom/android/launcher3/p;->b(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;IZ)Landroid/view/View;

    move-result-object v12

    goto :goto_4

    :cond_7
    if-ne v1, v9, :cond_8

    .line 407
    invoke-static {v11, v15, v13, v10}, Lcom/android/launcher3/p;->a(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;IZ)Landroid/view/View;

    move-result-object v12

    goto :goto_4

    .line 410
    :cond_8
    invoke-virtual {v14, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    goto :goto_4

    .line 471
    :cond_9
    invoke-virtual {v10}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v3

    if-gt v3, v1, :cond_a

    .line 472
    invoke-virtual {v10}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v3

    invoke-virtual/range {v17 .. v17}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v4

    add-int/2addr v3, v4

    if-ge v1, v3, :cond_a

    .line 473
    invoke-virtual {v10}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v2

    sub-int/2addr v1, v2

    move-object/from16 v2, v17

    invoke-virtual {v2, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    goto :goto_4

    :cond_a
    move-object v12, v2

    :cond_b
    :goto_4
    if-eqz v12, :cond_c

    .line 478
    invoke-virtual {v12}, Landroid/view/View;->requestFocus()Z

    .line 479
    invoke-static {v7, v0}, Lcom/android/launcher3/p;->a(ILandroid/view/View;)V

    :cond_c
    return v8

    :cond_d
    :goto_5
    return v8

    nop

    :pswitch_data_0
    .packed-switch -0xa
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_6
        :pswitch_2
        :pswitch_1
        :pswitch_7
        :pswitch_0
    .end packed-switch
.end method
