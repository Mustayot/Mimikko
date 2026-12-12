.class public Lcom/android/launcher3/folder/b;
.super Ljava/lang/Object;
.source "FolderAnimationManager.java"


# static fields
.field private static final Zo:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private YA:Lcom/android/launcher3/folder/FolderPagedView;

.field private Yz:Lcom/android/launcher3/folder/FolderIcon;

.field private Zf:Landroid/graphics/drawable/GradientDrawable;

.field private Zg:I

.field private Zh:Lcom/android/launcher3/folder/f;

.field private final Zi:Z

.field private final Zj:I

.field private Zk:Landroid/animation/TimeInterpolator;

.field private Zl:Landroid/animation/TimeInterpolator;

.field private Zm:Landroid/animation/TimeInterpolator;

.field private final Zn:Lcom/android/launcher3/folder/g;

.field private mContext:Landroid/content/Context;

.field private final mDuration:I

.field private pD:Lcom/android/launcher3/Launcher;

.field private wQ:Lcom/android/launcher3/folder/Folder;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 80
    new-instance v0, Lcom/android/launcher3/folder/b$1;

    const-class v1, Ljava/lang/Float;

    const-string v2, "scale"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/folder/b$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/folder/b;->Zo:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/folder/Folder;Z)V
    .locals 2

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Lcom/android/launcher3/folder/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Lcom/android/launcher3/folder/g;-><init>(FFFF)V

    iput-object v0, p0, Lcom/android/launcher3/folder/b;->Zn:Lcom/android/launcher3/folder/g;

    .line 95
    iput-object p1, p0, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    .line 96
    iget-object v0, p1, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    iput-object v0, p0, Lcom/android/launcher3/folder/b;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    .line 97
    iget-object v0, p0, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    iput-object v0, p0, Lcom/android/launcher3/folder/b;->Zf:Landroid/graphics/drawable/GradientDrawable;

    .line 98
    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$f;->folder_background_color:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/folder/b;->Zg:I

    .line 100
    iget-object v0, p1, Lcom/android/launcher3/folder/Folder;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    iput-object v0, p0, Lcom/android/launcher3/folder/b;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    .line 101
    iget-object v0, p0, Lcom/android/launcher3/folder/b;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v0, v0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    iput-object v0, p0, Lcom/android/launcher3/folder/b;->Zh:Lcom/android/launcher3/folder/f;

    .line 103
    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/folder/b;->mContext:Landroid/content/Context;

    .line 104
    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    iput-object p1, p0, Lcom/android/launcher3/folder/b;->pD:Lcom/android/launcher3/Launcher;

    .line 106
    iput-boolean p2, p0, Lcom/android/launcher3/folder/b;->Zi:Z

    .line 108
    iget-object p1, p0, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    iget p1, p1, Lcom/android/launcher3/folder/Folder;->Yw:I

    iput p1, p0, Lcom/android/launcher3/folder/b;->mDuration:I

    .line 109
    iget-object p1, p0, Lcom/android/launcher3/folder/b;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$k;->config_folderDelay:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/folder/b;->Zj:I

    .line 120
    invoke-static {}, Lcom/android/launcher3/compat/p;->oR()Landroid/view/animation/Interpolator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/folder/b;->Zk:Landroid/animation/TimeInterpolator;

    .line 122
    invoke-static {}, Lcom/android/launcher3/compat/p;->oS()Landroid/view/animation/Interpolator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/folder/b;->Zl:Landroid/animation/TimeInterpolator;

    .line 124
    invoke-static {}, Lcom/android/launcher3/compat/p;->oT()Landroid/view/animation/Interpolator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/folder/b;->Zm:Landroid/animation/TimeInterpolator;

    return-void
.end method

