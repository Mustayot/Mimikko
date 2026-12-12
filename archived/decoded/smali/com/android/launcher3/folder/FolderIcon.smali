.class public Lcom/android/launcher3/folder/FolderIcon;
.super Landroid/widget/FrameLayout;
.source "FolderIcon.java"

# interfaces
.implements Lcom/android/launcher3/q$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/folder/FolderIcon$a;
    }
.end annotation


# static fields
.field static Zt:Z = true

.field public static final Zu:I = 0x9

.field static final Zv:I = 0x190

.field public static final Zw:Z = true

.field private static final Zx:I = 0x320

.field private static final rL:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/folder/FolderIcon;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private Yy:Lcom/android/launcher3/q;

.field private ZA:Z

.field ZB:Lcom/android/launcher3/folder/c;

.field ZC:Lcom/android/launcher3/folder/FolderIcon$a;

.field private ZD:Lcom/android/launcher3/folder/h;

.field private ZE:Landroid/graphics/Rect;

.field private ZF:Lcom/android/launcher3/a;

.field private ZG:Ldef/gu;

.field ZH:Lcom/android/launcher3/aq;

.field private Zn:Lcom/android/launcher3/folder/g;

.field Zy:Lcom/android/launcher3/BubbleTextView;

.field Zz:Lcom/android/launcher3/folder/f;

.field mAnimating:Z

.field pD:Lcom/android/launcher3/Launcher;

.field private rF:Ldef/gt;

.field private rH:F

.field private rJ:Landroid/graphics/Point;

.field private rw:Lcom/android/launcher3/h;

.field private ry:Lcom/android/launcher3/bd;

.field private rz:F

.field wQ:Lcom/android/launcher3/folder/Folder;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 124
    new-instance v0, Lcom/android/launcher3/folder/FolderIcon$1;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v2, "badgeScale"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/folder/FolderIcon$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/folder/FolderIcon;->rL:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 144
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 104
    new-instance p1, Lcom/android/launcher3/folder/f;

    invoke-direct {p1}, Lcom/android/launcher3/folder/f;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    const/4 p1, 0x1

    .line 105
    iput-boolean p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZA:Z

    .line 110
    new-instance p1, Lcom/android/launcher3/folder/g;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, v0, v0}, Lcom/android/launcher3/folder/g;-><init>(FFFF)V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    const/4 p1, 0x0

    .line 112
    iput-boolean p1, p0, Lcom/android/launcher3/folder/FolderIcon;->mAnimating:Z

    .line 113
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZE:Landroid/graphics/Rect;

    .line 117
    new-instance p1, Lcom/android/launcher3/a;

    invoke-direct {p1}, Lcom/android/launcher3/a;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZF:Lcom/android/launcher3/a;

    .line 119
    new-instance p1, Ldef/gu;

    invoke-direct {p1}, Ldef/gu;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    .line 122
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->rJ:Landroid/graphics/Point;

    .line 254
    new-instance p1, Lcom/android/launcher3/folder/FolderIcon$2;

    invoke-direct {p1, p0}, Lcom/android/launcher3/folder/FolderIcon$2;-><init>(Lcom/android/launcher3/folder/FolderIcon;)V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZH:Lcom/android/launcher3/aq;

    .line 145
    invoke-direct {p0}, Lcom/android/launcher3/folder/FolderIcon;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 139
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 104
    new-instance p1, Lcom/android/launcher3/folder/f;

    invoke-direct {p1}, Lcom/android/launcher3/folder/f;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    const/4 p1, 0x1

    .line 105
    iput-boolean p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZA:Z

    .line 110
    new-instance p1, Lcom/android/launcher3/folder/g;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, p2, p2}, Lcom/android/launcher3/folder/g;-><init>(FFFF)V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    const/4 p1, 0x0

    .line 112
    iput-boolean p1, p0, Lcom/android/launcher3/folder/FolderIcon;->mAnimating:Z

    .line 113
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZE:Landroid/graphics/Rect;

    .line 117
    new-instance p1, Lcom/android/launcher3/a;

    invoke-direct {p1}, Lcom/android/launcher3/a;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZF:Lcom/android/launcher3/a;

    .line 119
    new-instance p1, Ldef/gu;

    invoke-direct {p1}, Ldef/gu;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    .line 122
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->rJ:Landroid/graphics/Point;

    .line 254
    new-instance p1, Lcom/android/launcher3/folder/FolderIcon$2;

    invoke-direct {p1, p0}, Lcom/android/launcher3/folder/FolderIcon$2;-><init>(Lcom/android/launcher3/folder/FolderIcon;)V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZH:Lcom/android/launcher3/aq;

    .line 140
    invoke-direct {p0}, Lcom/android/launcher3/folder/FolderIcon;->init()V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/folder/FolderIcon;)F
    .locals 0

    .line 80
    iget p0, p0, Lcom/android/launcher3/folder/FolderIcon;->rH:F

    return p0
