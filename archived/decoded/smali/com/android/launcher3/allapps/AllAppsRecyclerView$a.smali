.class Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;
.super Ljava/lang/Object;
.source "AllAppsRecyclerView.java"

# interfaces
.implements Lcom/android/launcher3/touch/SwipeDetector$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/AllAppsRecyclerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# static fields
.field private static final Pm:F = 5000.0f

.field private static final Pn:F = 0.07f


# instance fields
.field final synthetic Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

.field private Po:Z

.field private Pp:F

.field private Pq:Z

.field private Pr:I


# direct methods
.method private constructor <init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)V
    .locals 0

    .line 542
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 550
    iput p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pp:F

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;Lcom/android/launcher3/allapps/AllAppsRecyclerView$1;)V
    .locals 0

    .line 542
    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;-><init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)V

    return-void
.end method

.method private I(F)F
    .locals 1

    .line 629
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getHeight()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/launcher3/touch/a;->i(FI)I

    move-result p1

    int-to-float p1, p1

    return p1
.end method

.method private aE(Z)V
    .locals 6

    .line 603
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getContentTranslationY()F

    move-result v0

    const/4 v1, 0x0

    .line 604
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    if-eqz p1, :cond_0

    .line 607
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->I(F)F

    move-result p1

    div-float/2addr v0, p1

    const p1, 0x459c4000    # 5000.0f

    mul-float v0, v0, p1

    .line 610
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-static {p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->c(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Ldef/gr;

    move-result-object p1

    const/4 v2, -0x1

    neg-float v0, v0

    invoke-virtual {p1, v1, v2, v0}, Ldef/gr;->a(FIF)V

    .line 613
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    sget-object v0, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->Pk:Landroid/util/Property;

    const/4 v2, 0x1

    new-array v2, v2, [F

    aput v1, v2, v3

    invoke-static {p1, v0, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 v4, 0x64

    .line 615
    invoke-virtual {p1, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 616
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    .line 618
    :cond_1
    iput-boolean v3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Po:Z

    .line 619
    iput v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pp:F

    .line 620
    iput v3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pr:I

    .line 621
    iput-boolean v3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pq:Z

    return-void
.end method


# virtual methods
.method public aD(Z)V
    .locals 0

    return-void
.end method

.method public b(FZ)V
    .locals 0

    .line 599
    iget-boolean p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Po:Z

    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->aE(Z)V

    return-void
.end method

.method public j(FF)Z
    .locals 6

    const/4 p2, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x1

    cmpl-float v2, p1, p2

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    .line 563
    iget-boolean v3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pq:Z

    if-nez v3, :cond_2

    .line 564
    iget-object v3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v3}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->getCurrentScrollY()I

    move-result v3

    iput v3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pr:I

    .line 565
    iput-boolean v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pq:Z

    goto :goto_1

    .line 568
    :cond_1
    iput-boolean v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pq:Z

    .line 575
    :cond_2
    :goto_1
    iget-boolean v3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Po:Z

    .line 576
    iget-object v4, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-static {v4}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->d(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Lcom/android/launcher3/views/RecyclerViewFastScroller;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->tv()Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    .line 577
    invoke-virtual {v4, v1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->canScrollVertically(I)Z

    move-result v4

    if-nez v4, :cond_3

    cmpg-float v4, p1, p2

    if-ltz v4, :cond_5

    :cond_3
    iget-object v4, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    const/4 v5, -0x1

    .line 578
    invoke-virtual {v4, v5}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->canScrollVertically(I)Z

    move-result v4

    if-nez v4, :cond_4

    if-eqz v2, :cond_4

    iget v2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pr:I

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :cond_5
    :goto_2
    iput-boolean v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Po:Z

    if-eqz v3, :cond_6

    .line 580
    iget-boolean v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Po:Z

    if-nez v1, :cond_6

    .line 583
    invoke-direct {p0, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->aE(Z)V

    goto :goto_3

    .line 584
    :cond_6
    iget-boolean v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Po:Z

    if-eqz v0, :cond_8

    .line 585
    iget v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pp:F

    invoke-static {v0, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p2

    if-nez p2, :cond_7

    .line 588
    iput p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pp:F

    .line 590
    :cond_7
    iget p2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pp:F

    sub-float/2addr p1, p2

    .line 591
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->I(F)F

    move-result p1

    invoke-virtual {p2, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->setContentTranslationY(F)V

    .line 594
    :cond_8
    :goto_3
    iget-boolean p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Po:Z

    return p1
.end method

.method public lQ()Z
    .locals 1

    .line 625
    iget-boolean v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->Po:Z

    return v0
.end method
