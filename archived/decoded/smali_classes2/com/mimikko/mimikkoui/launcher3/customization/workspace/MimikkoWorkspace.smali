.class public Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;
.super Lcom/android/launcher3/Workspace;
.source "MimikkoWorkspace.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;


# static fields
.field private static final TAG:Ljava/lang/String; = "MimikkoWorkspace"

.field public static final ctS:J = 0x3e8L

.field public static final ctT:J = -0x3e9L


# instance fields
.field private ctU:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

.field private ctV:Z

.field private ctW:F

.field private ctX:F

.field private ctY:Z

.field private ctZ:Ldef/bae;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/Workspace;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctV:Z

    const/4 v1, 0x0

    .line 59
    iput v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    .line 61
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctY:Z

    .line 67
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->c(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 68
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    invoke-direct {p2, p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctU:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 72
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/Workspace;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 57
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctV:Z

    const/4 v0, 0x0

    .line 59
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    .line 61
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctY:Z

    .line 73
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->c(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 74
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    invoke-direct {p2, p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctU:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    return-void
.end method

.method private C(Landroid/view/MotionEvent;)F
    .locals 4
    .param p1    # Landroid/view/MotionEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 311
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float/2addr v1, v3

    .line 312
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    mul-float v1, v1, v1

    mul-float v0, v0, v0

    add-float/2addr v1, v0

    float-to-double v0, v1

    .line 313
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method private amr()Z
    .locals 7

    .line 346
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->GJ:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->GJ:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    if-gt v0, v2, :cond_3

    .line 347
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ah(I)Landroid/view/View;

    move-result-object v2

    .line 348
    instance-of v3, v2, Lcom/android/launcher3/CellLayout;

    if-nez v3, :cond_0

    goto :goto_1

    .line 351
    :cond_0
    check-cast v2, Lcom/android/launcher3/CellLayout;

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v2

    const-wide/16 v4, -0x3e9

    cmp-long v6, v2, v4

    if-nez v6, :cond_1

    return v1

    :cond_1
    const-wide/16 v4, 0x3e8

    cmp-long v6, v2, v4

    if-nez v6, :cond_2

    .line 355
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    invoke-virtual {v0}, Ldef/bae;->amI()Z

    move-result v0

    return v0

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v3
.end method

.method private amt()V
    .locals 5

    .line 423
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getServicePage()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 425
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    const-wide/16 v3, -0x3e9

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 427
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getScrollX()I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->am(I)I

    move-result v4

    sub-int/2addr v3, v4

    .line 428
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->an(I)I

    move-result v4

    sub-int/2addr v3, v4

    add-int/lit8 v4, v2, 0x1

    .line 429
    invoke-virtual {p0, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->am(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->am(I)I

    move-result v2

    sub-int/2addr v4, v2

    int-to-float v2, v4

    int-to-float v3, v3

    sub-float v3, v2, v3

    div-float v2, v3, v2

    .line 433
    iget-boolean v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->mIsRtl:Z

    if-eqz v4, :cond_0

    .line 434
    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto :goto_0

    .line 436
    :cond_0
    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 438
    :goto_0
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 441
    :goto_1
    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctX:F

    invoke-static {v2, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    if-nez v4, :cond_2

    return-void

    :cond_2
    cmpl-float v1, v2, v1

    if-lez v1, :cond_3

    .line 444
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->nm()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x0

    .line 445
    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setVisibility(I)V

    .line 448
    :cond_3
    iput v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctX:F

    .line 450
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    if-eqz v0, :cond_4

    .line 451
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Gr:Lcom/android/launcher3/pageindicators/PageIndicator;

    invoke-virtual {v0, v3}, Lcom/android/launcher3/pageindicators/PageIndicator;->setTranslationX(F)V

    :cond_4
    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method private bs(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 362
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->aq(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 365
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->mV()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->amq()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->amr()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 366
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->bt(Landroid/view/View;)V

    goto :goto_0

    .line 368
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    if-eqz v0, :cond_2

    .line 369
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    invoke-virtual {v0, p1, p0}, Ldef/bae;->a(Landroid/view/View;Landroid/view/ViewGroup;)V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method private synthetic d(Lcom/android/launcher3/CellLayout;Z)V
    .locals 2

    .line 592
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v0, -0xc8

    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 593
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 594
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 595
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)Ljava/util/ArrayList;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static synthetic lambda$UMNPrJN9kmTKyGASu4cq77upqRU(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;Lcom/android/launcher3/CellLayout;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->d(Lcom/android/launcher3/CellLayout;Z)V

    return-void
.end method


# virtual methods
.method public a(JZI)Lcom/android/launcher3/CellLayout;
    .locals 8

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctU:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    move-object v3, p0

    move v4, p3

    move-wide v5, p1

    move v7, p4

    invoke-virtual/range {v0 .. v7}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->a(Lcom/android/launcher3/util/n;Ljava/util/ArrayList;Landroid/view/ViewGroup;ZJI)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    return-object p1
.end method

.method public a(ZJ)Lcom/android/launcher3/CellLayout;
    .locals 3

    .line 476
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    const-wide/16 v1, -0xc9

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_0

    .line 478
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 480
    :cond_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->a(ZJI)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    return-object p1
.end method

.method public a(ZJI)Lcom/android/launcher3/CellLayout;
    .locals 3

    .line 485
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p2, p3}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 486
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Screen id "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " already exists!"

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 491
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->fullscreen_widget:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 493
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 494
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 495
    invoke-virtual {v0, v2}, Lcom/android/launcher3/CellLayout;->setSoundEffectsEnabled(Z)V

    .line 498
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v1, p2, p3, v0}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 499
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v1, p4, p2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 500
    invoke-virtual {p0, p4, v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->b(ILandroid/view/View;Z)V

    return-object v0
.end method

.method protected a(IILjava/lang/Runnable;Z)V
    .locals 7

    const-string v0, "alpha"

    const/4 v1, 0x1

    .line 586
    new-array v2, v1, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-static {v0, v2}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    const-string v2, "backgroundAlpha"

    .line 587
    new-array v5, v1, [F

    aput v3, v5, v4

    invoke-static {v2, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    .line 589
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v5, -0xc8

    invoke-virtual {v3, v5, v6}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout;

    .line 591
    new-instance v5, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU;

    invoke-direct {v5, p0, v3, p4}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$MimikkoWorkspace$UMNPrJN9kmTKyGASu4cq77upqRU;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;Lcom/android/launcher3/CellLayout;Z)V

    iput-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kx:Ljava/lang/Runnable;

    const/4 p4, 0x2

    .line 602
    new-array p4, p4, [Landroid/animation/PropertyValuesHolder;

    aput-object v0, p4, v4

    aput-object v2, p4, v1

    invoke-static {v3, p4}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p4

    int-to-long v0, p2

    .line 603
    invoke-virtual {p4, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    int-to-long p1, p1

    .line 604
    invoke-virtual {p4, p1, p2}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 605
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$2;

    invoke-direct {p1, p0, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;Ljava/lang/Runnable;)V

    invoke-virtual {p4, p1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 616
    invoke-virtual {p4}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V
    .locals 0

    .line 325
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V

    return-void
.end method

.method public a(Ldef/azc;)V
    .locals 5

    .line 90
    invoke-virtual {p1}, Ldef/azc;->ami()Lcom/android/launcher3/CellLayout;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "MimikkoWorkspace"

    const-string v0, "in removeCellLayout cellLayout is null"

    .line 92
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 95
    :cond_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    const-string p1, "MimikkoWorkspace"

    const-string v0, "in removeCellLayout can not get screenId"

    .line 97
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 100
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getWorkspaceScreens()Lcom/android/launcher3/util/n;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 101
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getScreenOrder()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 102
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->removeView(Landroid/view/View;)V

    return-void
.end method

.method protected ak(I)V
    .locals 3

    .line 162
    invoke-super {p0, p1}, Lcom/android/launcher3/Workspace;->ak(I)V

    .line 163
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getCurrentPage()I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 164
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->ko()V

    .line 166
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    const-wide/16 v0, -0xc8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 168
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getCurrentPage()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ax(I)J

    move-result-wide v0

    .line 169
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object p1

    .line 170
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;

    if-eqz v0, :cond_1

    .line 171
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 172
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->b(Landroid/graphics/Point;)F

    move-result v1

    .line 173
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->amn()Z

    move-result p1

    .line 174
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v2, v0, p1, v1}, Ldef/azo;->a(Landroid/app/Activity;Landroid/graphics/Point;ZF)V

    :cond_1
    return-void
.end method

.method protected amq()Z
    .locals 2

    .line 336
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->KX:Lcom/android/launcher3/Workspace$State;

    sget-object v1, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected ams()V
    .locals 1

    .line 384
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    invoke-virtual {v0}, Ldef/bae;->amG()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->setOvershootTension(F)V

    .line 385
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    invoke-virtual {v0}, Ldef/bae;->amH()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->setScreenSnapDuration(I)V

    return-void
.end method

.method protected amu()Z
    .locals 3

    .line 639
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    return v0
.end method

.method public amv()Z
    .locals 1

    .line 667
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ns()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctY:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected ao(I)Z
    .locals 1

    .line 659
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->nm()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ah(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getServicePage()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eq p1, v0, :cond_0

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

.method protected at(I)V
    .locals 3

    .line 181
    invoke-super {p0, p1}, Lcom/android/launcher3/Workspace;->at(I)V

    const-string v0, "Workspace"

    .line 182
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "preFlingSnapPage notifyPageSwitched preNextPage="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", getNextPage="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getNextPage()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 182
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getNextPage()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 185
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->kn()V

    :cond_0
    return-void
.end method

.method public b(ILandroid/view/View;Z)V
    .locals 2

    .line 107
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->lG()Lcom/android/launcher3/PagedView$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    .line 108
    iput-boolean v1, v0, Lcom/android/launcher3/PagedView$LayoutParams;->GV:Z

    .line 109
    iput-boolean p3, v0, Lcom/android/launcher3/PagedView$LayoutParams;->GW:Z

    .line 110
    invoke-super {p0, p2, p1, v0}, Lcom/android/launcher3/Workspace;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method protected bt(Landroid/view/View;)V
    .locals 4

    .line 375
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    .line 376
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v1, v2

    .line 378
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getMeasuredWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float/2addr v0, v3

    .line 379
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v2

    sub-float/2addr v0, v3

    div-float/2addr v0, v1

    .line 380
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    invoke-virtual {v1, v0, p1}, Ldef/bae;->a(FLandroid/view/View;)V

    return-void
.end method

.method protected c(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 78
    new-instance p2, Ldef/bae;

    invoke-direct {p2, p1}, Ldef/bae;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    .line 79
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ams()V

    return-void
.end method

.method public ci(J)Lcom/android/launcher3/CellLayout;
    .locals 3

    .line 457
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 458
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Screen id "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " already exists!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 461
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->workspace_screen:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    .line 463
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hp()V

    .line 464
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hs()V

    .line 465
    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->ht()V

    .line 467
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v1, p1, p2, v0}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 468
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 469
    invoke-virtual {p0, v2, v0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->b(ILandroid/view/View;Z)V

    return-object v0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 140
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getScrollX()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Ldef/ayt;->b(Landroid/view/MotionEvent;I)V

    .line 141
    invoke-super {p0, p1}, Lcom/android/launcher3/Workspace;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    .locals 0

    .line 341
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->bs(Landroid/view/View;)V

    .line 342
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/launcher3/Workspace;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result p1

    return p1
.end method

.method public f(JI)Lcom/android/launcher3/CellLayout;
    .locals 4

    const-string v0, "MimikkoWorkspace"

    .line 514
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " insertNewWorkspaceScreenOnEdit screenId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " , index = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    if-nez v0, :cond_1

    .line 520
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->workspace_screen_edit:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;

    .line 522
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->mJ()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->EDIT_ADD_EMPTY:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;->EDIT_ADD_SERVANT:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;

    :goto_0
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->setState(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$State;)V

    .line 524
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->setWorkSpaceEditClickListener(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout$a;)V

    .line 545
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->setSoundEffectsEnabled(Z)V

    .line 546
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->hp()V

    .line 547
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->hs()V

    .line 549
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    iget v1, v1, Lcom/android/launcher3/k;->vm:I

    .line 550
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v3

    iget v3, v3, Lcom/android/launcher3/k;->vn:I

    .line 551
    invoke-virtual {v0, v1, v2, v1, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoCellLayout;->setPadding(IIII)V

    .line 553
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    invoke-virtual {v1, p1, p2, v0}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 554
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p3, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 555
    invoke-virtual {p0, v0, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->addView(Landroid/view/View;I)V

    return-object v0

    .line 516
    :cond_1
    new-instance p3, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Screen id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " already exists!"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public getCurrentPageScreenId()J
    .locals 2

    .line 229
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getCurrentPage()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->lQ(I)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    .line 230
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentX()F
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Le:Lcom/android/launcher3/util/ai;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ai;->tn()F

    move-result v0

    return v0
.end method

.method public getLauncher()Lcom/android/launcher3/Launcher;
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    return-object v0
.end method

.method public getOnLongClickListener()Landroid/view/View$OnLongClickListener;
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    return-object v0
.end method

.method protected getServantPage()Lcom/android/launcher3/CellLayout;
    .locals 3

    .line 644
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    return-object v0
.end method

.method protected getServicePage()Lcom/android/launcher3/CellLayout;
    .locals 3

    .line 649
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, -0x3e9

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout;

    return-object v0
.end method

.method public getWorkspacePresenter()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctU:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    return-object v0
.end method

.method public getWorkspaceScreens()Lcom/android/launcher3/util/n;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/launcher3/util/n<",
            "Lcom/android/launcher3/CellLayout;",
            ">;"
        }
    .end annotation

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    return-object v0
.end method

.method public hk()V
    .locals 0

    .line 331
    invoke-super {p0}, Lcom/android/launcher3/Workspace;->hk()V

    return-void
.end method

.method public isRtl()Z
    .locals 1

    .line 201
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->mIsRtl:Z

    return v0
.end method

.method public kq()V
    .locals 1

    .line 128
    invoke-super {p0}, Lcom/android/launcher3/Workspace;->kq()V

    .line 129
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ayt;->alE()V

    return-void
.end method

.method public kr()V
    .locals 1

    .line 134
    invoke-super {p0}, Lcom/android/launcher3/Workspace;->kr()V

    .line 135
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ayt;->alF()V

    return-void
.end method

.method public lQ(I)Lcom/android/launcher3/CellLayout;
    .locals 0

    .line 206
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout;

    return-object p1
.end method

.method protected lZ()Z
    .locals 2

    .line 390
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    invoke-virtual {v0}, Ldef/bae;->amG()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public mN()V
    .locals 3

    .line 507
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, -0xc8

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    if-nez v0, :cond_0

    .line 508
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getChildCount()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->f(JI)Lcom/android/launcher3/CellLayout;

    :cond_0
    return-void
.end method

.method public mQ()V
    .locals 5

    .line 562
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 566
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kv:Lcom/android/launcher3/util/n;

    const-wide/16 v1, -0xc8

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 568
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 569
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getNextPage()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x96

    const/4 v4, 0x1

    if-ne v1, v0, :cond_1

    .line 570
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getNextPage()I

    move-result v0

    sub-int/2addr v0, v4

    const/16 v1, 0x190

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->u(II)V

    .line 571
    invoke-virtual {p0, v1, v3, v2, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->a(IILjava/lang/Runnable;Z)V

    goto :goto_0

    .line 574
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getNextPage()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->u(II)V

    .line 575
    invoke-virtual {p0, v1, v3, v2, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->a(IILjava/lang/Runnable;Z)V

    :goto_0
    return-void

    :cond_2
    return-void
.end method

.method public mT()J
    .locals 4

    .line 621
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jG()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 626
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "generate_new_screen_id"

    invoke-static {v0, v1}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "value"

    .line 628
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 630
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->e(JI)Lcom/android/launcher3/CellLayout;

    .line 633
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kw:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    return-wide v0
.end method

.method protected ma()V
    .locals 1

    .line 395
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->amr()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->amq()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 398
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    invoke-virtual {v0}, Ldef/bae;->amG()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->setOvershootTension(F)V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 396
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->setOvershootTension(F)V

    :goto_1
    return-void
.end method

.method public nn()Z
    .locals 1

    .line 672
    invoke-super {p0}, Lcom/android/launcher3/Workspace;->nn()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->amv()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 235
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctV:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 239
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getNextPage()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ax(I)J

    move-result-wide v0

    .line 240
    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Gj:I

    if-nez v2, :cond_2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    .line 242
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 253
    :pswitch_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v3, :cond_2

    .line 254
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->C(Landroid/view/MotionEvent;)F

    move-result v0

    .line 255
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 256
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->mTouchSlop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    return v2

    .line 265
    :pswitch_1
    iput v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    goto :goto_0

    .line 245
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v3, :cond_2

    .line 246
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->C(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    .line 247
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Gc:Z

    .line 269
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Lcom/android/launcher3/Workspace;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onResume()V
    .locals 1

    .line 404
    invoke-super {p0}, Lcom/android/launcher3/Workspace;->onResume()V

    .line 405
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctZ:Ldef/bae;

    invoke-virtual {v0}, Ldef/bae;->amJ()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 406
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ams()V

    :cond_0
    return-void
.end method

.method protected onScrollChanged(IIII)V
    .locals 0

    .line 412
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/launcher3/Workspace;->onScrollChanged(IIII)V

    .line 413
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->amt()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 279
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 290
    :pswitch_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 291
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->C(Landroid/view/MotionEvent;)F

    move-result v0

    .line 292
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    div-float/2addr v0, v1

    .line 294
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ns()Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x40200000    # 2.5f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    .line 295
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v3}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    goto :goto_0

    .line 296
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->amq()Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, 0x3f333333    # 0.7f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->nH()Z

    move-result v0

    if-nez v0, :cond_2

    .line 297
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v3}, Lcom/android/launcher3/Launcher;->ad(Z)V

    goto :goto_0

    .line 304
    :pswitch_1
    iput v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    goto :goto_0

    .line 282
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 283
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->C(Landroid/view/MotionEvent;)F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctW:F

    .line 284
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Gc:Z

    .line 307
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Lcom/android/launcher3/Workspace;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public scrollTo(II)V
    .locals 1

    .line 121
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/Workspace;->scrollTo(II)V

    .line 123
    invoke-static {}, Ldef/ayt;->alD()Ldef/ayt;

    move-result-object p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getScrollX()I

    move-result p2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getScrollY()I

    move-result v0

    invoke-virtual {p1, p2, v0}, Ldef/ayt;->bw(II)V

    return-void
.end method

.method public setNeedFreeTouch(Z)V
    .locals 0

    .line 216
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctV:Z

    return-void
.end method

.method public setOverviewModeAllDrag(Z)V
    .locals 0

    .line 663
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->ctY:Z

    return-void
.end method

.method public setStateWithoutAnimation(Lcom/android/launcher3/Workspace$State;)V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->KX:Lcom/android/launcher3/Workspace$State;

    .line 148
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->KX:Lcom/android/launcher3/Workspace$State;

    .line 149
    iget-boolean v0, v0, Lcom/android/launcher3/Workspace$State;->shouldUpdateWidget:Z

    if-nez v0, :cond_0

    iget-boolean p1, p1, Lcom/android/launcher3/Workspace$State;->shouldUpdateWidget:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 152
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->nt()V

    if-eqz p1, :cond_1

    .line 155
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->kf()V

    :cond_1
    return-void
.end method

.method protected w(Landroid/view/View;)Z
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-wide/16 v0, -0xc8

    .line 654
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->u(J)Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