.end method

.method static synthetic a(Lcom/android/launcher3/folder/FolderIcon;F)F
    .locals 0

    .line 80
    iput p1, p0, Lcom/android/launcher3/folder/FolderIcon;->rH:F

    return p1
.end method

.method public static a(ILcom/android/launcher3/Launcher;Landroid/view/ViewGroup;Lcom/android/launcher3/q;)Lcom/android/launcher3/folder/FolderIcon;
    .locals 3

    .line 169
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 170
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    .line 171
    invoke-virtual {v1, p0, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/folder/FolderIcon;

    .line 173
    invoke-virtual {p0, v2}, Lcom/android/launcher3/folder/FolderIcon;->setClipToPadding(Z)V

    .line 174
    sget p2, Lcom/android/launcher3/ba$j;->folder_icon_name:I

    invoke-virtual {p0, p2}, Lcom/android/launcher3/folder/FolderIcon;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/BubbleTextView;

    iput-object p2, p0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    .line 175
    iget-object p2, p0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    iget-object v1, p3, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    invoke-virtual {p2, v1}, Lcom/android/launcher3/BubbleTextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    iget-object p2, p0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p2, v2}, Lcom/android/launcher3/BubbleTextView;->setCompoundDrawablePadding(I)V

    .line 177
    iget-object p2, p0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {p2}, Lcom/android/launcher3/BubbleTextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    .line 178
    iget v1, v0, Lcom/android/launcher3/k;->vy:I

    iget v0, v0, Lcom/android/launcher3/k;->vA:I

    add-int/2addr v1, v0

    iput v1, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 180
    invoke-virtual {p0, p3}, Lcom/android/launcher3/folder/FolderIcon;->setTag(Ljava/lang/Object;)V

    .line 181
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderIcon;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    iput-object p3, p0, Lcom/android/launcher3/folder/FolderIcon;->Yy:Lcom/android/launcher3/q;

    .line 183
    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->pD:Lcom/android/launcher3/Launcher;

    .line 184
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p2

    iget-object p2, p2, Lcom/android/launcher3/k;->rF:Ldef/gt;

    iput-object p2, p0, Lcom/android/launcher3/folder/FolderIcon;->rF:Ldef/gt;

    .line 185
    sget p2, Lcom/android/launcher3/ba$q;->folder_name_format:I

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p3, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    aput-object v1, v0, v2

    invoke-virtual {p1, p2, v0}, Lcom/android/launcher3/Launcher;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/launcher3/folder/FolderIcon;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 186
    invoke-static {p1}, Lcom/android/launcher3/folder/Folder;->f(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/folder/Folder;

    move-result-object p2

    .line 187
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/launcher3/folder/Folder;->setDragController(Lcom/android/launcher3/dragndrop/b;)V

    .line 188
    invoke-virtual {p2, p0}, Lcom/android/launcher3/folder/Folder;->setFolderIcon(Lcom/android/launcher3/folder/FolderIcon;)V

    .line 189
    invoke-virtual {p2, p3}, Lcom/android/launcher3/folder/Folder;->a(Lcom/android/launcher3/q;)V

    .line 190
    invoke-direct {p0, p2}, Lcom/android/launcher3/folder/FolderIcon;->setFolder(Lcom/android/launcher3/folder/Folder;)V

    .line 191
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/launcher3/folder/FolderIcon;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 193
    invoke-virtual {p3, p0}, Lcom/android/launcher3/q;->a(Lcom/android/launcher3/q$a;)V

    .line 195
    iget-object p1, p1, Lcom/android/launcher3/Launcher;->AF:Ldef/ha;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderIcon;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-object p0
.end method

.method private a(Lcom/android/launcher3/bb;Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;FILjava/lang/Runnable;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    const/4 v2, -0x1

    .line 293
    iput v2, v1, Lcom/android/launcher3/bb;->tN:I

    .line 294
    iput v2, v1, Lcom/android/launcher3/bb;->tO:I

    if-eqz v3, :cond_8

    .line 300
    iget-object v2, v0, Lcom/android/launcher3/folder/FolderIcon;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v2

    .line 301
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 302
    invoke-virtual {v2, v3, v4}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;Landroid/graphics/Rect;)V

    if-nez p3, :cond_0

    .line 305
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .line 306
    iget-object v6, v0, Lcom/android/launcher3/folder/FolderIcon;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v6}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v6

    .line 308
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderIcon;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    invoke-interface {v7}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/CellLayout;

    invoke-virtual {v6, v7}, Lcom/android/launcher3/Workspace;->setFinalTransitionTransform(Lcom/android/launcher3/CellLayout;)V

    .line 309
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderIcon;->getScaleX()F

    move-result v7

    .line 310
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderIcon;->getScaleY()F

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    .line 311
    invoke-virtual {v0, v9}, Lcom/android/launcher3/folder/FolderIcon;->setScaleX(F)V

    .line 312
    invoke-virtual {v0, v9}, Lcom/android/launcher3/folder/FolderIcon;->setScaleY(F)V

    .line 313
    invoke-virtual {v2, v0, v5}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    move-result v9

    .line 315
    invoke-virtual {v0, v7}, Lcom/android/launcher3/folder/FolderIcon;->setScaleX(F)V

    .line 316
    invoke-virtual {v0, v8}, Lcom/android/launcher3/folder/FolderIcon;->setScaleY(F)V

    .line 317
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderIcon;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    invoke-interface {v7}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/CellLayout;

    invoke-virtual {v6, v7}, Lcom/android/launcher3/Workspace;->d(Lcom/android/launcher3/CellLayout;)V

    goto :goto_0

    :cond_0
    move-object/from16 v5, p3

    move/from16 v9, p4

    .line 321
    :goto_0
    iget-object v6, v0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    invoke-interface {v6}, Lcom/android/launcher3/folder/FolderIcon$a;->pS()I

    move-result v6

    const/4 v15, 0x1

    const/4 v7, 0x0

    move/from16 v8, p5

    if-lt v8, v6, :cond_4

    iget-object v6, v0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    .line 322
    invoke-interface {v6}, Lcom/android/launcher3/folder/FolderIcon$a;->pU()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 323
    invoke-virtual {v0, v7}, Lcom/android/launcher3/folder/FolderIcon;->bg(I)Ljava/util/List;

    move-result-object v6

    .line 324
    invoke-virtual {v0, v1, v7}, Lcom/android/launcher3/folder/FolderIcon;->d(Lcom/android/launcher3/bb;Z)V

    .line 325
    invoke-virtual {v0, v7}, Lcom/android/launcher3/folder/FolderIcon;->bg(I)Ljava/util/List;

    move-result-object v10

    .line 327
    invoke-interface {v6, v10}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v11

    if-nez v11, :cond_3

    move v11, v8

    const/4 v8, 0x0

    .line 328
    :goto_1
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v12

    if-ge v8, v12, :cond_2

    .line 329
    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v12}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    move v11, v8

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 335
    :cond_2
    iget-object v8, v0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    invoke-virtual {v8, v6, v10, v1}, Lcom/android/launcher3/folder/h;->a(Ljava/util/List;Ljava/util/List;Lcom/android/launcher3/bb;)V

    move v14, v11

    const/16 v17, 0x1

    goto :goto_2

    .line 338
    :cond_3
    invoke-virtual {v0, v1, v7}, Lcom/android/launcher3/folder/FolderIcon;->e(Lcom/android/launcher3/bb;Z)V

    :cond_4
    move v14, v8

    const/16 v17, 0x0

    :goto_2
    if-nez v17, :cond_5

    .line 343
    invoke-virtual/range {p0 .. p1}, Lcom/android/launcher3/folder/FolderIcon;->g(Lcom/android/launcher3/bb;)V

    :cond_5
    const/4 v6, 0x2

    .line 346
    new-array v8, v6, [I

    add-int/lit8 v10, v14, 0x1

    .line 347
    invoke-direct {v0, v14, v10, v8}, Lcom/android/launcher3/folder/FolderIcon;->f(II[I)F

    move-result v10

    .line 348
    aget v11, v8, v7

    int-to-float v11, v11

    mul-float v11, v11, v9

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    aput v11, v8, v7

    .line 349
    aget v11, v8, v15

    int-to-float v11, v11

    mul-float v11, v11, v9

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    aput v11, v8, v15

    .line 351
    aget v7, v8, v7

    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredWidth()I

    move-result v11

    div-int/2addr v11, v6

    sub-int/2addr v7, v11

    aget v8, v8, v15

    .line 352
    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/dragndrop/DragView;->getMeasuredHeight()I

    move-result v11

    div-int/2addr v11, v6

    sub-int/2addr v8, v11

    .line 351
    invoke-virtual {v5, v7, v8}, Landroid/graphics/Rect;->offset(II)V

    .line 354
    iget-object v6, v0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    invoke-interface {v6}, Lcom/android/launcher3/folder/FolderIcon$a;->pS()I

    move-result v6

    if-ge v14, v6, :cond_6

    const/high16 v6, 0x3f000000    # 0.5f

    goto :goto_3

    :cond_6
    const/4 v6, 0x0

    :goto_3
    mul-float v10, v10, v9

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/16 v11, 0x190

    .line 357
    new-instance v12, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v9, 0x40000000    # 2.0f

    invoke-direct {v12, v9}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    new-instance v13, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v13, v9}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    const/16 v16, 0x0

    const/16 v18, 0x0

    move-object/from16 v3, p2

    move v9, v10

    move/from16 v19, v14

    move-object/from16 v14, p6

    move/from16 v15, v16

    move-object/from16 v16, v18

    invoke-virtual/range {v2 .. v16}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;Landroid/graphics/Rect;FFFFFILandroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;Ljava/lang/Runnable;ILandroid/view/View;)V

    .line 362
    iget-object v2, v0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/folder/Folder;->d(Lcom/android/launcher3/bb;)V

    if-nez v17, :cond_7

    .line 364
    iget-object v2, v0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    move/from16 v11, v19

    const/4 v3, 0x1

    invoke-virtual {v2, v11, v3}, Lcom/android/launcher3/folder/h;->b(IZ)V

    goto :goto_4

    :cond_7
    move/from16 v11, v19

    .line 366
    :goto_4
    new-instance v2, Lcom/android/launcher3/folder/FolderIcon$3;

    invoke-direct {v2, v0, v11, v1}, Lcom/android/launcher3/folder/FolderIcon$3;-><init>(Lcom/android/launcher3/folder/FolderIcon;ILcom/android/launcher3/bb;)V

    const-wide/16 v3, 0x190

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/launcher3/folder/FolderIcon;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_5

    .line 374
    :cond_8
    invoke-virtual/range {p0 .. p1}, Lcom/android/launcher3/folder/FolderIcon;->g(Lcom/android/launcher3/bb;)V

    :goto_5
    return-void
