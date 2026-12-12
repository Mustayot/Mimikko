.class public Lcom/android/launcher3/folder/FolderPagedView;
.super Lcom/android/launcher3/PagedView;
.source "FolderPagedView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FolderPagedView"

.field private static final ZR:Z = true

.field private static final ZS:I = 0x1e

.field private static final ZT:F = 0.9f

.field private static final ZU:F = 0.07f

.field private static final ZV:[I

.field private static final tj:I = 0xe6


# instance fields
.field private Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

.field private final Vr:Ldef/ha;

.field private final ZN:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private ZP:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field final ZW:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/view/View;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final ZX:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private final ZY:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private ZZ:I

.field private aaa:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private aab:Lcom/android/launcher3/p$a;

.field private final mInflater:Landroid/view/LayoutInflater;

.field public final mIsRtl:Z

.field private wQ:Lcom/android/launcher3/folder/Folder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    .line 69
    new-array v0, v0, [I

    sput-object v0, Lcom/android/launcher3/folder/FolderPagedView;->ZV:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 97
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/PagedView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 76
    new-instance p2, Landroid/util/ArrayMap;

    invoke-direct {p2}, Landroid/util/ArrayMap;-><init>()V

    iput-object p2, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZW:Landroid/util/ArrayMap;

    .line 98
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    const/4 p2, 0x3

    .line 99
    iput p2, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZX:I

    .line 100
    iput p2, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZY:I

    .line 102
    iget p2, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZX:I

    iget v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZY:I

    mul-int p2, p2, v0

    iput p2, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    .line 104
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->mInflater:Landroid/view/LayoutInflater;

    .line 106
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->mIsRtl:Z

    const/4 p1, 0x1

    .line 107
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->setImportantForAccessibility(I)V

    .line 109
    new-instance p1, Ldef/ha;

    invoke-direct {p1, p0}, Ldef/ha;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->Vr:Ldef/ha;

    return-void
.end method

.method public static a(IIIIII[I)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt p0, p5, :cond_0

    move p2, p3

    move p5, p4

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p5, p2

    move p2, p1

    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_9

    mul-int p1, p2, p5

    if-ge p1, p0, :cond_4

    if-le p2, p5, :cond_1

    if-ne p5, p4, :cond_2

    :cond_1
    if-ge p2, p3, :cond_2

    add-int/lit8 p1, p2, 0x1

    move v2, p1

    goto :goto_1

    :cond_2
    if-ge p5, p4, :cond_3

    add-int/lit8 p1, p5, 0x1

    move v2, p2

    goto :goto_2

    :cond_3
    move v2, p2

    :goto_1
    move p1, p5

    :goto_2
    if-nez p1, :cond_7

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 p1, p5, -0x1

    mul-int v2, p1, p2

    if-lt v2, p0, :cond_5

    if-lt p5, p2, :cond_5

    .line 151
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    move v2, p2

    goto :goto_4

    :cond_5
    add-int/lit8 p1, p2, -0x1

    mul-int v2, p1, p5

    if-lt v2, p0, :cond_6

    .line 153
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    move v2, p1

    goto :goto_3

    :cond_6
    move v2, p2

    :goto_3
    move p1, p5

    :cond_7
    :goto_4
    if-ne v2, p2, :cond_8

    if-ne p1, p5, :cond_8

    const/4 p2, 0x1

    goto :goto_5

    :cond_8
    const/4 p2, 0x0

    :goto_5
    move p5, p1

    move p1, p2

    move p2, v2

    goto :goto_0

    .line 158
    :cond_9
    aput p2, p6, v0

    .line 159
    aput p5, p6, v1

    return-void
.end method

.method private a(Ljava/util/ArrayList;IZ)V
    .locals 24
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "RtlHardcoded"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;IZ)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 328
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    .line 329
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderPagedView;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 330
    invoke-virtual {v0, v4}, Lcom/android/launcher3/folder/FolderPagedView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/CellLayout;

    .line 331
    invoke-virtual {v5}, Lcom/android/launcher3/CellLayout;->removeAllViews()V

    .line 332
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 334
    :cond_0
    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->setupContentDimensions(I)V

    .line 336
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 342
    new-instance v4, Lcom/android/launcher3/folder/c;

    .line 343
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderPagedView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v5

    iget-object v5, v5, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    invoke-direct {v4, v5}, Lcom/android/launcher3/folder/c;-><init>(Lcom/android/launcher3/y;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1
    if-ge v6, v1, :cond_8

    .line 346
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-le v10, v6, :cond_1

    move-object/from16 v10, p1

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/View;

    goto :goto_2

    :cond_1
    move-object/from16 v10, p1

    const/4 v11, 0x0

    :goto_2
    if-eqz v7, :cond_2

    .line 347
    iget v12, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    if-lt v8, v12, :cond_4

    .line 349
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 350
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/CellLayout;

    goto :goto_3

    .line 352
    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderPagedView;->qs()Lcom/android/launcher3/CellLayout;

    move-result-object v7

    :goto_3
    const/4 v8, 0x0

    :cond_4
    if-eqz v11, :cond_7

    .line 358
    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    move-object v15, v12

    check-cast v15, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 359
    iget v12, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    rem-int v12, v8, v12

    .line 360
    iget v13, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    div-int v13, v8, v13

    .line 361
    invoke-virtual {v11}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/launcher3/aa;

    .line 362
    iget v5, v14, Lcom/android/launcher3/aa;->tN:I

    if-ne v5, v12, :cond_5

    iget v5, v14, Lcom/android/launcher3/aa;->tO:I

    if-ne v5, v13, :cond_5

    iget v5, v14, Lcom/android/launcher3/aa;->zh:I

    if-eq v5, v9, :cond_6

    .line 363
    :cond_5
    iput v12, v14, Lcom/android/launcher3/aa;->tN:I

    .line 364
    iput v13, v14, Lcom/android/launcher3/aa;->tO:I

    .line 365
    iput v9, v14, Lcom/android/launcher3/aa;->zh:I

    if-eqz p3, :cond_6

    .line 367
    iget-object v12, v0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object v12, v12, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v12}, Lcom/android/launcher3/Launcher;->jz()Lcom/android/launcher3/model/j;

    move-result-object v16

    iget-object v12, v0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object v12, v12, Lcom/android/launcher3/folder/Folder;->Yy:Lcom/android/launcher3/q;

    iget-wide v12, v12, Lcom/android/launcher3/q;->id:J

    const-wide/16 v20, 0x0

    iget v3, v14, Lcom/android/launcher3/aa;->tN:I

    iget v1, v14, Lcom/android/launcher3/aa;->tO:I

    move-object/from16 v17, v14

    move-wide/from16 v18, v12

    move/from16 v22, v3

    move/from16 v23, v1

    invoke-virtual/range {v16 .. v23}, Lcom/android/launcher3/model/j;->b(Lcom/android/launcher3/aa;JJII)V

    .line 371
    :cond_6
    iget v1, v14, Lcom/android/launcher3/aa;->tN:I

    iput v1, v15, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 372
    iget v1, v14, Lcom/android/launcher3/aa;->tO:I

    iput v1, v15, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    const/4 v1, -0x1

    .line 373
    iget-object v3, v0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object v3, v3, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    .line 374
    invoke-virtual {v3, v14}, Lcom/android/launcher3/Launcher;->d(Lcom/android/launcher3/aa;)I

    move-result v3

    const/16 v17, 0x1

    move-object v12, v7

    move-object v13, v11

    move v14, v1

    move-object v1, v15

    move v15, v3

    move-object/from16 v16, v1

    .line 373
    invoke-virtual/range {v12 .. v17}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IILcom/android/launcher3/CellLayout$LayoutParams;Z)Z

    .line 376
    invoke-virtual {v4, v9}, Lcom/android/launcher3/folder/c;->bi(I)Z

    move-result v1

    if-eqz v1, :cond_7

    instance-of v1, v11, Lcom/android/launcher3/BubbleTextView;

    if-eqz v1, :cond_7

    .line 377
    check-cast v11, Lcom/android/launcher3/BubbleTextView;

    invoke-virtual {v11}, Lcom/android/launcher3/BubbleTextView;->hf()V

    :cond_7
    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v6, v6, 0x1

    move/from16 v1, p2

    goto/16 :goto_1

    :cond_8
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 387
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 388
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->removeView(Landroid/view/View;)V

    const/4 v1, 0x1

    goto :goto_4

    :cond_9
    if-eqz v1, :cond_a

    const/4 v1, 0x0

    .line 392
    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->setCurrentPage(I)V

    goto :goto_5

    :cond_a
    const/4 v1, 0x0

    .line 395
    :goto_5
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result v2

    if-le v2, v3, :cond_b

    const/4 v2, 0x1

    goto :goto_6

    :cond_b
    const/4 v2, 0x0

    :goto_6
    invoke-virtual {v0, v2}, Lcom/android/launcher3/folder/FolderPagedView;->setEnableOverscroll(Z)V

    .line 398
    iget-object v2, v0, Lcom/android/launcher3/folder/FolderPagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result v4

    if-le v4, v3, :cond_c

    goto :goto_7

    :cond_c
    const/16 v1, 0x8

    :goto_7
    invoke-virtual {v2, v1}, Lcom/android/launcher3/pageindicators/PageIndicator;->setVisibility(I)V

    .line 400
    iget-object v1, v0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object v1, v1, Lcom/android/launcher3/folder/Folder;->YB:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result v2

    if-le v2, v3, :cond_e

    iget-boolean v2, v0, Lcom/android/launcher3/folder/FolderPagedView;->mIsRtl:Z

    if-eqz v2, :cond_d

    const/4 v3, 0x5

    goto :goto_8

    :cond_d
    const/4 v3, 0x3

    :cond_e
    :goto_8
    invoke-virtual {v1, v3}, Lcom/android/launcher3/ExtendedEditText;->setGravity(I)V

    return-void
.end method

.method private qs()Lcom/android/launcher3/CellLayout;
    .locals 4

    .line 276
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 277
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->mInflater:Landroid/view/LayoutInflater;

    sget v2, Lcom/android/launcher3/ba$m;->folder_page:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    .line 278
    iget v2, v0, Lcom/android/launcher3/k;->vJ:I

    iget v0, v0, Lcom/android/launcher3/k;->vK:I

    invoke-virtual {v1, v2, v0}, Lcom/android/launcher3/CellLayout;->setCellDimensions(II)V

    .line 279
    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setMotionEventSplittingEnabled(Z)V

    const/4 v0, 0x1

    .line 280
    invoke-virtual {v1, v0}, Lcom/android/launcher3/CellLayout;->setInvertIfRtl(Z)V

    .line 281
    iget v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    iget v2, p0, Lcom/android/launcher3/folder/FolderPagedView;->aaa:I

    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/CellLayout;->setGridSize(II)V

    .line 283
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->lG()Lcom/android/launcher3/PagedView$LayoutParams;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/launcher3/folder/FolderPagedView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method


# virtual methods
.method public K(Landroid/view/View;)V
    .locals 2

    .line 301
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 302
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/launcher3/CellLayout;->removeView(Landroid/view/View;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public L(II)I
    .locals 8

    .line 428
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getNextPage()I

    move-result v0

    .line 429
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v7

    .line 430
    sget-object v6, Lcom/android/launcher3/folder/FolderPagedView;->ZV:[I

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v1, v7

    move v2, p1

    move v3, p2

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/CellLayout;->b(IIII[I)[I

    .line 431
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->qc()Z

    move-result p1

    const/4 p2, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 432
    sget-object p1, Lcom/android/launcher3/folder/FolderPagedView;->ZV:[I

    invoke-virtual {v7}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v2

    sget-object v3, Lcom/android/launcher3/folder/FolderPagedView;->ZV:[I

    aget v3, v3, v1

    sub-int/2addr v2, v3

    sub-int/2addr v2, p2

    aput v2, p1, v1

    .line 434
    :cond_0
    iget p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZZ:I

    sub-int/2addr p1, p2

    iget v2, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    mul-int v0, v0, v2

    sget-object v2, Lcom/android/launcher3/folder/FolderPagedView;->ZV:[I

    aget p2, v2, p2

    iget v2, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    mul-int p2, p2, v2

    add-int/2addr v0, p2

    sget-object p2, Lcom/android/launcher3/folder/FolderPagedView;->ZV:[I

    aget p2, p2, v1

    add-int/2addr v0, p2

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method public M(II)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 584
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderPagedView;->qu()V

    .line 589
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/folder/FolderPagedView;->getNextPage()I

    move-result v3

    .line 591
    iget v4, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    div-int v4, v2, v4

    .line 592
    iget v5, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    rem-int v5, v2, v5

    if-eq v4, v3, :cond_0

    const-string v4, "FolderPagedView"

    const-string v6, "Cannot animate when the target cell is invisible"

    .line 595
    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    :cond_0
    iget v4, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    rem-int v4, v1, v4

    .line 598
    iget v6, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    div-int v6, v1, v6

    if-ne v2, v1, :cond_1

    return-void

    :cond_1
    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-le v2, v1, :cond_3

    if-ge v6, v3, :cond_2

    .line 615
    iget v2, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    mul-int v7, v3, v2

    const/4 v4, 0x0

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    :goto_0
    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    if-le v6, v3, :cond_4

    add-int/lit8 v2, v3, 0x1

    .line 633
    iget v4, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    mul-int v2, v2, v4

    sub-int/2addr v2, v9

    .line 636
    iget v4, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    sub-int/2addr v4, v9

    goto :goto_1

    :cond_4
    const/4 v1, -0x1

    const/4 v2, -0x1

    :goto_1
    move v7, v2

    const/4 v2, -0x1

    :goto_2
    if-eq v1, v7, :cond_9

    add-int v6, v1, v2

    .line 648
    iget v10, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    div-int v10, v6, v10

    .line 649
    iget v11, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    rem-int v11, v6, v11

    .line 650
    iget v12, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    rem-int v12, v11, v12

    .line 651
    iget v13, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    div-int/2addr v11, v13

    .line 653
    invoke-virtual {v0, v10}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v13

    .line 654
    invoke-virtual {v13, v12, v11}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v11

    if-eqz v11, :cond_8

    if-eq v3, v10, :cond_5

    .line 657
    invoke-virtual {v13, v11}, Lcom/android/launcher3/CellLayout;->removeView(Landroid/view/View;)V

    .line 658
    invoke-virtual {v11}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/launcher3/bb;

    invoke-virtual {v0, v11, v10, v1}, Lcom/android/launcher3/folder/FolderPagedView;->a(Landroid/view/View;Lcom/android/launcher3/bb;I)V

    goto :goto_6

    .line 662
    :cond_5
    invoke-virtual {v11}, Landroid/view/View;->getTranslationX()F

    move-result v10

    .line 664
    new-instance v12, Lcom/android/launcher3/folder/FolderPagedView$1;

    invoke-direct {v12, v0, v11, v10, v1}, Lcom/android/launcher3/folder/FolderPagedView$1;-><init>(Lcom/android/launcher3/folder/FolderPagedView;Landroid/view/View;FI)V

    .line 674
    invoke-virtual {v11}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    if-lez v2, :cond_6

    const/4 v10, 0x1

    goto :goto_3

    :cond_6
    const/4 v10, 0x0

    :goto_3
    iget-boolean v13, v0, Lcom/android/launcher3/folder/FolderPagedView;->mIsRtl:Z

    xor-int/2addr v10, v13

    if-eqz v10, :cond_7

    .line 675
    invoke-virtual {v11}, Landroid/view/View;->getWidth()I

    move-result v10

    neg-int v10, v10

    :goto_4
    int-to-float v10, v10

    goto :goto_5

    :cond_7
    invoke-virtual {v11}, Landroid/view/View;->getWidth()I

    move-result v10

    goto :goto_4

    :goto_5
    invoke-virtual {v1, v10}, Landroid/view/ViewPropertyAnimator;->translationXBy(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v13, 0xe6

    .line 676
    invoke-virtual {v1, v13, v14}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v13, 0x0

    .line 677
    invoke-virtual {v1, v13, v14}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 678
    invoke-virtual {v1, v12}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    .line 679
    iget-object v1, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZW:Landroid/util/ArrayMap;

    invoke-virtual {v1, v11, v12}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_6
    move v1, v6

    goto :goto_2

    :cond_9
    sub-int v1, v5, v4

    mul-int v1, v1, v2

    if-gtz v1, :cond_a

    return-void

    .line 690
    :cond_a
    invoke-virtual {v0, v3}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v1

    const/high16 v3, 0x41f00000    # 30.0f

    :goto_7
    if-eq v4, v5, :cond_d

    add-int v6, v4, v2

    .line 693
    iget v7, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    rem-int v7, v6, v7

    iget v9, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    div-int v9, v6, v9

    invoke-virtual {v1, v7, v9}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_b

    .line 695
    invoke-virtual {v10}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/aa;

    iget v9, v7, Lcom/android/launcher3/aa;->zh:I

    sub-int/2addr v9, v2

    iput v9, v7, Lcom/android/launcher3/aa;->zh:I

    .line 697
    :cond_b
    iget v7, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    rem-int v11, v4, v7

    iget v7, v0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    div-int v12, v4, v7

    const/16 v13, 0xe6

    const/4 v15, 0x1

    const/16 v16, 0x1

    move-object v9, v1

    move v14, v8

    invoke-virtual/range {v9 .. v16}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IIIIZZ)Z

    move-result v4

    if-eqz v4, :cond_c

    int-to-float v4, v8

    add-float/2addr v4, v3

    float-to-int v4, v4

    const v7, 0x3f666666    # 0.9f

    mul-float v3, v3, v7

    move v8, v4

    :cond_c
    move v4, v6

    goto :goto_7

    :cond_d
    return-void
.end method

.method public a(Landroid/view/View;Lcom/android/launcher3/bb;I)V
    .locals 8

    .line 233
    iget v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    rem-int v0, p3, v0

    .line 234
    iget v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    div-int v1, p3, v1

    .line 236
    iput p3, p2, Lcom/android/launcher3/bb;->zh:I

    .line 237
    iget p3, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    rem-int p3, v0, p3

    iput p3, p2, Lcom/android/launcher3/bb;->tN:I

    .line 238
    iget p3, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    div-int/2addr v0, p3

    iput v0, p2, Lcom/android/launcher3/bb;->tO:I

    .line 240
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    move-object v6, p3

    check-cast v6, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 241
    iget p3, p2, Lcom/android/launcher3/bb;->tN:I

    iput p3, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 242
    iget p3, p2, Lcom/android/launcher3/bb;->tO:I

    iput p3, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    .line 243
    invoke-virtual {p0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v4, -0x1

    .line 245
    iget-object p3, p0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    iget-object p3, p3, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    .line 246
    invoke-virtual {p3, p2}, Lcom/android/launcher3/Launcher;->d(Lcom/android/launcher3/aa;)I

    move-result v5

    const/4 v7, 0x1

    move-object v3, p1

    .line 245
    invoke-virtual/range {v2 .. v7}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IILcom/android/launcher3/CellLayout$LayoutParams;Z)Z

    :cond_0
    return-void
.end method

.method public a(Ljava/util/ArrayList;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;I)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 323
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/folder/FolderPagedView;->a(Ljava/util/ArrayList;IZ)V

    return-void
.end method

.method public synthetic ah(I)Landroid/view/View;
    .locals 0

    .line 54
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    return-object p1
.end method

.method protected ak(I)V
    .locals 0

    .line 502
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->ak(I)V

    .line 503
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    if-eqz p1, :cond_0

    .line 504
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->qk()V

    :cond_0
    return-void
.end method

.method public b(Lcom/android/launcher3/bb;I)Landroid/view/View;
    .locals 1

    .line 222
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->h(Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object v0

    .line 223
    invoke-virtual {p0, p2}, Lcom/android/launcher3/folder/FolderPagedView;->bj(I)V

    .line 224
    invoke-virtual {p0, v0, p1, p2}, Lcom/android/launcher3/folder/FolderPagedView;->a(Landroid/view/View;Lcom/android/launcher3/bb;I)V

    return-object v0
.end method

.method public bj(I)V
    .locals 3

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v1}, Lcom/android/launcher3/folder/Folder;->getItemsInReadingOrder()Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 205
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {p1, v2, v1}, Lcom/android/launcher3/bf;->c(III)I

    move-result p1

    const/4 v1, 0x0

    .line 206
    invoke-virtual {v0, p1, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 207
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-direct {p0, v0, p1, v2}, Lcom/android/launcher3/folder/FolderPagedView;->a(Ljava/util/ArrayList;IZ)V

    return-void
.end method

.method public bk(I)Lcom/android/launcher3/CellLayout;
    .locals 0

    .line 268
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    return-object p1
.end method

.method public bl(I)V
    .locals 7

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 512
    :goto_0
    iget-boolean v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->mIsRtl:Z

    xor-int/2addr p1, v0

    if-eqz p1, :cond_1

    const p1, -0x4270a3d7    # -0.07f

    goto :goto_1

    :cond_1
    const p1, 0x3d8f5c29    # 0.07f

    .line 514
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 515
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getNextPage()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->am(I)I

    move-result v0

    add-int/2addr v0, p1

    .line 516
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getScrollX()I

    move-result p1

    sub-int v4, v0, p1

    if-eqz v4, :cond_2

    .line 518
    iget-object p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->FR:Lcom/android/launcher3/ak;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ak;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 519
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->FR:Lcom/android/launcher3/ak;

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getScrollX()I

    move-result v2

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1f4

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/ak;->startScroll(IIIII)V

    .line 520
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->invalidate()V

    :cond_2
    return-void
.end method

.method public bm(I)Z
    .locals 1

    .line 544
    iget v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    div-int/2addr p1, v0

    .line 545
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getNextPage()I

    move-result v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public bn(I)V
    .locals 4

    .line 560
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 562
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object p1

    .line 563
    invoke-virtual {p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_1

    .line 564
    invoke-virtual {p1, v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/BubbleTextView;

    .line 565
    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->hf()V

    .line 568
    invoke-virtual {v2}, Lcom/android/launcher3/BubbleTextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v3

    aget-object v3, v3, v1

    if-eqz v3, :cond_0

    .line 570
    invoke-virtual {v3, v2}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public c(Lcom/android/launcher3/Workspace$c;)Landroid/view/View;
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 472
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 473
    invoke-virtual {p0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v2

    const/4 v3, 0x0

    .line 474
    :goto_1
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v4

    if-ge v3, v4, :cond_2

    const/4 v4, 0x0

    .line 475
    :goto_2
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 476
    invoke-virtual {v2, v4, v3}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 477
    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/aa;

    invoke-interface {p1, v6, v5}, Lcom/android/launcher3/Workspace$c;->evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_0

    return-object v5

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->Vr:Ldef/ha;

    invoke-virtual {v0, p1}, Ldef/ha;->draw(Landroid/graphics/Canvas;)V

    .line 181
    invoke-super {p0, p1}, Lcom/android/launcher3/PagedView;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public getAccessibilityDescription()Ljava/lang/String;
    .locals 5

    .line 487
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->folder_opened:I

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    iget v3, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget v3, p0, Lcom/android/launcher3/folder/FolderPagedView;->aaa:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAllocatedContentSize()I
    .locals 1

    .line 577
    iget v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZZ:I

    return v0
.end method

.method protected getChildGap()I
    .locals 2

    .line 289
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getCurrentCellLayout()Lcom/android/launcher3/CellLayout;
    .locals 1

    .line 272
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getNextPage()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    return-object v0
.end method

.method public getDesiredHeight()I
    .locals 2

    .line 410
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 411
    invoke-virtual {p0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getDesiredHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingBottom()I

    move-result v1

    add-int/2addr v1, v0

    :cond_0
    return v1
.end method

.method public getDesiredWidth()I
    .locals 2

    .line 405
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 406
    invoke-virtual {p0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getDesiredWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingRight()I

    move-result v1

    add-int/2addr v1, v0

    :cond_0
    return v1
.end method

.method public getFirstItem()Landroid/view/View;
    .locals 3

    .line 443
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 446
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentCellLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    .line 447
    iget v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    const/4 v2, 0x0

    if-lez v1, :cond_1

    .line 448
    invoke-virtual {v0, v2, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->i(II)Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 450
    :cond_1
    invoke-virtual {v0, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getItemCount()I
    .locals 3

    .line 415
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 420
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v1

    iget v2, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    mul-int v0, v0, v2

    add-int/2addr v1, v0

    return v1
.end method

.method public getLastItem()Landroid/view/View;
    .locals 4

    .line 455
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 458
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentCellLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    .line 459
    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v1

    .line 460
    iget v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    if-lez v1, :cond_1

    .line 461
    iget v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    rem-int v1, v2, v1

    iget v3, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    div-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->i(II)Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 463
    :cond_1
    invoke-virtual {v0, v2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public h(Lcom/android/launcher3/bb;)Landroid/view/View;
    .locals 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InflateParams"
        }
    .end annotation

    .line 252
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->mInflater:Landroid/view/LayoutInflater;

    sget v1, Lcom/android/launcher3/ba$m;->folder_application:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/BubbleTextView;

    .line 254
    invoke-virtual {v0, p1}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/bb;)V

    .line 255
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BubbleTextView;->setHapticFeedbackEnabled(Z)V

    .line 256
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 257
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 258
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->Vr:Ldef/ha;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 259
    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->aab:Lcom/android/launcher3/p$a;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 261
    new-instance v1, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v2, p1, Lcom/android/launcher3/bb;->tN:I

    iget v3, p1, Lcom/android/launcher3/bb;->tO:I

    iget v4, p1, Lcom/android/launcher3/bb;->spanX:I

    iget p1, p1, Lcom/android/launcher3/bb;->spanY:I

    invoke-direct {v1, v2, v3, v4, p1}, Lcom/android/launcher3/CellLayout$LayoutParams;-><init>(IIII)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/BubbleTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public isFull()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public k(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/bb;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/bb;",
            ">;"
        }
    .end annotation

    .line 189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 190
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 192
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/bb;

    .line 196
    invoke-virtual {p0, v2}, Lcom/android/launcher3/folder/FolderPagedView;->h(Lcom/android/launcher3/bb;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 199
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v2, 0x0

    invoke-direct {p0, v0, p1, v2}, Lcom/android/launcher3/folder/FolderPagedView;->a(Ljava/util/ArrayList;IZ)V

    return-object v1
.end method

.method protected lC()V
    .locals 1

    .line 550
    invoke-super {p0}, Lcom/android/launcher3/PagedView;->lC()V

    .line 552
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentPage()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->bn(I)V

    .line 553
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentPage()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->bn(I)V

    return-void
.end method

.method protected onScrollChanged(IIII)V
    .locals 0

    .line 308
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/launcher3/PagedView;->onScrollChanged(IIII)V

    .line 309
    iget-object p2, p0, Lcom/android/launcher3/folder/FolderPagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    iget p3, p0, Lcom/android/launcher3/folder/FolderPagedView;->FQ:I

    invoke-virtual {p2, p1, p3}, Lcom/android/launcher3/pageindicators/PageIndicator;->setScroll(II)V

    return-void
.end method

.method public qr()I
    .locals 2

    .line 215
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getItemCount()I

    move-result v0

    .line 216
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->bj(I)V

    .line 217
    iget v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    div-int v1, v0, v1

    invoke-virtual {p0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->setCurrentPage(I)V

    return v0
.end method

.method public qt()V
    .locals 2

    .line 525
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getNextPage()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/launcher3/folder/FolderPagedView;->am(I)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 526
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getNextPage()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->ar(I)V

    :cond_0
    return-void
.end method

.method public qu()V
    .locals 3

    .line 534
    iget-object v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZW:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 535
    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZW:Landroid/util/ArrayMap;

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    .line 536
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 537
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 538
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public qv()I
    .locals 1

    .line 706
    iget v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    return v0
.end method

.method public setFixedSize(II)V
    .locals 2

    .line 293
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    sub-int/2addr p1, v0

    .line 294
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    sub-int/2addr p2, v0

    .line 295
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 296
    invoke-virtual {p0, v0}, Lcom/android/launcher3/folder/FolderPagedView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout;

    invoke-virtual {v1, p1, p2}, Lcom/android/launcher3/CellLayout;->setFixedSize(II)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setFocusOnFirstChild()V
    .locals 2

    .line 494
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getCurrentCellLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 496
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method public setFolder(Lcom/android/launcher3/folder/Folder;)V
    .locals 1

    .line 113
    iput-object p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->wQ:Lcom/android/launcher3/folder/Folder;

    .line 114
    new-instance v0, Lcom/android/launcher3/p$a;

    invoke-direct {v0, p1}, Lcom/android/launcher3/p$a;-><init>(Lcom/android/launcher3/folder/Folder;)V

    iput-object v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->aab:Lcom/android/launcher3/p$a;

    .line 115
    sget v0, Lcom/android/launcher3/ba$j;->folder_page_indicator:I

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/Folder;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/pageindicators/PageIndicator;

    iput-object v0, p0, Lcom/android/launcher3/folder/FolderPagedView;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    .line 116
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->u(Landroid/view/View;)V

    return-void
.end method

.method public setupContentDimensions(I)V
    .locals 7

    .line 166
    iput p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZZ:I

    .line 167
    iget v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    iget v2, p0, Lcom/android/launcher3/folder/FolderPagedView;->aaa:I

    iget v3, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZX:I

    iget v4, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZY:I

    iget v5, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZN:I

    sget-object v6, Lcom/android/launcher3/folder/FolderPagedView;->ZV:[I

    move v0, p1

    invoke-static/range {v0 .. v6}, Lcom/android/launcher3/folder/FolderPagedView;->a(IIIIII[I)V

    .line 169
    iget p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZX:I

    iput p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    .line 170
    iget p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZY:I

    iput p1, p0, Lcom/android/launcher3/folder/FolderPagedView;->aaa:I

    .line 173
    invoke-virtual {p0}, Lcom/android/launcher3/folder/FolderPagedView;->getPageCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_0

    .line 174
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/FolderPagedView;->bk(I)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    iget v1, p0, Lcom/android/launcher3/folder/FolderPagedView;->ZP:I

    iget v2, p0, Lcom/android/launcher3/folder/FolderPagedView;->aaa:I

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/CellLayout;->setGridSize(II)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method