.method private a(Landroid/graphics/drawable/GradientDrawable;Ljava/lang/String;II)Landroid/animation/Animator;
    .locals 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 394
    iget-boolean v0, p0, Lcom/android/launcher3/folder/b;->Zi:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    new-array v0, v3, [I

    aput p3, v0, v2

    aput p4, v0, v1

    .line 395
    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofArgb(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-array v0, v3, [I

    aput p4, v0, v2

    aput p3, v0, v1

    .line 396
    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofArgb(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;
    .locals 4

    .line 387
    iget-boolean v0, p0, Lcom/android/launcher3/folder/b;->Zi:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    new-array v0, v3, [F

    aput p3, v0, v2

    aput p4, v0, v1

    .line 388
    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-array v0, v3, [F

    aput p4, v0, v2

    aput p3, v0, v1

    .line 389
    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/folder/b;)Lcom/android/launcher3/folder/Folder;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    return-object p0
.end method

.method private a(Landroid/animation/AnimatorSet;FII)V
    .locals 20

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 268
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderIcon;->getLayoutRule()Lcom/android/launcher3/folder/FolderIcon$a;

    move-result-object v9

    .line 269
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object v0, v0, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentPage()I

    move-result v0

    const/4 v1, 0x0

    const/4 v10, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 270
    iget-object v2, v6, Lcom/android/launcher3/folder/b;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    .line 271
    invoke-virtual {v2}, Lcom/android/launcher3/folder/FolderIcon;->getPreviewItems()Ljava/util/List;

    move-result-object v2

    :goto_1
    move-object v11, v2

    goto :goto_2

    :cond_1
    iget-object v2, v6, Lcom/android/launcher3/folder/b;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v3, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object v3, v3, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    .line 272
    invoke-virtual {v3}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentPage()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/folder/FolderIcon;->bg(I)Ljava/util/List;

    move-result-object v2

    goto :goto_1

    .line 273
    :goto_2
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-eqz v0, :cond_2

    move v14, v12

    goto :goto_3

    :cond_2
    const/16 v14, 0x9

    .line 278
    :goto_3
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/folder/b;->qm()Landroid/animation/TimeInterpolator;

    move-result-object v15

    .line 280
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v5

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v12, :cond_7

    .line 282
    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/launcher3/BubbleTextView;

    .line 283
    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 286
    iput-boolean v10, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tU:Z

    .line 287
    invoke-virtual {v5, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setupLp(Landroid/view/View;)V

    .line 290
    invoke-interface {v9, v4, v14}, Lcom/android/launcher3/folder/FolderIcon$a;->J(II)F

    move-result v1

    .line 291
    invoke-interface {v9}, Lcom/android/launcher3/folder/FolderIcon$a;->pR()F

    move-result v3

    mul-float v3, v3, v1

    .line 292
    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v1}, Lcom/android/launcher3/BubbleTextView;->getIconSize()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v3, v1

    div-float v1, v3, p2

    .line 296
    iget-boolean v10, v6, Lcom/android/launcher3/folder/b;->Zi:Z

    if-eqz v10, :cond_3

    move v10, v1

    goto :goto_5

    :cond_3
    const/high16 v10, 0x3f800000    # 1.0f

    .line 297
    :goto_5
    invoke-virtual {v2, v10}, Lcom/android/launcher3/BubbleTextView;->setScaleX(F)V

    .line 298
    invoke-virtual {v2, v10}, Lcom/android/launcher3/BubbleTextView;->setScaleY(F)V

    .line 301
    iget-object v10, v6, Lcom/android/launcher3/folder/b;->Zn:Lcom/android/launcher3/folder/g;

    invoke-interface {v9, v4, v14, v10}, Lcom/android/launcher3/folder/FolderIcon$a;->a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;

    .line 304
    iget v10, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->getIconSize()I

    move-result v16

    sub-int v10, v10, v16

    int-to-float v10, v10

    mul-float v10, v10, v3

    float-to-int v3, v10

    div-int/lit8 v3, v3, 0x2

    .line 306
    iget-object v10, v6, Lcom/android/launcher3/folder/b;->Zn:Lcom/android/launcher3/folder/g;

    iget v10, v10, Lcom/android/launcher3/folder/g;->abl:F

    int-to-float v3, v3

    sub-float/2addr v10, v3

    move/from16 v3, p3

    int-to-float v13, v3

    add-float/2addr v10, v13

    div-float v10, v10, p2

    float-to-int v10, v10

    .line 308
    iget-object v13, v6, Lcom/android/launcher3/folder/b;->Zn:Lcom/android/launcher3/folder/g;

    iget v13, v13, Lcom/android/launcher3/folder/g;->abm:F

    move-object/from16 v17, v9

    move/from16 v9, p4

    int-to-float v3, v9

    add-float/2addr v13, v3

    div-float v13, v13, p2

    float-to-int v3, v13

    .line 310
    iget v13, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    sub-int/2addr v10, v13

    int-to-float v10, v10

    .line 311
    iget v0, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    sub-int/2addr v3, v0

    int-to-float v13, v3

    .line 313
    sget-object v0, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    const/4 v3, 0x0

    invoke-direct {v6, v2, v0, v10, v3}, Lcom/android/launcher3/folder/b;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v0

    .line 314
    invoke-virtual {v0, v15}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 315
    invoke-direct {v6, v7, v0}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    move/from16 v18, v4

    .line 317
    sget-object v4, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    invoke-direct {v6, v2, v4, v13, v3}, Lcom/android/launcher3/folder/b;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v3

    .line 318
    invoke-virtual {v3, v15}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 319
    invoke-direct {v6, v7, v3}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 321
    sget-object v4, Lcom/android/launcher3/folder/b;->Zo:Landroid/util/Property;

    move-object/from16 v19, v5

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v4, v1, v5}, Lcom/android/launcher3/folder/b;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v4

    .line 322
    invoke-virtual {v4, v15}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 323
    invoke-direct {v6, v7, v4}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 325
    iget-object v5, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v5}, Lcom/android/launcher3/folder/Folder;->getItemCount()I

    move-result v5

    const/16 v8, 0x9

    if-le v5, v8, :cond_6

    .line 328
    iget-boolean v5, v6, Lcom/android/launcher3/folder/b;->Zi:Z

    if-eqz v5, :cond_4

    iget v5, v6, Lcom/android/launcher3/folder/b;->Zj:I

    goto :goto_6

    :cond_4
    iget v5, v6, Lcom/android/launcher3/folder/b;->Zj:I

    mul-int/lit8 v5, v5, 0x2

    .line 329
    :goto_6
    iget-boolean v8, v6, Lcom/android/launcher3/folder/b;->Zi:Z

    if-eqz v8, :cond_5

    int-to-long v8, v5

    .line 330
    invoke-virtual {v0, v8, v9}, Landroid/animation/Animator;->setStartDelay(J)V

    .line 331
    invoke-virtual {v3, v8, v9}, Landroid/animation/Animator;->setStartDelay(J)V

    .line 332
    invoke-virtual {v4, v8, v9}, Landroid/animation/Animator;->setStartDelay(J)V

    .line 334
    :cond_5
    invoke-virtual {v0}, Landroid/animation/Animator;->getDuration()J

    move-result-wide v8

    int-to-long v5, v5

    sub-long/2addr v8, v5

    invoke-virtual {v0, v8, v9}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 335
    invoke-virtual {v3}, Landroid/animation/Animator;->getDuration()J

    move-result-wide v8

    sub-long/2addr v8, v5

    invoke-virtual {v3, v8, v9}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 336
    invoke-virtual {v4}, Landroid/animation/Animator;->getDuration()J

    move-result-wide v8

    sub-long/2addr v8, v5

    invoke-virtual {v4, v8, v9}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 339
    :cond_6
    new-instance v6, Lcom/android/launcher3/folder/b$4;

    move-object v0, v6

    move v5, v1

    move-object/from16 v1, p0

    move v3, v10

    move/from16 v8, v18

    move v4, v13

    move-object/from16 v9, v19

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/folder/b$4;-><init>(Lcom/android/launcher3/folder/b;Lcom/android/launcher3/BubbleTextView;FFF)V

    invoke-virtual {v7, v6}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    add-int/lit8 v4, v8, 0x1

    move-object v5, v9

    move-object/from16 v9, v17

    move-object/from16 v6, p0

    const/4 v10, 0x1

    goto/16 :goto_4

    :cond_7
    return-void
.end method

.method private a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V
    .locals 6

    .line 365
    invoke-virtual {p2}, Landroid/animation/Animator;->getStartDelay()J

    move-result-wide v3

    iget v5, p0, Lcom/android/launcher3/folder/b;->mDuration:I

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;JI)V

    return-void
.end method

.method private a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;JI)V
    .locals 0

    .line 369
    invoke-virtual {p2, p3, p4}, Landroid/animation/Animator;->setStartDelay(J)V

    int-to-long p3, p5

    .line 370
    invoke-virtual {p2, p3, p4}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 371
    invoke-virtual {p1, p2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/folder/b;)Z
    .locals 0

    .line 56
    iget-boolean p0, p0, Lcom/android/launcher3/folder/b;->Zi:Z

    return p0
.end method

.method private qm()Landroid/animation/TimeInterpolator;
    .locals 2

    .line 375
    iget-object v0, p0, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->getItemCount()I

    move-result v0

    const/16 v1, 0x9

    if-le v0, v1, :cond_1

    .line 379
    iget-boolean v0, p0, Lcom/android/launcher3/folder/b;->Zi:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/folder/b;->Zl:Landroid/animation/TimeInterpolator;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/b;->Zm:Landroid/animation/TimeInterpolator;

    :goto_0
    return-object v0

    .line 383
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/folder/b;->Zk:Landroid/animation/TimeInterpolator;

    return-object v0
.end method


# virtual methods
.method public ql()Landroid/animation/AnimatorSet;
    .locals 18

    move-object/from16 v6, p0

    .line 134
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    .line 135
    iget-object v1, v6, Lcom/android/launcher3/folder/b;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/FolderIcon;->getLayoutRule()Lcom/android/launcher3/folder/FolderIcon$a;

    move-result-object v1

    .line 136
    iget-object v2, v6, Lcom/android/launcher3/folder/b;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/FolderIcon;->getPreviewItems()Ljava/util/List;

    move-result-object v2

    .line 139
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 140
    iget-object v4, v6, Lcom/android/launcher3/folder/b;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v4}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v4

    iget-object v5, v6, Lcom/android/launcher3/folder/b;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    .line 141
    invoke-virtual {v4, v5, v3}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    move-result v7

    .line 142
    iget-object v4, v6, Lcom/android/launcher3/folder/b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v4}, Lcom/android/launcher3/folder/f;->qx()I

    move-result v8

    mul-int/lit8 v4, v8, 0x2

    int-to-float v4, v4

    mul-float v4, v4, v7

    .line 146
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    const/4 v9, 0x0

    invoke-interface {v1, v9, v5}, Lcom/android/launcher3/folder/FolderIcon$a;->J(II)F

    move-result v5

    .line 147
    invoke-interface {v1}, Lcom/android/launcher3/folder/FolderIcon$a;->pR()F

    move-result v1

    mul-float v1, v1, v5

    .line 148
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->getIconSize()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v1, v2

    mul-float v10, v2, v7

    .line 151
    iget-boolean v2, v6, Lcom/android/launcher3/folder/b;->Zi:Z

    if-eqz v2, :cond_0

    move v2, v10

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    .line 152
    :goto_0
    iget-object v11, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v11, v2}, Lcom/android/launcher3/folder/Folder;->setScaleX(F)V

    .line 153
    iget-object v11, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v11, v2}, Lcom/android/launcher3/folder/Folder;->setScaleY(F)V

    .line 154
    iget-object v2, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    const/4 v11, 0x0

    invoke-virtual {v2, v11}, Lcom/android/launcher3/folder/Folder;->setPivotX(F)V

    .line 155
    iget-object v2, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v2, v11}, Lcom/android/launcher3/folder/Folder;->setPivotY(F)V

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    float-to-int v1, v1

    .line 161
    iget-object v2, v6, Lcom/android/launcher3/folder/b;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v2}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 162
    iget v2, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    int-to-float v2, v2

    mul-float v2, v2, v10

    sub-float/2addr v2, v4

    int-to-float v1, v1

    sub-float/2addr v2, v1

    float-to-int v1, v2

    :cond_1
    move v12, v1

    .line 165
    iget-object v1, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/Folder;->getPaddingLeft()I

    move-result v1

    iget-object v2, v6, Lcom/android/launcher3/folder/b;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    mul-float v1, v1, v10

    float-to-int v1, v1

    .line 167
    iget-object v2, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/Folder;->getPaddingTop()I

    move-result v2

    iget-object v13, v6, Lcom/android/launcher3/folder/b;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v13}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingTop()I

    move-result v13

    add-int/2addr v2, v13

    int-to-float v2, v2

    mul-float v2, v2, v10

    float-to-int v2, v2

    .line 170
    iget v13, v3, Landroid/graphics/Rect;->left:I

    iget-object v14, v6, Lcom/android/launcher3/folder/b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v14}, Lcom/android/launcher3/folder/f;->qy()I

    move-result v14

    add-int/2addr v13, v14

    sub-int/2addr v13, v1

    sub-int/2addr v13, v12

    .line 172
    iget v3, v3, Landroid/graphics/Rect;->top:I

    iget-object v14, v6, Lcom/android/launcher3/folder/b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v14}, Lcom/android/launcher3/folder/f;->qz()I

    move-result v14

    add-int/2addr v3, v14

    sub-int/2addr v3, v2

    .line 173
    iget v14, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    sub-int/2addr v13, v14

    int-to-float v13, v13

    .line 174
    iget v14, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    sub-int/2addr v3, v14

    int-to-float v3, v3

    add-int/2addr v1, v12

    .line 180
    new-instance v14, Landroid/graphics/Rect;

    int-to-float v1, v1

    div-float v15, v1, v10

    .line 181
    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    int-to-float v2, v2

    div-float v16, v2, v10

    .line 182
    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-float/2addr v1, v4

    div-float/2addr v1, v10

    .line 183
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-float/2addr v2, v4

    div-float/2addr v2, v10

    .line 184
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-direct {v14, v15, v5, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 185
    new-instance v5, Landroid/graphics/Rect;

    iget v1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    iget v0, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    invoke-direct {v5, v9, v9, v1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 186
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qw()I

    move-result v0

    int-to-float v0, v0

    div-float v2, v0, v10

    const/high16 v0, 0x41500000    # 13.0f

    .line 187
    iget-object v1, v6, Lcom/android/launcher3/folder/b;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/launcher3/bf;->a(FLandroid/util/DisplayMetrics;)I

    move-result v0

    int-to-float v4, v0

    .line 190
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v15

    .line 193
    new-instance v0, Ldef/go;

    sget-object v1, Lcom/android/launcher3/BubbleTextView;->rM:Landroid/util/Property;

    const/16 v16, -0x1

    .line 195
    invoke-static/range {v16 .. v16}, Landroid/graphics/Color;->alpha(I)I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-direct {v0, v1, v11}, Ldef/go;-><init>(Landroid/util/Property;Ljava/lang/Object;)V

    .line 196
    iget-object v1, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object v11, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object v11, v11, Lcom/android/launcher3/folder/Folder;->YA:Lcom/android/launcher3/folder/FolderPagedView;

    invoke-virtual {v11}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentPage()I

    move-result v11

    invoke-virtual {v1, v11}, Lcom/android/launcher3/folder/Folder;->bf(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/launcher3/BubbleTextView;

    move-object/from16 v17, v1

    .line 197
    iget-boolean v1, v6, Lcom/android/launcher3/folder/b;->Zi:Z

    if-eqz v1, :cond_2

    .line 198
    invoke-virtual {v11, v9}, Lcom/android/launcher3/BubbleTextView;->setTextVisibility(Z)V

    .line 200
    :cond_2
    iget-boolean v1, v6, Lcom/android/launcher3/folder/b;->Zi:Z

    invoke-virtual {v11, v1}, Lcom/android/launcher3/BubbleTextView;->R(Z)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 201
    invoke-virtual {v1, v0}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 202
    invoke-direct {v6, v15, v1}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    move-object/from16 v1, v17

    goto :goto_1

    .line 205
    :cond_3
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    sget-object v1, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    const/4 v9, 0x0

    invoke-direct {v6, v0, v1, v13, v9}, Lcom/android/launcher3/folder/b;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 206
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    sget-object v1, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    invoke-direct {v6, v0, v1, v3, v9}, Lcom/android/launcher3/folder/b;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 207
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    sget-object v1, Lcom/android/launcher3/folder/b;->Zo:Landroid/util/Property;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v6, v0, v1, v10, v3}, Lcom/android/launcher3/folder/b;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 208
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->Yz:Lcom/android/launcher3/folder/FolderIcon;

    iget-object v0, v0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    iget-boolean v1, v6, Lcom/android/launcher3/folder/b;->Zi:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->R(Z)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 210
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_5

    .line 213
    iget v0, v6, Lcom/android/launcher3/folder/b;->Zg:I

    .line 214
    iget-object v1, v6, Lcom/android/launcher3/folder/b;->Zh:Lcom/android/launcher3/folder/f;

    .line 215
    invoke-virtual {v1}, Lcom/android/launcher3/folder/f;->qM()I

    move-result v1

    invoke-static {v0, v1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v1

    .line 216
    iget-object v3, v6, Lcom/android/launcher3/folder/b;->Zf:Landroid/graphics/drawable/GradientDrawable;

    iget-boolean v9, v6, Lcom/android/launcher3/folder/b;->Zi:Z

    if-eqz v9, :cond_4

    move v0, v1

    :cond_4
    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 220
    new-instance v9, Lcom/android/launcher3/folder/b$2;

    move-object v0, v9

    move-object/from16 v1, p0

    move v3, v4

    move-object v4, v14

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/folder/b$2;-><init>(Lcom/android/launcher3/folder/b;FFLandroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 227
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-boolean v1, v6, Lcom/android/launcher3/folder/b;->Zi:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v9, v0, v1}, Ldef/gq;->b(Landroid/view/View;Z)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-direct {v6, v15, v0}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 235
    :cond_5
    new-instance v0, Lcom/android/launcher3/folder/b$3;

    invoke-direct {v0, v6}, Lcom/android/launcher3/folder/b$3;-><init>(Lcom/android/launcher3/folder/b;)V

    invoke-virtual {v15, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 251
    invoke-virtual {v15}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/animation/Animator;

    .line 252
    iget-object v2, v6, Lcom/android/launcher3/folder/b;->Zk:Landroid/animation/TimeInterpolator;

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_2

    .line 255
    :cond_6
    iget-object v0, v6, Lcom/android/launcher3/folder/b;->Zh:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->getRadius()I

    move-result v0

    sub-int/2addr v8, v0

    div-float/2addr v10, v7

    add-int/2addr v12, v8

    .line 256
    invoke-direct {v6, v15, v10, v12, v8}, Lcom/android/launcher3/folder/b;->a(Landroid/animation/AnimatorSet;FII)V

    return-object v15
.end method
