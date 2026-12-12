.class public Lcom/android/launcher3/popup/PopupContainerWithArrow;
.super Lcom/android/launcher3/AbstractFloatingView;
.source "PopupContainerWithArrow.java"

# interfaces
.implements Lcom/android/launcher3/dragndrop/b$a;
.implements Lcom/android/launcher3/l;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/popup/PopupContainerWithArrow$a;
    }
.end annotation


# static fields
.field public static final ahv:I = 0x1

.field public static final ahw:I = 0x2


# instance fields
.field private An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final Ro:Landroid/graphics/Rect;

.field private final Rp:Landroid/graphics/Rect;

.field protected ahA:Lcom/android/launcher3/BubbleTextView;

.field private ahB:Landroid/graphics/PointF;

.field private ahC:Z

.field protected ahD:Z

.field private ahE:Landroid/view/View;

.field protected ahF:Landroid/animation/Animator;

.field private ahG:Z

.field private ahH:Landroid/animation/AnimatorSet;

.field private ahI:Z

.field private final ahx:I

.field public ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

.field private ahz:Lcom/android/launcher3/notification/NotificationItemView;

.field private mGravity:I

.field private final mIsRtl:Z

.field private final mTempRect:Landroid/graphics/Rect;

.field protected final pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 151
    invoke-direct {p0, p1, v0, v1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 147
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 135
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/AbstractFloatingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 117
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mTempRect:Landroid/graphics/Rect;

    .line 118
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahB:Landroid/graphics/PointF;

    .line 127
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Ro:Landroid/graphics/Rect;

    .line 128
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Rp:Landroid/graphics/Rect;

    const/4 p2, 0x0

    .line 131
    iput-boolean p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahI:Z

    .line 136
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    .line 138
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->deep_shortcuts_start_drag_threshold:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahx:I

    .line 140
    sget-boolean p1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p1, :cond_0

    .line 141
    new-instance p1, Lcom/android/launcher3/accessibility/g;

    iget-object p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {p1, p2}, Lcom/android/launcher3/accessibility/g;-><init>(Lcom/android/launcher3/Launcher;)V

    iput-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    .line 143
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mIsRtl:Z

    return-void
.end method

.method private S(II)V
    .locals 2

    .line 434
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    .line 435
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getTranslationX()F

    move-result v1

    int-to-float p1, p1

    add-float/2addr v1, p1

    const/4 p1, 0x0

    cmpg-float p1, v1, p1

    if-ltz p1, :cond_0

    .line 436
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getTranslationX()F

    move-result p1

    int-to-float p2, p2

    add-float/2addr p1, p2

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getWidth()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    .line 438
    :cond_0
    iget p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mGravity:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mGravity:I

    .line 441
    :cond_1
    iget p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mGravity:I

    invoke-static {p1}, Landroid/view/Gravity;->isHorizontal(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 442
    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getMeasuredWidth()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setX(F)V

    .line 444
    :cond_2
    iget p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mGravity:I

    invoke-static {p1}, Landroid/view/Gravity;->isVertical(I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 445
    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/DragLayer;->getHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getMeasuredHeight()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setY(F)V

    :cond_3
    return-void
.end method

.method private V(F)Landroid/animation/ObjectAnimator;
    .locals 2

    .line 773
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahE:Landroid/view/View;

    new-instance v1, Ldef/gn;

    invoke-direct {v1}, Ldef/gn;-><init>()V

    .line 774
    invoke-virtual {v1, p1}, Ldef/gn;->P(F)Ldef/gn;

    move-result-object p1

    invoke-virtual {p1}, Ldef/gn;->oC()[Landroid/animation/PropertyValuesHolder;

    move-result-object p1

    .line 773
    invoke-static {v0, p1}, Lcom/android/launcher3/ac;->a(Landroid/view/View;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/popup/PopupContainerWithArrow;)I
    .locals 0

    .line 94
    iget p0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahx:I

    return p0
.end method

.method static synthetic a(Lcom/android/launcher3/popup/PopupContainerWithArrow;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahH:Landroid/animation/AnimatorSet;

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/popup/PopupContainerWithArrow;Lcom/android/launcher3/notification/NotificationItemView;)Lcom/android/launcher3/notification/NotificationItemView;
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    return-object p1
.end method

.method private a([Lcom/android/launcher3/popup/PopupPopulator$Item;I)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 268
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 269
    iget-object v4, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v4}, Lcom/android/launcher3/Launcher;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    .line 272
    array-length v5, v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x3

    :goto_0
    if-ge v8, v5, :cond_f

    .line 274
    aget-object v11, v1, v8

    const/4 v12, 0x0

    if-lez v8, :cond_0

    add-int/lit8 v13, v8, -0x1

    .line 275
    aget-object v13, v1, v13

    goto :goto_1

    :cond_0
    move-object v13, v12

    :goto_1
    add-int/lit8 v14, v5, -0x1

    if-ge v8, v14, :cond_1

    add-int/lit8 v12, v8, 0x1

    .line 277
    aget-object v12, v1, v12

    .line 279
    :cond_1
    iget v14, v11, Lcom/android/launcher3/popup/PopupPopulator$Item;->layoutId:I

    invoke-virtual {v4, v14, v0, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v14

    const/4 v15, 0x1

    if-eqz v13, :cond_2

    .line 281
    iget-boolean v6, v11, Lcom/android/launcher3/popup/PopupPopulator$Item;->isShortcut:Z

    iget-boolean v13, v13, Lcom/android/launcher3/popup/PopupPopulator$Item;->isShortcut:Z

    xor-int/2addr v6, v13

    if-eqz v6, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    if-eqz v12, :cond_3

    .line 283
    iget-boolean v13, v11, Lcom/android/launcher3/popup/PopupPopulator$Item;->isShortcut:Z

    iget-boolean v12, v12, Lcom/android/launcher3/popup/PopupPopulator$Item;->isShortcut:Z

    xor-int/2addr v12, v13

    if-eqz v12, :cond_3

    const/4 v12, 0x1

    goto :goto_3

    :cond_3
    const/4 v12, 0x0

    .line 286
    :goto_3
    sget-object v13, Lcom/android/launcher3/popup/PopupPopulator$Item;->NOTIFICATION:Lcom/android/launcher3/popup/PopupPopulator$Item;

    if-ne v11, v13, :cond_9

    .line 287
    move-object v13, v14

    check-cast v13, Lcom/android/launcher3/notification/NotificationItemView;

    iput-object v13, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    if-le v2, v15, :cond_4

    goto :goto_4

    :cond_4
    const/4 v15, 0x0

    :goto_4
    if-eqz v15, :cond_5

    .line 289
    sget v13, Lcom/android/launcher3/ba$g;->notification_footer_height:I

    goto :goto_5

    :cond_5
    sget v13, Lcom/android/launcher3/ba$g;->notification_empty_footer_height:I

    :goto_5
    invoke-virtual {v3, v13}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v13

    .line 292
    sget v10, Lcom/android/launcher3/ba$j;->footer:I

    invoke-virtual {v14, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    iput v13, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eqz v15, :cond_6

    .line 294
    iget-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    sget v13, Lcom/android/launcher3/ba$j;->divider:I

    invoke-virtual {v10, v13}, Lcom/android/launcher3/notification/NotificationItemView;->findViewById(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    if-eqz v6, :cond_7

    .line 300
    iget-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    sget v13, Lcom/android/launcher3/ba$j;->gutter_top:I

    invoke-virtual {v10, v13}, Lcom/android/launcher3/notification/NotificationItemView;->findViewById(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/view/View;->setVisibility(I)V

    const/16 v16, 0x2

    goto :goto_6

    :cond_7
    const/16 v16, 0x3

    :goto_6
    if-eqz v12, :cond_8

    and-int/lit8 v16, v16, -0x3

    .line 304
    iget-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    sget v13, Lcom/android/launcher3/ba$j;->gutter_bottom:I

    invoke-virtual {v10, v13}, Lcom/android/launcher3/notification/NotificationItemView;->findViewById(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_8
    move/from16 v10, v16

    .line 306
    iget-object v13, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    sget v15, Lcom/android/launcher3/ba$d;->popupColorTertiary:I

    invoke-static {v13, v15}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result v13

    .line 307
    iget-object v15, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-virtual {v15, v13, v10}, Lcom/android/launcher3/notification/NotificationItemView;->setBackgroundWithCorners(II)V

    .line 309
    iget-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    if-eqz v10, :cond_a

    .line 310
    iget-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-virtual {v10}, Lcom/android/launcher3/notification/NotificationItemView;->getMainView()Lcom/android/launcher3/notification/NotificationMainView;

    move-result-object v10

    iget-object v13, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    invoke-virtual {v10, v13}, Lcom/android/launcher3/notification/NotificationMainView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    goto :goto_7

    .line 312
    :cond_9
    sget-object v10, Lcom/android/launcher3/popup/PopupPopulator$Item;->SHORTCUT:Lcom/android/launcher3/popup/PopupPopulator$Item;

    if-ne v11, v10, :cond_a

    .line 313
    iget-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    if-eqz v10, :cond_a

    .line 314
    iget-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    invoke-virtual {v14, v10}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 318
    :cond_a
    :goto_7
    iget-boolean v10, v11, Lcom/android/launcher3/popup/PopupPopulator$Item;->isShortcut:Z

    if-eqz v10, :cond_d

    .line 319
    iget-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    if-nez v10, :cond_b

    .line 320
    sget v10, Lcom/android/launcher3/ba$m;->shortcuts_item:I

    invoke-virtual {v4, v10, v0, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v10

    check-cast v10, Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    iput-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    .line 322
    iget-object v10, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    invoke-virtual {v0, v10}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->addView(Landroid/view/View;)V

    if-eqz v6, :cond_b

    and-int/lit8 v9, v9, -0x2

    .line 327
    :cond_b
    sget-object v6, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT_ICON:Lcom/android/launcher3/popup/PopupPopulator$Item;

    if-eq v11, v6, :cond_c

    if-lez v2, :cond_c

    .line 329
    invoke-virtual {v14}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iget v6, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 331
    invoke-virtual {v14}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    sget v13, Lcom/android/launcher3/ba$g;->bg_popup_item_condensed_height:I

    invoke-virtual {v3, v13}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v13

    iput v13, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 333
    instance-of v10, v14, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    if-eqz v10, :cond_c

    .line 334
    invoke-virtual {v14}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    iget v10, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v10, v10

    int-to-float v6, v6

    div-float/2addr v10, v6

    .line 335
    move-object v6, v14

    check-cast v6, Lcom/android/launcher3/shortcuts/DeepShortcutView;

    invoke-virtual {v6}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getIconView()Landroid/view/View;

    move-result-object v13

    invoke-virtual {v13, v10}, Landroid/view/View;->setScaleX(F)V

    .line 336
    invoke-virtual {v6}, Lcom/android/launcher3/shortcuts/DeepShortcutView;->getIconView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v10}, Landroid/view/View;->setScaleY(F)V

    .line 339
    :cond_c
    iget-object v6, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    invoke-virtual {v6, v14, v11}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->a(Landroid/view/View;Lcom/android/launcher3/popup/PopupPopulator$Item;)V

    if-eqz v12, :cond_e

    and-int/lit8 v6, v9, -0x3

    move v9, v6

    goto :goto_8

    .line 344
    :cond_d
    invoke-virtual {v0, v14}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->addView(Landroid/view/View;)V

    :cond_e
    :goto_8
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 347
    :cond_f
    iget-object v1, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    sget v3, Lcom/android/launcher3/ba$d;->popupColorPrimary:I

    invoke-static {v1, v3}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result v1

    .line 348
    iget-object v3, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    invoke-virtual {v3, v1, v9}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->setBackgroundWithCorners(II)V

    if-lez v2, :cond_10

    .line 350
    iget-object v1, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    iget-boolean v2, v0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->e(ZI)V

    :cond_10
    return-void
.end method

.method private animateOpen()V
    .locals 15

    const/4 v0, 0x0

    .line 368
    invoke-virtual {p0, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setVisibility(I)V

    const/4 v1, 0x1

    .line 369
    iput-boolean v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pa:Z

    .line 371
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v2

    .line 372
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 373
    sget v4, Lcom/android/launcher3/ba$k;->config_popupOpenCloseDuration:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    int-to-long v4, v4

    .line 374
    new-instance v6, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v6}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 378
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getItemCount()I

    move-result v9

    if-ge v7, v9, :cond_0

    .line 379
    invoke-virtual {p0, v7}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->bw(I)Lcom/android/launcher3/popup/PopupItemView;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/launcher3/popup/PopupItemView;->getMeasuredHeight()I

    move-result v9

    add-int/2addr v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 381
    :cond_0
    invoke-direct {p0, v8}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->bx(I)Landroid/graphics/Point;

    move-result-object v7

    .line 382
    iget-boolean v9, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz v9, :cond_1

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getPaddingTop()I

    move-result v9

    goto :goto_1

    :cond_1
    iget v9, v7, Landroid/graphics/Point;->y:I

    .line 383
    :goto_1
    invoke-virtual {p0, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->bw(I)Lcom/android/launcher3/popup/PopupItemView;

    move-result-object v10

    invoke-virtual {v10}, Lcom/android/launcher3/popup/PopupItemView;->getBackgroundRadius()F

    move-result v10

    .line 384
    iget-object v11, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Ro:Landroid/graphics/Rect;

    iget v12, v7, Landroid/graphics/Point;->x:I

    iget v13, v7, Landroid/graphics/Point;->y:I

    iget v14, v7, Landroid/graphics/Point;->x:I

    iget v7, v7, Landroid/graphics/Point;->y:I

    invoke-virtual {v11, v12, v13, v14, v7}, Landroid/graphics/Rect;->set(IIII)V

    .line 385
    iget-object v7, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Rp:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getMeasuredWidth()I

    move-result v11

    add-int/2addr v8, v9

    invoke-virtual {v7, v0, v9, v11, v8}, Landroid/graphics/Rect;->set(IIII)V

    .line 386
    sget-boolean v7, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v7, :cond_2

    new-instance v7, Ldef/gq;

    iget-object v8, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Ro:Landroid/graphics/Rect;

    iget-object v9, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Rp:Landroid/graphics/Rect;

    invoke-direct {v7, v10, v10, v8, v9}, Ldef/gq;-><init>(FFLandroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 387
    invoke-virtual {v7, p0, v0}, Ldef/gq;->b(Landroid/view/View;Z)Landroid/animation/ValueAnimator;

    move-result-object v7

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_2
    if-eqz v7, :cond_3

    .line 389
    invoke-virtual {v7, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 390
    invoke-virtual {v7, v6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 393
    :cond_3
    sget-object v8, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ALPHA:Landroid/util/Property;

    const/4 v9, 0x2

    new-array v10, v9, [F

    fill-array-data v10, :array_0

    invoke-static {p0, v8, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v8

    .line 394
    invoke-virtual {v8, v4, v5}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 395
    invoke-virtual {v8, v6}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 396
    invoke-virtual {v2, v8}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 399
    iget-object v4, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahE:Landroid/view/View;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setScaleX(F)V

    .line 400
    iget-object v4, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahE:Landroid/view/View;

    invoke-virtual {v4, v5}, Landroid/view/View;->setScaleY(F)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 401
    invoke-direct {p0, v4}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->V(F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    sget v5, Lcom/android/launcher3/ba$k;->config_popupArrowOpenDuration:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    int-to-long v5, v3

    invoke-virtual {v4, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 404
    new-instance v4, Lcom/android/launcher3/popup/PopupContainerWithArrow$1;

    invoke-direct {v4, p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow$1;-><init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;)V

    invoke-virtual {v2, v4}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 416
    iput-object v2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    if-eqz v7, :cond_4

    .line 418
    new-array v4, v9, [Landroid/animation/Animator;

    aput-object v7, v4, v0

    aput-object v3, v4, v1

    invoke-virtual {v2, v4}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    goto :goto_3

    .line 420
    :cond_4
    new-array v1, v1, [Landroid/animation/Animator;

    aput-object v3, v1, v0

    invoke-virtual {v2, v1}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    .line 423
    :goto_3
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic b(Lcom/android/launcher3/popup/PopupContainerWithArrow;)Lcom/android/launcher3/notification/NotificationItemView;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    return-object p0
.end method

.method private b(Lcom/android/launcher3/BubbleTextView;I)V
    .locals 13

    .line 479
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getMeasuredWidth()I

    move-result v0

    .line 480
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getMeasuredHeight()I

    move-result v1

    add-int/2addr v1, p2

    .line 482
    iget-object p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p2

    .line 483
    iget-object v2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p2, p1, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    .line 484
    invoke-virtual {p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getInsets()Landroid/graphics/Rect;

    move-result-object v2

    .line 487
    iget-object v3, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mTempRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getPaddingLeft()I

    move-result v4

    add-int/2addr v3, v4

    .line 488
    iget-object v4, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mTempRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v0

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    add-int v5, v3, v0

    .line 490
    iget v6, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v6

    .line 491
    invoke-virtual {p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getRight()I

    move-result v6

    iget v7, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v7

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ge v5, v6, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 492
    :goto_0
    invoke-virtual {p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getLeft()I

    move-result v6

    iget v9, v2, Landroid/graphics/Rect;->left:I

    add-int/2addr v6, v9

    if-le v4, v6, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    if-eqz v5, :cond_3

    .line 493
    iget-boolean v5, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mIsRtl:Z

    if-eqz v5, :cond_2

    if-eqz v6, :cond_2

    goto :goto_2

    :cond_2
    move v5, v3

    goto :goto_3

    :cond_3
    :goto_2
    move v5, v4

    :goto_3
    if-ne v5, v3, :cond_4

    const/4 v6, 0x1

    goto :goto_4

    :cond_4
    const/4 v6, 0x0

    .line 496
    :goto_4
    iput-boolean v6, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    .line 497
    iget-boolean v6, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mIsRtl:Z

    if-eqz v6, :cond_5

    .line 498
    invoke-virtual {p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getWidth()I

    move-result v6

    sub-int/2addr v6, v0

    sub-int/2addr v5, v6

    .line 502
    :cond_5
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getTotalPaddingLeft()I

    move-result v9

    sub-int/2addr v6, v9

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getTotalPaddingRight()I

    move-result v9

    sub-int/2addr v6, v9

    int-to-float v6, v6

    .line 503
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getScaleX()F

    move-result v9

    mul-float v6, v6, v9

    float-to-int v6, v6

    .line 504
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    .line 506
    invoke-direct {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->sg()Z

    move-result v10

    if-eqz v10, :cond_6

    .line 508
    sget v10, Lcom/android/launcher3/ba$g;->deep_shortcut_icon_size:I

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    .line 509
    sget v11, Lcom/android/launcher3/ba$g;->popup_padding_start:I

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    .line 511
    div-int/lit8 v11, v6, 0x2

    div-int/lit8 v10, v10, 0x2

    sub-int/2addr v11, v10

    sub-int/2addr v11, v9

    goto :goto_5

    .line 514
    :cond_6
    sget v10, Lcom/android/launcher3/ba$g;->deep_shortcut_drag_handle_size:I

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    .line 516
    sget v11, Lcom/android/launcher3/ba$g;->popup_padding_end:I

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v9

    .line 518
    div-int/lit8 v11, v6, 0x2

    div-int/lit8 v10, v10, 0x2

    sub-int/2addr v11, v10

    sub-int/2addr v11, v9

    .line 520
    :goto_5
    iget-boolean v9, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    if-eqz v9, :cond_7

    goto :goto_6

    :cond_7
    neg-int v11, v11

    :goto_6
    add-int/2addr v5, v11

    .line 523
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    if-eqz v9, :cond_8

    .line 524
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v9

    goto :goto_7

    .line 525
    :cond_8
    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getHeight()I

    move-result v9

    .line 526
    :goto_7
    iget-object v10, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mTempRect:Landroid/graphics/Rect;

    iget v10, v10, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getPaddingTop()I

    move-result v11

    add-int/2addr v10, v11

    sub-int/2addr v10, v1

    .line 527
    invoke-virtual {p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getTop()I

    move-result v11

    iget v12, v2, Landroid/graphics/Rect;->top:I

    add-int/2addr v11, v12

    if-le v10, v11, :cond_9

    const/4 v11, 0x1

    goto :goto_8

    :cond_9
    const/4 v11, 0x0

    :goto_8
    iput-boolean v11, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    .line 528
    iget-boolean v11, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-nez v11, :cond_a

    .line 529
    iget-object v10, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mTempRect:Landroid/graphics/Rect;

    iget v10, v10, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getPaddingTop()I

    move-result v11

    add-int/2addr v10, v11

    add-int/2addr v10, v9

    .line 533
    :cond_a
    iget-boolean v9, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mIsRtl:Z

    if-eqz v9, :cond_b

    .line 534
    iget v9, v2, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v9

    goto :goto_9

    .line 536
    :cond_b
    iget v9, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v5, v9

    .line 538
    :goto_9
    iget v9, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v10, v9

    .line 540
    iput v7, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mGravity:I

    add-int/2addr v1, v10

    .line 541
    invoke-virtual {p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getBottom()I

    move-result v9

    iget v11, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v9, v11

    if-le v1, v9, :cond_f

    const/16 v1, 0x10

    .line 543
    iput v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mGravity:I

    add-int/2addr v3, v6

    .line 545
    iget v1, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v1

    sub-int/2addr v4, v6

    .line 546
    iget v1, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v1

    .line 547
    iget-boolean v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mIsRtl:Z

    if-nez v1, :cond_d

    add-int v1, v3, v0

    .line 548
    invoke-virtual {p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getRight()I

    move-result p2

    if-ge v1, p2, :cond_c

    .line 550
    iput-boolean v8, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    goto :goto_b

    .line 553
    :cond_c
    iput-boolean v7, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    goto :goto_a

    .line 556
    :cond_d
    invoke-virtual {p2}, Lcom/android/launcher3/dragndrop/DragLayer;->getLeft()I

    move-result p2

    if-le v4, p2, :cond_e

    .line 558
    iput-boolean v7, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    :goto_a
    move v5, v4

    goto :goto_c

    .line 561
    :cond_e
    iput-boolean v8, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    :goto_b
    move v5, v3

    .line 564
    :goto_c
    iput-boolean v8, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    :cond_f
    if-gez v5, :cond_10

    .line 570
    iget-object p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mTempRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    add-int/2addr p2, p1

    int-to-float p1, p2

    .line 571
    div-int/lit8 v0, v0, 0x2

    int-to-float p2, v0

    sub-float/2addr p1, p2

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getPaddingLeft()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p1, p2

    .line 572
    iput-boolean v8, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahI:Z

    float-to-int v5, p1

    :cond_10
    int-to-float p1, v5

    .line 577
    invoke-virtual {p0, p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setX(F)V

    int-to-float p1, v10

    .line 578
    invoke-virtual {p0, p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setY(F)V

    return-void
.end method

.method private bx(I)Landroid/graphics/Point;
    .locals 4

    .line 453
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    iget-boolean v2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mIsRtl:Z

    xor-int/2addr v1, v2

    if-eqz v1, :cond_0

    sget v1, Lcom/android/launcher3/ba$g;->popup_arrow_horizontal_center_start:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/android/launcher3/ba$g;->popup_arrow_horizontal_center_end:I

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 456
    iget-boolean v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    if-nez v1, :cond_1

    .line 457
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getMeasuredWidth()I

    move-result v1

    sub-int v0, v1, v0

    .line 459
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    sub-int/2addr v1, p1

    .line 462
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getPaddingTop()I

    move-result v2

    iget-boolean v3, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    move p1, v1

    :goto_1
    add-int/2addr v2, p1

    .line 463
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, v0, v2}, Landroid/graphics/Point;-><init>(II)V

    return-object p1
.end method

.method static synthetic c(Lcom/android/launcher3/popup/PopupContainerWithArrow;)Landroid/view/View;
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahE:Landroid/view/View;

    return-object p0
.end method

.method private d(IIII)Landroid/view/View;
    .locals 4

    .line 591
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 593
    iget-boolean v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahI:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 594
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 595
    iput-boolean v2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahI:Z

    goto :goto_0

    .line 597
    :cond_0
    iget-boolean v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    if-eqz v1, :cond_1

    .line 598
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x5

    .line 600
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 601
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 603
    :goto_0
    iget-boolean p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz p1, :cond_2

    .line 604
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    goto :goto_1

    .line 606
    :cond_2
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 609
    :goto_1
    new-instance p1, Landroid/view/View;

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 610
    iget p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mGravity:I

    invoke-static {p2}, Landroid/view/Gravity;->isVertical(I)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x4

    .line 613
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 615
    :cond_3
    new-instance p2, Landroid/graphics/drawable/ShapeDrawable;

    int-to-float p3, p3

    int-to-float p4, p4

    iget-boolean v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    xor-int/2addr v1, v3

    invoke-static {p3, p4, v1}, Lcom/android/launcher3/graphics/TriangleShape;->create(FFZ)Lcom/android/launcher3/graphics/TriangleShape;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    .line 617
    invoke-virtual {p2}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object p3

    .line 620
    iget-boolean p4, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz p4, :cond_4

    .line 621
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getChildCount()I

    move-result p4

    sub-int/2addr p4, v3

    goto :goto_2

    :cond_4
    const/4 p4, 0x0

    :goto_2
    invoke-virtual {p0, p4}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getChildAt(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Lcom/android/launcher3/popup/PopupItemView;

    .line 622
    iget-object p4, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    sget v1, Lcom/android/launcher3/ba$d;->popupColorPrimary:I

    invoke-static {p4, v1}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 624
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v1, Lcom/android/launcher3/ba$g;->popup_arrow_corner_radius:I

    invoke-virtual {p4, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p4

    .line 625
    new-instance v1, Landroid/graphics/CornerPathEffect;

    int-to-float p4, p4

    invoke-direct {v1, p4}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 626
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 627
    sget-boolean p2, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p2, :cond_5

    .line 628
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getElevation()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setElevation(F)V

    .line 631
    :cond_5
    :goto_3
    iget-boolean p2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz p2, :cond_6

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getChildCount()I

    move-result v2

    :cond_6
    invoke-virtual {p0, p1, v2, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method static synthetic d(Lcom/android/launcher3/popup/PopupContainerWithArrow;)Z
    .locals 0

    .line 94
    iget-boolean p0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahG:Z

    return p0
.end method

.method public static e(Lcom/android/launcher3/BubbleTextView;)Lcom/android/launcher3/popup/PopupContainerWithArrow;
    .locals 8

    .line 164
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    .line 165
    invoke-static {v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->h(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/popup/PopupContainerWithArrow;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 167
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->clearFocus()V

    return-object v2

    .line 170
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/aa;

    .line 171
    invoke-static {v1}, Lcom/android/launcher3/shortcuts/a;->s(Lcom/android/launcher3/aa;)Z

    move-result v3

    if-nez v3, :cond_1

    return-object v2

    .line 175
    :cond_1
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jf()Lcom/android/launcher3/popup/a;

    move-result-object v2

    .line 176
    invoke-virtual {v2, v1}, Lcom/android/launcher3/popup/a;->o(Lcom/android/launcher3/aa;)Ljava/util/List;

    move-result-object v3

    .line 178
    invoke-virtual {v2, v1}, Lcom/android/launcher3/popup/a;->q(Lcom/android/launcher3/aa;)Ljava/util/List;

    move-result-object v4

    .line 180
    invoke-virtual {v2, v1}, Lcom/android/launcher3/popup/a;->r(Lcom/android/launcher3/aa;)Ljava/util/List;

    move-result-object v1

    .line 183
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    sget v5, Lcom/android/launcher3/ba$m;->popup_container:I

    .line 184
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v6

    const/4 v7, 0x0

    .line 183
    invoke-virtual {v2, v5, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/popup/PopupContainerWithArrow;

    const/4 v5, 0x4

    .line 185
    invoke-virtual {v2, v5}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setVisibility(I)V

    .line 186
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->addView(Landroid/view/View;)V

    .line 187
    invoke-virtual {v2, p0, v3, v4, v1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->a(Lcom/android/launcher3/BubbleTextView;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v2
.end method

.method public static h(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/popup/PopupContainerWithArrow;
    .locals 1

    const/4 v0, 0x2

    .line 993
    invoke-static {p0, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->a(Lcom/android/launcher3/Launcher;I)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;

    return-object p0
.end method

.method private sg()Z
    .locals 1

    .line 582
    iget-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mIsRtl:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahC:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->mIsRtl:Z

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private si()V
    .locals 3

    .line 707
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 708
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jf()Lcom/android/launcher3/popup/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/launcher3/popup/a;->p(Lcom/android/launcher3/aa;)Ldef/gs;

    move-result-object v0

    .line 709
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 710
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v1}, Lcom/android/launcher3/BubbleTextView;->getBadgePalette()Lcom/android/launcher3/graphics/IconPalette;

    move-result-object v1

    .line 711
    iget-object v2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-virtual {v0}, Ldef/gs;->oH()I

    move-result v0

    invoke-virtual {v2, v0, v1}, Lcom/android/launcher3/notification/NotificationItemView;->a(ILcom/android/launcher3/graphics/IconPalette;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected J(I)Z
    .locals 0

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected M(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 895
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->animateClose()V

    goto :goto_0

    .line 897
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->sj()V

    :goto_0
    return-void
.end method

.method public T(II)Landroid/animation/Animator;
    .locals 1

    const/4 v0, 0x0

    .line 778
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->i(III)Landroid/animation/Animator;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/graphics/Outline;Landroid/graphics/Rect;)V
    .locals 2

    .line 1003
    sget-boolean v0, Lcom/android/launcher3/bf;->Js:Z

    if-eqz v0, :cond_0

    .line 1004
    invoke-virtual {p1, p2}, Landroid/graphics/Outline;->getRect(Landroid/graphics/Rect;)Z

    goto :goto_0

    .line 1007
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mRect"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1008
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1010
    check-cast p1, Landroid/graphics/Rect;

    invoke-virtual {p2, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_0

    .line 1012
    :cond_1
    invoke-virtual {p2}, Landroid/graphics/Rect;->setEmpty()V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1016
    :catch_0
    invoke-virtual {p2}, Landroid/graphics/Rect;->setEmpty()V

    :goto_0
    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V
    .locals 0

    const/4 p1, 0x5

    .line 888
    iput p1, p3, Ldef/hl$f;->ze:I

    const/16 p1, 0x9

    .line 889
    iput p1, p4, Ldef/hl$f;->containerType:I

    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
    .locals 0

    if-nez p4, :cond_0

    .line 857
    iget-object p1, p2, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragView;->remove()V

    .line 858
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    .line 859
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jw()Lcom/android/launcher3/DropTargetBar;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/DropTargetBar;->hk()V

    :cond_0
    return-void
.end method

.method public a(Lcom/android/launcher3/BubbleTextView;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/BubbleTextView;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/c;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/popup/b;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v10, p0

    move-object/from16 v0, p1

    .line 193
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 194
    sget v2, Lcom/android/launcher3/ba$g;->popup_arrow_width:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 195
    sget v3, Lcom/android/launcher3/ba$g;->popup_arrow_height:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 196
    sget v4, Lcom/android/launcher3/ba$g;->popup_arrow_vertical_offset:I

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    .line 199
    iput-object v0, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    .line 203
    invoke-static/range {p2 .. p4}, Lcom/android/launcher3/popup/PopupPopulator;->a(Ljava/util/List;Ljava/util/List;Ljava/util/List;)[Lcom/android/launcher3/popup/PopupPopulator$Item;

    move-result-object v5

    .line 204
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v10, v5, v6}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->a([Lcom/android/launcher3/popup/PopupPopulator$Item;I)V

    const/4 v6, 0x0

    .line 206
    invoke-virtual {v10, v6, v6}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->measure(II)V

    add-int v7, v3, v4

    .line 207
    invoke-direct {v10, v0, v7}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->b(Lcom/android/launcher3/BubbleTextView;I)V

    .line 209
    iget-boolean v8, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz v8, :cond_0

    .line 211
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->removeAllViews()V

    const/4 v9, 0x0

    .line 212
    iput-object v9, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    .line 213
    iput-object v9, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    .line 214
    invoke-static {v5}, Lcom/android/launcher3/popup/PopupPopulator;->a([Lcom/android/launcher3/popup/PopupPopulator$Item;)[Lcom/android/launcher3/popup/PopupPopulator$Item;

    move-result-object v5

    .line 215
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v9

    invoke-direct {v10, v5, v9}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->a([Lcom/android/launcher3/popup/PopupPopulator$Item;I)V

    .line 217
    invoke-virtual {v10, v6, v6}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->measure(II)V

    .line 218
    invoke-direct {v10, v0, v7}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->b(Lcom/android/launcher3/BubbleTextView;I)V

    .line 221
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/aa;

    .line 222
    iget-object v7, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    if-nez v7, :cond_1

    sget-object v7, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_0

    :cond_1
    iget-object v7, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    .line 224
    invoke-virtual {v7, v8}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->aM(Z)Ljava/util/List;

    move-result-object v7

    .line 225
    :goto_0
    iget-object v9, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    if-nez v9, :cond_2

    sget-object v8, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :goto_1
    move-object v9, v8

    goto :goto_2

    :cond_2
    iget-object v9, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    .line 227
    invoke-virtual {v9, v8}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->aN(Z)Ljava/util/List;

    move-result-object v8

    goto :goto_1

    .line 228
    :goto_2
    iget-object v8, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    if-eqz v8, :cond_3

    .line 229
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->si()V

    .line 232
    :cond_3
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v11

    add-int/2addr v8, v11

    .line 233
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v11

    .line 234
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/BubbleTextView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v12

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    .line 235
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/BubbleTextView;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    :goto_3
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/BubbleTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_3

    :goto_4
    const/4 v12, 0x1

    const/4 v13, 0x2

    if-nez v11, :cond_5

    .line 237
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getContext()Landroid/content/Context;

    move-result-object v11

    sget v14, Lcom/android/launcher3/ba$q;->shortcuts_menu_description:I

    new-array v15, v13, [Ljava/lang/Object;

    .line 238
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v15, v6

    aput-object v0, v15, v12

    .line 237
    invoke-virtual {v11, v14, v15}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 240
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getContext()Landroid/content/Context;

    move-result-object v14

    sget v15, Lcom/android/launcher3/ba$q;->shortcuts_menu_with_notifications_description:I

    const/4 v13, 0x3

    new-array v13, v13, [Ljava/lang/Object;

    .line 241
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v13, v6

    .line 242
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v13, v12

    const/4 v8, 0x2

    aput-object v0, v13, v8

    .line 240
    invoke-virtual {v14, v15, v13}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 246
    :goto_5
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->sg()Z

    move-result v0

    if-eqz v0, :cond_6

    sget v0, Lcom/android/launcher3/ba$g;->popup_arrow_horizontal_offset_start:I

    goto :goto_6

    :cond_6
    sget v0, Lcom/android/launcher3/ba$g;->popup_arrow_horizontal_offset_end:I

    :goto_6
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 249
    invoke-direct {v10, v0, v4, v2, v3}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->d(IIII)Landroid/view/View;

    move-result-object v0

    iput-object v0, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahE:Landroid/view/View;

    .line 250
    iget-object v0, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahE:Landroid/view/View;

    const/4 v1, 0x2

    div-int/2addr v2, v1

    int-to-float v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 251
    iget-object v0, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahE:Landroid/view/View;

    iget-boolean v1, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz v1, :cond_7

    const/4 v1, 0x0

    goto :goto_7

    :cond_7
    int-to-float v1, v3

    :goto_7
    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    .line 253
    invoke-virtual {v10, v6, v6}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->measure(II)V

    .line 254
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->animateOpen()V

    .line 256
    iget-object v0, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0, v10}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 257
    iget-object v0, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0, v12}, Lcom/android/launcher3/BubbleTextView;->Q(Z)V

    .line 260
    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object v0

    .line 261
    new-instance v11, Landroid/os/Handler;

    invoke-direct {v11, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v0, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    new-instance v2, Landroid/os/Handler;

    .line 262
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v8, v10, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    move-object v1, v5

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    move-object v5, v7

    move-object/from16 v6, p3

    move-object v7, v8

    move-object/from16 v8, p4

    .line 261
    invoke-static/range {v0 .. v9}, Lcom/android/launcher3/popup/PopupPopulator;->a(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/aa;Landroid/os/Handler;Lcom/android/launcher3/popup/PopupContainerWithArrow;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/android/launcher3/notification/NotificationItemView;Ljava/util/List;Ljava/util/List;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 0

    const/4 p1, 0x1

    .line 867
    iput-boolean p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahG:Z

    .line 868
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->animateClose()V

    return-void
.end method

.method protected animateClose()V
    .locals 13

    .line 902
    iget-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pa:Z

    if-nez v0, :cond_0

    return-void

    .line 905
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Rp:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    .line 906
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    if-eqz v0, :cond_2

    .line 907
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_1

    .line 908
    new-instance v0, Landroid/graphics/Outline;

    invoke-direct {v0}, Landroid/graphics/Outline;-><init>()V

    .line 909
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getOutlineProvider()Landroid/view/ViewOutlineProvider;

    move-result-object v1

    invoke-virtual {v1, p0, v0}, Landroid/view/ViewOutlineProvider;->getOutline(Landroid/view/View;Landroid/graphics/Outline;)V

    .line 911
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Rp:Landroid/graphics/Rect;

    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->a(Landroid/graphics/Outline;Landroid/graphics/Rect;)V

    .line 913
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_2
    const/4 v0, 0x0

    .line 915
    iput-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pa:Z

    .line 917
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v1

    .line 918
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 919
    sget v3, Lcom/android/launcher3/ba$k;->config_popupOpenCloseDuration:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-long v2, v2

    .line 920
    new-instance v4, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 924
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getItemCount()I

    move-result v7

    if-ge v5, v7, :cond_3

    .line 925
    invoke-virtual {p0, v5}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->bw(I)Lcom/android/launcher3/popup/PopupItemView;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/launcher3/popup/PopupItemView;->getMeasuredHeight()I

    move-result v7

    add-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 927
    :cond_3
    invoke-direct {p0, v6}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->bx(I)Landroid/graphics/Point;

    move-result-object v5

    .line 928
    iget-boolean v7, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz v7, :cond_4

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getPaddingTop()I

    move-result v7

    goto :goto_1

    :cond_4
    iget v7, v5, Landroid/graphics/Point;->y:I

    .line 929
    :goto_1
    invoke-virtual {p0, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->bw(I)Lcom/android/launcher3/popup/PopupItemView;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/launcher3/popup/PopupItemView;->getBackgroundRadius()F

    move-result v8

    .line 930
    iget-object v9, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Ro:Landroid/graphics/Rect;

    iget v10, v5, Landroid/graphics/Point;->x:I

    iget v11, v5, Landroid/graphics/Point;->y:I

    iget v12, v5, Landroid/graphics/Point;->x:I

    iget v5, v5, Landroid/graphics/Point;->y:I

    invoke-virtual {v9, v10, v11, v12, v5}, Landroid/graphics/Rect;->set(IIII)V

    .line 931
    iget-object v5, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Rp:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 932
    iget-object v5, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Rp:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getMeasuredWidth()I

    move-result v9

    add-int/2addr v6, v7

    invoke-virtual {v5, v0, v7, v9, v6}, Landroid/graphics/Rect;->set(IIII)V

    .line 934
    :cond_5
    sget-boolean v5, Lcom/android/launcher3/bf;->Jv:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_6

    new-instance v5, Ldef/gq;

    iget-object v7, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Ro:Landroid/graphics/Rect;

    iget-object v9, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->Rp:Landroid/graphics/Rect;

    invoke-direct {v5, v8, v8, v7, v9}, Ldef/gq;-><init>(FFLandroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 935
    invoke-virtual {v5, p0, v6}, Ldef/gq;->b(Landroid/view/View;Z)Landroid/animation/ValueAnimator;

    move-result-object v5

    goto :goto_2

    :cond_6
    const/4 v5, 0x0

    :goto_2
    if-eqz v5, :cond_7

    .line 937
    invoke-virtual {v5, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 938
    invoke-virtual {v5, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 939
    invoke-virtual {v1, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 942
    :cond_7
    sget-object v5, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ALPHA:Landroid/util/Property;

    new-array v7, v6, [F

    const/4 v8, 0x0

    aput v8, v7, v0

    invoke-static {p0, v5, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    .line 943
    invoke-virtual {v5, v2, v3}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 944
    invoke-virtual {v5, v4}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 945
    invoke-virtual {v1, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 948
    iget-object v4, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v4, v6}, Lcom/android/launcher3/BubbleTextView;->R(Z)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 949
    invoke-virtual {v4, v2, v3}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 950
    invoke-virtual {v1, v4}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 952
    new-instance v2, Lcom/android/launcher3/popup/PopupContainerWithArrow$5;

    invoke-direct {v2, p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow$5;-><init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;)V

    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 963
    iput-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    .line 964
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    .line 965
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/BubbleTextView;->Q(Z)V

    return-void
.end method

.method protected bw(I)Lcom/android/launcher3/popup/PopupItemView;
    .locals 1

    .line 355
    iget-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-nez v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    .line 359
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/popup/PopupItemView;

    return-object p1
.end method

.method public d(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/launcher3/util/u;",
            ">;)V"
        }
    .end annotation

    .line 699
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 700
    invoke-static {v0}, Lcom/android/launcher3/util/u;->u(Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/u;

    move-result-object v0

    .line 701
    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 702
    invoke-direct {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->si()V

    :cond_0
    return-void
.end method

.method public f(Ljava/util/Map;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/android/launcher3/util/u;",
            "Ldef/gs;",
            ">;)V"
        }
    .end annotation

    .line 716
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    if-nez v0, :cond_0

    return-void

    .line 719
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 720
    invoke-static {v0}, Lcom/android/launcher3/util/u;->u(Lcom/android/launcher3/aa;)Lcom/android/launcher3/util/u;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/gs;

    if-eqz p1, :cond_2

    .line 721
    invoke-virtual {p1}, Ldef/gs;->oG()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 761
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    .line 762
    invoke-virtual {p1}, Ldef/gs;->oG()Ljava/util/List;

    move-result-object p1

    .line 761
    invoke-static {p1}, Lcom/android/launcher3/notification/c;->q(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/launcher3/notification/NotificationItemView;->o(Ljava/util/List;)V

    return-void

    .line 724
    :cond_2
    :goto_0
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object p1

    .line 726
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 727
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    invoke-virtual {v0}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->getHiddenShortcutsHeight()I

    move-result v0

    .line 728
    iget-object v2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    sget v3, Lcom/android/launcher3/ba$d;->popupColorPrimary:I

    invoke-static {v2, v3}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result v2

    .line 730
    iget-object v3, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    const/4 v4, 0x3

    invoke-virtual {v3, v2, v4}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->setBackgroundWithCorners(II)V

    .line 732
    iget-object v2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    iget-boolean v3, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    invoke-virtual {v2, v3}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->aO(Z)Landroid/animation/Animator;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    .line 734
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$k;->config_removeNotificationViewDuration:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 736
    iget-object v3, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-virtual {v3}, Lcom/android/launcher3/notification/NotificationItemView;->getHeightMinusFooter()I

    move-result v3

    invoke-virtual {p0, v3, v0, v2}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->i(III)Landroid/animation/Animator;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 738
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    sget-object v3, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ALPHA:Landroid/util/Property;

    const/4 v4, 0x1

    new-array v5, v4, [F

    const/4 v6, 0x0

    aput v6, v5, v1

    invoke-static {v0, v3, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    int-to-long v7, v2

    .line 739
    invoke-virtual {v0, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 740
    new-instance v3, Lcom/android/launcher3/popup/PopupContainerWithArrow$3;

    invoke-direct {v3, p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow$3;-><init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;)V

    invoke-virtual {v0, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 750
    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 751
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/android/launcher3/ba$k;->config_popupArrowOpenDuration:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    int-to-long v7, v0

    .line 753
    invoke-direct {p0, v6}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->V(F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v5, 0x0

    .line 754
    invoke-virtual {v0, v5, v6}, Landroid/animation/Animator;->setStartDelay(J)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 755
    invoke-direct {p0, v3}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->V(F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    invoke-virtual {v3, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v3

    int-to-double v5, v2

    long-to-double v7, v7

    const-wide/high16 v9, 0x3ff8000000000000L    # 1.5

    .line 756
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v5, v7

    double-to-long v5, v5

    invoke-virtual {v3, v5, v6}, Landroid/animation/Animator;->setStartDelay(J)V

    const/4 v2, 0x2

    .line 757
    new-array v2, v2, [Landroid/animation/Animator;

    aput-object v0, v2, v1

    aput-object v3, v2, v4

    invoke-virtual {p1, v2}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    .line 758
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method protected gE()V
    .locals 2

    .line 767
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    if-eqz v0, :cond_0

    .line 768
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    iget-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/shortcuts/ShortcutsItemView;->f(Lcom/android/launcher3/BubbleTextView;)V

    :cond_0
    return-void
.end method

.method public getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 156
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->An:Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    return-object v0
.end method

.method public getExtendedTouchView()Landroid/view/View;
    .locals 1

    .line 637
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    return-object v0
.end method

.method public getIntrinsicIconScaleFactor()F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method protected getItemCount()I
    .locals 1

    .line 364
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public getLogContainerType()I
    .locals 1

    const/16 v0, 0x9

    return v0
.end method

.method public hk()V
    .locals 1

    .line 873
    iget-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pa:Z

    if-nez v0, :cond_1

    .line 874
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 876
    iput-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahG:Z

    goto :goto_0

    .line 879
    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahG:Z

    if-eqz v0, :cond_1

    .line 880
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->sj()V

    :cond_1
    :goto_0
    return-void
.end method

.method public i(III)Landroid/animation/Animator;
    .locals 11

    .line 786
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahH:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 787
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahH:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 789
    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz v0, :cond_1

    sub-int v0, p1, p2

    goto :goto_0

    :cond_1
    neg-int v0, p1

    .line 791
    :goto_0
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahH:Landroid/animation/AnimatorSet;

    .line 792
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    .line 793
    invoke-virtual {v1}, Lcom/android/launcher3/notification/NotificationItemView;->getHeightMinusFooter()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 794
    :goto_1
    iget-boolean v4, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz v4, :cond_3

    if-eqz v1, :cond_3

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    .line 795
    :goto_2
    iget-object v5, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahH:Landroid/animation/AnimatorSet;

    iget-object v6, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    invoke-virtual {v6, p1, v4}, Lcom/android/launcher3/notification/NotificationItemView;->c(IZ)Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 797
    new-instance p1, Ldef/go;

    sget-object v4, Lcom/android/launcher3/popup/PopupContainerWithArrow;->TRANSLATION_Y:Landroid/util/Property;

    const/4 v5, 0x0

    .line 798
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-direct {p1, v4, v5}, Ldef/go;-><init>(Landroid/util/Property;Ljava/lang/Object;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 800
    :goto_3
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getItemCount()I

    move-result v6

    if-ge v4, v6, :cond_7

    .line 801
    invoke-virtual {p0, v4}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->bw(I)Lcom/android/launcher3/popup/PopupItemView;

    move-result-object v6

    if-eqz v5, :cond_4

    .line 804
    invoke-virtual {v6}, Lcom/android/launcher3/popup/PopupItemView;->getTranslationY()F

    move-result v7

    int-to-float v8, p2

    sub-float/2addr v7, v8

    invoke-virtual {v6, v7}, Lcom/android/launcher3/popup/PopupItemView;->setTranslationY(F)V

    .line 806
    :cond_4
    iget-object v7, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahz:Lcom/android/launcher3/notification/NotificationItemView;

    if-ne v6, v7, :cond_5

    iget-boolean v7, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz v7, :cond_6

    if-eqz v1, :cond_5

    goto :goto_4

    .line 810
    :cond_5
    sget-object v7, Lcom/android/launcher3/popup/PopupContainerWithArrow;->TRANSLATION_Y:Landroid/util/Property;

    new-array v8, v3, [F

    .line 811
    invoke-virtual {v6}, Lcom/android/launcher3/popup/PopupItemView;->getTranslationY()F

    move-result v9

    int-to-float v10, v0

    add-float/2addr v9, v10

    aput v9, v8, v2

    .line 810
    invoke-static {v6, v7, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v7

    int-to-long v8, p3

    .line 811
    invoke-virtual {v7, v8, v9}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v7

    .line 812
    invoke-virtual {v7, p1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 813
    iget-object v8, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahH:Landroid/animation/AnimatorSet;

    invoke-virtual {v8, v7}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 814
    iget-object v7, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahy:Lcom/android/launcher3/shortcuts/ShortcutsItemView;

    if-ne v6, v7, :cond_6

    const/4 v5, 0x1

    :cond_6
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 818
    :cond_7
    iget-boolean p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahD:Z

    if-eqz p1, :cond_8

    .line 820
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahE:Landroid/view/View;

    iget-object p3, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahE:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getTranslationY()F

    move-result p3

    int-to-float p2, p2

    sub-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/view/View;->setTranslationY(F)V

    .line 822
    :cond_8
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahH:Landroid/animation/AnimatorSet;

    new-instance p2, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;

    invoke-direct {p2, p0, v0}, Lcom/android/launcher3/popup/PopupContainerWithArrow$4;-><init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;I)V

    invoke-virtual {p1, p2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 835
    iget-object p1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahH:Landroid/animation/AnimatorSet;

    return-object p1
.end method

.method public ip()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public iq()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 686
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 687
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahB:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v2, p1}, Landroid/graphics/PointF;->set(FF)V

    return v1

    .line 691
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahB:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v0, v2

    float-to-double v2, v0

    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahB:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr v0, p1

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    .line 692
    invoke-virtual {p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-double v4, p1

    cmpl-double p1, v2, v4

    if-lez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 428
    invoke-super/range {p0 .. p5}, Lcom/android/launcher3/AbstractFloatingView;->onLayout(ZIIII)V

    .line 429
    invoke-direct {p0, p2, p4}, Lcom/android/launcher3/popup/PopupContainerWithArrow;->S(II)V

    return-void
.end method

.method public sh()Lcom/android/launcher3/dragndrop/d$a;
    .locals 1

    .line 647
    new-instance v0, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/popup/PopupContainerWithArrow$2;-><init>(Lcom/android/launcher3/popup/PopupContainerWithArrow;)V

    return-object v0
.end method

.method protected sj()V
    .locals 3

    .line 972
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    .line 973
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    const/4 v0, 0x0

    .line 974
    iput-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahF:Landroid/animation/Animator;

    :cond_0
    const/4 v0, 0x0

    .line 976
    iput-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pa:Z

    .line 977
    iput-boolean v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahG:Z

    .line 978
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    iget-object v2, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->he()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/launcher3/BubbleTextView;->setTextVisibility(Z)V

    .line 979
    iget-object v1, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->ahA:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/BubbleTextView;->Q(Z)V

    .line 980
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/b;->b(Lcom/android/launcher3/dragndrop/b$a;)V

    .line 981
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupContainerWithArrow;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/launcher3/dragndrop/DragLayer;->removeView(Landroid/view/View;)V

    return-void
.end method