.end method

.method private a(Lcom/android/launcher3/folder/PreviewImageView;)V
    .locals 1

    .line 707
    invoke-virtual {p1, p0}, Lcom/android/launcher3/folder/PreviewImageView;->M(Landroid/view/View;)V

    .line 708
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    if-eqz v0, :cond_0

    .line 709
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->getPivotXForIconAnimation()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/PreviewImageView;->setPivotX(F)V

    .line 710
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->getPivotYForIconAnimation()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/PreviewImageView;->setPivotY(F)V

    .line 711
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->bringToFront()V

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/folder/FolderIcon;)Lcom/android/launcher3/folder/h;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    return-object p0
.end method

.method private f(II[I)F
    .locals 2

    .line 426
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    .line 427
    invoke-interface {v1}, Lcom/android/launcher3/folder/FolderIcon$a;->pS()I

    move-result v1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    .line 426
    invoke-virtual {v0, p1, p2, v1}, Lcom/android/launcher3/folder/h;->a(IILcom/android/launcher3/folder/g;)Lcom/android/launcher3/folder/g;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    .line 429
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    iget p2, p1, Lcom/android/launcher3/folder/g;->abl:F

    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qA()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p2, v0

    iput p2, p1, Lcom/android/launcher3/folder/g;->abl:F

    .line 430
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    iget p2, p1, Lcom/android/launcher3/folder/g;->abm:F

    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qB()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p2, v0

    iput p2, p1, Lcom/android/launcher3/folder/g;->abm:F

    .line 432
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/h;->qS()F

    move-result p1

    .line 433
    iget-object p2, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    iget p2, p2, Lcom/android/launcher3/folder/g;->scale:F

    mul-float p2, p2, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p2, p1

    .line 434
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    iget p1, p1, Lcom/android/launcher3/folder/g;->abl:F

    add-float/2addr p1, p2

    .line 435
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    iget v0, v0, Lcom/android/launcher3/folder/g;->abm:F

    add-float/2addr v0, p2

    .line 437
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x0

    aput p1, p3, p2

    .line 438
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x1

    aput p1, p3, p2

    .line 439
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zn:Lcom/android/launcher3/folder/g;

    iget p1, p1, Lcom/android/launcher3/folder/g;->scale:F

    return p1
.end method

.method private f(Lcom/android/launcher3/aa;)Z
    .locals 3

    .line 216
    iget v0, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    if-eq v0, v1, :cond_0

    const/4 v2, 0x6

    if-ne v0, v2, :cond_1

    .line 217
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    .line 220
    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->isFull()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Yy:Lcom/android/launcher3/q;

    if-eq p1, v0, :cond_1

    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->isOpen()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private i(ZZ)V
    .locals 1

    if-eqz p2, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    xor-int/2addr p1, p2

    if-eqz p1, :cond_1

    .line 409
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->isShown()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 410
    new-array p1, p1, [F

    const/4 p2, 0x0

    aput v0, p1, p2

    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderIcon;->d([F)Landroid/animation/Animator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    goto :goto_1

    .line 412
    :cond_1
    iput v0, p0, Lcom/android/launcher3/folder/FolderIcon;->rH:F

    .line 413
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->invalidate()V

    :goto_1
    return-void
.end method

.method private init()V
    .locals 2

    .line 149
    new-instance v0, Lcom/android/launcher3/h;

    invoke-direct {v0, p0}, Lcom/android/launcher3/h;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->rw:Lcom/android/launcher3/h;

    .line 150
    new-instance v0, Lcom/android/launcher3/bd;

    new-instance v1, Lcom/android/launcher3/bc;

    invoke-direct {v1, p0}, Lcom/android/launcher3/bc;-><init>(Landroid/view/View;)V

    invoke-direct {v0, v1, p0}, Lcom/android/launcher3/bd;-><init>(Lcom/android/launcher3/bd$a;Landroid/view/View;)V

    iput-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ry:Lcom/android/launcher3/bd;

    .line 151
    new-instance v0, Lcom/android/launcher3/folder/e;

    invoke-direct {v0}, Lcom/android/launcher3/folder/e;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    .line 155
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/launcher3/folder/FolderIcon;->rz:F

    .line 156
    new-instance v0, Lcom/android/launcher3/folder/h;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/h;-><init>(Lcom/android/launcher3/folder/FolderIcon;)V

    iput-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    return-void
.end method

.method private setFolder(Lcom/android/launcher3/folder/Folder;)V
    .locals 1

    .line 210
    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    .line 211
    new-instance p1, Lcom/android/launcher3/folder/c;

    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    iget-object v0, v0, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    invoke-direct {p1, v0}, Lcom/android/launcher3/folder/c;-><init>(Lcom/android/launcher3/y;)V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZB:Lcom/android/launcher3/folder/c;

    .line 212
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/h;->aL(Z)V

    return-void
.end method


# virtual methods
.method public J(Landroid/view/View;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/h;->J(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/android/launcher3/bb;I)V
    .locals 2

    .line 583
    iget-object p2, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    invoke-virtual {p2}, Ldef/gu;->hd()Z

    move-result p2

    .line 584
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jf()Lcom/android/launcher3/popup/a;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/launcher3/popup/a;->p(Lcom/android/launcher3/aa;)Ldef/gs;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/gu;->b(Ldef/gs;)V

    .line 585
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    invoke-virtual {p1}, Ldef/gu;->hd()Z

    move-result p1

    .line 586
    invoke-direct {p0, p2, p1}, Lcom/android/launcher3/folder/FolderIcon;->i(ZZ)V

    .line 587
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->invalidate()V

    .line 588
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->requestLayout()V

    return-void
.end method

.method public a(Lcom/android/launcher3/bb;Landroid/view/View;Lcom/android/launcher3/bb;Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;FLjava/lang/Runnable;)V
    .locals 7

    .line 269
    invoke-virtual {p0, p2}, Lcom/android/launcher3/folder/FolderIcon;->J(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    .line 270
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderIcon;->g(Lcom/android/launcher3/bb;)V

    .line 273
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    const/4 p2, 0x0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/android/launcher3/folder/h;->b(ZLjava/lang/Runnable;)Lcom/android/launcher3/folder/d;

    move-result-object p1

    .line 274
    invoke-virtual {p1}, Lcom/android/launcher3/folder/d;->start()V

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p3

    move-object v2, p4

    move-object v3, p5

    move v4, p6

    move-object v6, p7

    .line 277
    invoke-direct/range {v0 .. v6}, Lcom/android/launcher3/folder/FolderIcon;->a(Lcom/android/launcher3/bb;Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;FILjava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/CharSequence;)V
    .locals 4

    .line 603
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/BubbleTextView;->setText(Ljava/lang/CharSequence;)V

    .line 604
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->folder_name_format:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderIcon;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public aK(Z)V
    .locals 4

    .line 649
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/folder/PreviewImageView;->aB(Landroid/content/Context;)Lcom/android/launcher3/folder/PreviewImageView;

    move-result-object v0

    .line 650
    invoke-virtual {v0}, Lcom/android/launcher3/folder/PreviewImageView;->qP()V

    .line 651
    invoke-direct {p0, v0}, Lcom/android/launcher3/folder/FolderIcon;->a(Lcom/android/launcher3/folder/PreviewImageView;)V

    .line 653
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->qn()V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 655
    invoke-static {v0, v1, v1, v1}, Lcom/android/launcher3/ac;->a(Landroid/view/View;FFF)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 656
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$k;->config_folderExpandDuration:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 657
    new-instance v2, Lcom/android/launcher3/folder/FolderIcon$4;

    invoke-direct {v2, p0, v0}, Lcom/android/launcher3/folder/FolderIcon$4;-><init>(Lcom/android/launcher3/folder/FolderIcon;Lcom/android/launcher3/folder/PreviewImageView;)V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 665
    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    if-nez p1, :cond_0

    .line 667
    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->end()V

    :cond_0
    return-void
.end method

.method public b(Lcom/android/launcher3/bb;)V
    .locals 3

    .line 593
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    invoke-virtual {v0}, Ldef/gu;->hd()Z

    move-result v0

    .line 594
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    iget-object v2, p0, Lcom/android/launcher3/folder/FolderIcon;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jf()Lcom/android/launcher3/popup/a;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/android/launcher3/popup/a;->p(Lcom/android/launcher3/aa;)Ldef/gs;

    move-result-object p1

    invoke-virtual {v1, p1}, Ldef/gu;->c(Ldef/gs;)V

    .line 595
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    invoke-virtual {p1}, Ldef/gu;->hd()Z

    move-result p1

    .line 596
    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/folder/FolderIcon;->i(ZZ)V

    .line 597
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->invalidate()V

    .line 598
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->requestLayout()V

    return-void
.end method

.method public bg(I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/android/launcher3/BubbleTextView;",
            ">;"
        }
    .end annotation

    .line 548
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZB:Lcom/android/launcher3/folder/c;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/Folder;->getInfo()Lcom/android/launcher3/q;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/c;->b(Lcom/android/launcher3/q;)V

    .line 550
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 551
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/folder/Folder;->bf(I)Ljava/util/List;

    move-result-object v1

    .line 552
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 554
    iget-object v4, p0, Lcom/android/launcher3/folder/FolderIcon;->ZB:Lcom/android/launcher3/folder/c;

    invoke-virtual {v4, p1, v3}, Lcom/android/launcher3/folder/c;->K(II)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 555
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 558
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x9

    if-ne v4, v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method public bh(I)V
    .locals 1

    .line 716
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/h;->bh(I)V

    return-void
.end method

.method public cancelLongPress()V
    .locals 1

    .line 638
    invoke-super {p0}, Landroid/widget/FrameLayout;->cancelLongPress()V

    .line 639
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->cancelLongPress()V

    return-void
.end method

.method public varargs d([F)Landroid/animation/Animator;
    .locals 1

    .line 418
    sget-object v0, Lcom/android/launcher3/folder/FolderIcon;->rL:Landroid/util/Property;

    invoke-static {p0, v0, p1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    return-object p1
.end method

.method public d(Lcom/android/launcher3/bb;Z)V
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/bb;Z)V

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 462
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 464
    iget-boolean v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZA:Z

    if-nez v0, :cond_0

    return-void

    .line 468
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/h;->qQ()V

    .line 470
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qK()Z

    move-result v0

    if-nez v0, :cond_1

    .line 471
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/f;->drawBackground(Landroid/graphics/Canvas;)V

    .line 474
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    if-nez v0, :cond_2

    return-void

    .line 477
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->getItemCount()I

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/android/launcher3/folder/FolderIcon;->mAnimating:Z

    if-nez v0, :cond_3

    return-void

    .line 483
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 486
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getHeight()I

    move-result v0

    int-to-float v5, v0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    move-object v1, p1

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I

    move-result v0

    goto :goto_0

    .line 489
    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 490
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    invoke-interface {v1}, Lcom/android/launcher3/folder/FolderIcon$a;->pT()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 491
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/f;->qI()Landroid/graphics/Path;

    move-result-object v1

    sget-object v2, Landroid/graphics/Region$Op;->INTERSECT:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    .line 495
    :cond_5
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/folder/h;->draw(Landroid/graphics/Canvas;)V

    .line 497
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    invoke-interface {v1}, Lcom/android/launcher3/folder/FolderIcon$a;->pT()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 498
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/folder/f;->j(Landroid/graphics/Canvas;)V

    .line 500
    :cond_6
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 502
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    invoke-interface {v0}, Lcom/android/launcher3/folder/FolderIcon$a;->pT()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qK()Z

    move-result v0

    if-nez v0, :cond_7

    .line 503
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/f;->h(Landroid/graphics/Canvas;)V

    .line 506
    :cond_7
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderIcon;->g(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public e(Lcom/android/launcher3/bb;Z)V
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/q;->c(Lcom/android/launcher3/bb;Z)V

    return-void
.end method

.method public e(Lcom/android/launcher3/m$a;)V
    .locals 8

    .line 380
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    instance-of v0, v0, Lcom/android/launcher3/e;

    if-eqz v0, :cond_0

    .line 382
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v0, Lcom/android/launcher3/e;

    invoke-virtual {v0}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v0

    :goto_0
    move-object v2, v0

    goto :goto_1

    .line 383
    :cond_0
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    instance-of v0, v0, Lcom/android/launcher3/dragndrop/a;

    if-eqz v0, :cond_1

    .line 385
    new-instance v0, Lcom/android/launcher3/bb;

    iget-object v1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v1, Lcom/android/launcher3/bb;

    invoke-direct {v0, v1}, Lcom/android/launcher3/bb;-><init>(Lcom/android/launcher3/bb;)V

    goto :goto_0

    .line 387
    :cond_1
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    check-cast v0, Lcom/android/launcher3/bb;

    goto :goto_0

    .line 389
    :goto_1
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->qg()V

    .line 390
    iget-object v3, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Yy:Lcom/android/launcher3/q;

    iget-object v0, v0, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    iget-object v7, p1, Lcom/android/launcher3/m$a;->wp:Ljava/lang/Runnable;

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/android/launcher3/folder/FolderIcon;->a(Lcom/android/launcher3/bb;Lcom/android/launcher3/dragndrop/DragView;Landroid/graphics/Rect;FILjava/lang/Runnable;)V

    return-void
.end method

.method public g(Landroid/graphics/Canvas;)V
    .locals 9

    .line 510
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    invoke-virtual {v0}, Ldef/gu;->hd()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/android/launcher3/folder/FolderIcon;->rH:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    .line 511
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qy()I

    move-result v0

    .line 512
    iget-object v2, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qz()I

    move-result v2

    .line 513
    iget-object v3, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    iget v3, v3, Lcom/android/launcher3/folder/f;->aaH:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    iget v4, v4, Lcom/android/launcher3/folder/f;->mScale:F

    mul-float v3, v3, v4

    float-to-int v3, v3

    .line 514
    iget-object v4, p0, Lcom/android/launcher3/folder/FolderIcon;->ZE:Landroid/graphics/Rect;

    add-int v5, v0, v3

    add-int/2addr v3, v2

    invoke-virtual {v4, v0, v2, v5, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 517
    iget v0, p0, Lcom/android/launcher3/folder/FolderIcon;->rH:F

    iget-object v2, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v2}, Lcom/android/launcher3/folder/f;->qE()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 518
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->rJ:Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/android/launcher3/folder/FolderIcon;->ZE:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/android/launcher3/folder/FolderIcon;->ZE:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Point;->set(II)V

    .line 519
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/graphics/IconPalette;->getFolderBadgePalette(Landroid/content/res/Resources;)Lcom/android/launcher3/graphics/IconPalette;

    move-result-object v4

    .line 520
    iget-object v2, p0, Lcom/android/launcher3/folder/FolderIcon;->rF:Ldef/gt;

    iget-object v5, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    iget-object v6, p0, Lcom/android/launcher3/folder/FolderIcon;->ZE:Landroid/graphics/Rect;

    iget-object v8, p0, Lcom/android/launcher3/folder/FolderIcon;->rJ:Landroid/graphics/Point;

    move-object v3, p1

    invoke-virtual/range {v2 .. v8}, Ldef/gt;->a(Landroid/graphics/Canvas;Lcom/android/launcher3/graphics/IconPalette;Ldef/gs;Landroid/graphics/Rect;FLandroid/graphics/Point;)V

    :cond_2
    return-void
.end method

.method public g(Lcom/android/launcher3/bb;)V
    .locals 1

    const/4 v0, 0x1

    .line 228
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/folder/FolderIcon;->d(Lcom/android/launcher3/bb;Z)V

    return-void
.end method

.method public g(Lcom/android/launcher3/aa;)Z
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/android/launcher3/folder/FolderIcon;->f(Lcom/android/launcher3/aa;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getFolder()Lcom/android/launcher3/folder/Folder;
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    return-object v0
.end method

.method public getFolderBackground()Lcom/android/launcher3/folder/f;
    .locals 1

    .line 453
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    return-object v0
.end method

.method public getLayoutRule()Lcom/android/launcher3/folder/FolderIcon$a;
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZC:Lcom/android/launcher3/folder/FolderIcon$a;

    return-object v0
.end method

.method public getPreviewItemManager()Lcom/android/launcher3/folder/h;
    .locals 1

    .line 457
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    return-object v0
.end method

.method public getPreviewItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/launcher3/BubbleTextView;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 541
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderIcon;->bg(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getTextVisible()Z
    .locals 1

    .line 534
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v0}, Lcom/android/launcher3/BubbleTextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public h(Lcom/android/launcher3/aa;)V
    .locals 4

    .line 240
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/Folder;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0, p1}, Lcom/android/launcher3/folder/FolderIcon;->f(Lcom/android/launcher3/aa;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 241
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 242
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    .line 244
    iget-object v2, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    iget v3, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v0, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    invoke-virtual {v2, v1, v3, v0}, Lcom/android/launcher3/folder/f;->b(Lcom/android/launcher3/CellLayout;II)V

    .line 245
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZF:Lcom/android/launcher3/a;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZH:Lcom/android/launcher3/aq;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    .line 246
    instance-of v0, p1, Lcom/android/launcher3/e;

    if-nez v0, :cond_1

    instance-of v0, p1, Lcom/android/launcher3/bb;

    if-nez v0, :cond_1

    instance-of p1, p1, Lcom/android/launcher3/widget/a;

    if-eqz p1, :cond_2

    .line 250
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZF:Lcom/android/launcher3/a;

    const-wide/16 v0, 0x320

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/a;->o(J)V

    :cond_2
    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method public hI()V
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f;->qL()V

    .line 288
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZF:Lcom/android/launcher3/a;

    invoke-virtual {v0}, Lcom/android/launcher3/a;->gF()V

    return-void
.end method

.method public hd()Z
    .locals 1

    .line 422
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    invoke-virtual {v0}, Ldef/gu;->hd()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public i(Ljava/lang/Runnable;)V
    .locals 2

    .line 282
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/android/launcher3/folder/h;->b(ZLjava/lang/Runnable;)Lcom/android/launcher3/folder/d;

    move-result-object p1

    .line 283
    invoke-virtual {p1}, Lcom/android/launcher3/folder/d;->start()V

    return-void
.end method

.method public iw()V
    .locals 0

    return-void
.end method

.method public onItemsChanged(Z)V
    .locals 1

    .line 572
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/h;->aL(Z)V

    .line 573
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->invalidate()V

    .line 574
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->requestLayout()V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 1

    const/4 v0, 0x1

    .line 201
    sput-boolean v0, Lcom/android/launcher3/folder/FolderIcon;->Zt:Z

    .line 202
    invoke-super {p0}, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    return-object v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 611
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 614
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->ry:Lcom/android/launcher3/bd;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/bd;->l(Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 615
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    const/4 p1, 0x1

    return p1

    .line 619
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 628
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/android/launcher3/folder/FolderIcon;->rz:F

    invoke-static {p0, v1, p1, v2}, Lcom/android/launcher3/bf;->pointInView(Landroid/view/View;FFF)Z

    move-result p1

    if-nez p1, :cond_1

    .line 629
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 625
    :pswitch_1
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 621
    :pswitch_2
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->hO()V

    :cond_1
    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public qn()V
    .locals 5

    .line 672
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    .line 673
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Yy:Lcom/android/launcher3/q;

    iget-wide v0, v0, Lcom/android/launcher3/q;->tH:J

    const-wide/16 v2, -0x65

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 674
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 675
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hu()V

    :cond_0
    return-void
.end method

.method public qo()V
    .locals 6

    .line 680
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    const/4 v1, 0x0

    .line 682
    iput-boolean v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tW:Z

    .line 683
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->Yy:Lcom/android/launcher3/q;

    iget-wide v1, v1, Lcom/android/launcher3/q;->tH:J

    const-wide/16 v3, -0x65

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    .line 684
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    .line 685
    iget v2, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v0, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    invoke-virtual {v1, v2, v0}, Lcom/android/launcher3/CellLayout;->setFolderLeaveBehindCell(II)V

    :cond_0
    return-void
.end method

.method public qp()V
    .locals 3

    .line 690
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->qo()V

    .line 693
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/folder/PreviewImageView;->aB(Landroid/content/Context;)Lcom/android/launcher3/folder/PreviewImageView;

    move-result-object v0

    .line 694
    invoke-direct {p0, v0}, Lcom/android/launcher3/folder/FolderIcon;->a(Lcom/android/launcher3/folder/PreviewImageView;)V

    const/4 v1, 0x4

    .line 695
    invoke-virtual {p0, v1}, Lcom/android/launcher3/folder/FolderIcon;->setVisibility(I)V

    const/high16 v1, 0x3fc00000    # 1.5f

    const/4 v2, 0x0

    .line 697
    invoke-static {v0, v2, v1, v1}, Lcom/android/launcher3/ac;->a(Landroid/view/View;FFF)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 698
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$k;->config_folderExpandDuration:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 699
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public qq()V
    .locals 2

    .line 720
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/f;->aA(Landroid/content/Context;)V

    return-void
.end method

.method public removeListeners()V
    .locals 2

    .line 643
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Yy:Lcom/android/launcher3/q;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/q$a;)V

    .line 644
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->Yy:Lcom/android/launcher3/q;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderIcon;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/q$a;)V

    return-void
.end method

.method public setBackgroundVisible(Z)V
    .locals 0

    .line 448
    iput-boolean p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZA:Z

    .line 449
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderIcon;->invalidate()V

    return-void
.end method

.method public setBadgeInfo(Ldef/gu;)V
    .locals 2

    .line 394
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    invoke-virtual {v0}, Ldef/gu;->hd()Z

    move-result v0

    invoke-virtual {p1}, Ldef/gu;->hd()Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/folder/FolderIcon;->i(ZZ)V

    .line 395
    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->ZG:Ldef/gu;

    return-void
.end method

.method public setFolderBackground(Lcom/android/launcher3/folder/f;)V
    .locals 0

    .line 443
    iput-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    .line 444
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zz:Lcom/android/launcher3/folder/f;

    invoke-virtual {p1, p0}, Lcom/android/launcher3/folder/f;->L(Landroid/view/View;)V

    return-void
.end method

.method public setTextVisible(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 527
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setVisibility(I)V

    goto :goto_0

    .line 529
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderIcon;->Zy:Lcom/android/launcher3/BubbleTextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/android/launcher3/BubbleTextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 567
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderIcon;->ZD:Lcom/android/launcher3/folder/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/folder/h;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
