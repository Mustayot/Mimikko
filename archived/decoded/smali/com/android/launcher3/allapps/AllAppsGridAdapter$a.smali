.class Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;
.super Ljava/lang/Object;
.source "AllAppsGridAdapter.java"

# interfaces
.implements Ldef/gr$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/AllAppsGridAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/gr$a<",
        "Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;",
        ">;"
    }
.end annotation


# static fields
.field private static final OW:F = 100.0f

.field private static final OX:F = -100.0f

.field private static final OY:F = 0.55f

.field private static final OZ:F = 580.0f

.field private static final Pa:F = 900.0f

.field private static final Pb:F = 50.0f


# instance fields
.field final synthetic OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;


# direct methods
.method private constructor <init>(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V
    .locals 0

    .line 412
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/allapps/AllAppsGridAdapter;Lcom/android/launcher3/allapps/AllAppsGridAdapter$1;)V
    .locals 0

    .line 412
    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;-><init>(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V

    return-void
.end method

.method private a(Landroid/support/animation/SpringAnimation;II)V
    .locals 3

    add-int/lit8 v0, p2, 0x1

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    .line 466
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-static {v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->c(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)I

    move-result v1

    invoke-direct {p0, p3, v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->y(II)F

    move-result p3

    add-float/2addr v0, p3

    const/high16 p3, -0x3d380000    # -100.0f

    mul-float p3, p3, v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    int-to-float p2, p2

    const/high16 v1, 0x42480000    # 50.0f

    mul-float p2, p2, v1

    const/high16 v1, 0x44610000    # 900.0f

    sub-float p2, v1, p2

    const/high16 v2, 0x44110000    # 580.0f

    .line 471
    invoke-static {p2, v2, v1}, Lcom/android/launcher3/bf;->b(FFF)F

    move-result p2

    .line 476
    invoke-virtual {p1, p3}, Landroid/support/animation/SpringAnimation;->setMinValue(F)Landroid/support/animation/DynamicAnimation;

    move-result-object p1

    check-cast p1, Landroid/support/animation/SpringAnimation;

    .line 477
    invoke-virtual {p1, v0}, Landroid/support/animation/SpringAnimation;->setMaxValue(F)Landroid/support/animation/DynamicAnimation;

    move-result-object p1

    check-cast p1, Landroid/support/animation/SpringAnimation;

    .line 478
    invoke-virtual {p1}, Landroid/support/animation/SpringAnimation;->getSpring()Landroid/support/animation/SpringForce;

    move-result-object p1

    .line 479
    invoke-virtual {p1, p2}, Landroid/support/animation/SpringForce;->setStiffness(F)Landroid/support/animation/SpringForce;

    move-result-object p1

    const p2, 0x3f0ccccd    # 0.55f

    .line 480
    invoke-virtual {p1, p2}, Landroid/support/animation/SpringForce;->setDampingRatio(F)Landroid/support/animation/SpringForce;

    return-void
.end method

.method private d(III)I
    .locals 1

    if-ge p1, p2, :cond_0

    return p1

    :cond_0
    if-nez p2, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    :goto_0
    sub-int/2addr p3, p2

    add-int/2addr p1, p3

    sub-int/2addr p1, v0

    return p1
.end method

.method private y(II)F
    .locals 3

    .line 513
    div-int/lit8 v0, p2, 0x2

    int-to-float v0, v0

    int-to-float p1, p1

    sub-float v1, p1, v0

    .line 514
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-int v1, v1

    .line 516
    rem-int/lit8 p2, p2, 0x2

    const/4 v2, 0x1

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    add-int/lit8 v1, v1, -0x1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-lez v1, :cond_3

    if-ne v1, v2, :cond_2

    const p2, 0x3e4ccccd    # 0.2f

    add-float/2addr p1, p2

    goto :goto_2

    :cond_2
    const p2, 0x3dcccccd    # 0.1f

    add-float/2addr p1, p2

    :goto_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    :cond_3
    return p1
.end method


# virtual methods
.method public a(Landroid/support/animation/SpringAnimation;)V
    .locals 2

    .line 456
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-static {v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->c(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->a(Landroid/support/animation/SpringAnimation;II)V

    return-void
.end method

.method public a(Landroid/support/animation/SpringAnimation;Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)V
    .locals 3

    .line 438
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-static {v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->c(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-static {v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->b(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)Lcom/android/launcher3/allapps/e;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/allapps/e;->kW()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 439
    invoke-virtual {p2}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->getAdapterPosition()I

    move-result p2

    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    .line 440
    invoke-static {v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->c(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)I

    move-result v1

    .line 439
    invoke-direct {p0, p2, v0, v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->d(III)I

    move-result p2

    .line 442
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-static {v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->c(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)I

    move-result v0

    rem-int v0, p2, v0

    .line 443
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-static {v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->c(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)I

    move-result v1

    div-int/2addr p2, v1

    .line 445
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-static {v1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->b(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)Lcom/android/launcher3/allapps/e;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/allapps/e;->og()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 446
    div-int/lit8 v2, v1, 0x2

    if-le p2, v2, :cond_0

    sub-int/2addr v1, p2

    .line 448
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result p2

    .line 451
    :cond_0
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->a(Landroid/support/animation/SpringAnimation;II)V

    return-void
.end method

.method public bridge synthetic a(Landroid/support/animation/SpringAnimation;Ljava/lang/Object;)V
    .locals 0

    .line 412
    check-cast p2, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->a(Landroid/support/animation/SpringAnimation;Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)V

    return-void
.end method

.method public e(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)Landroid/support/animation/SpringAnimation;
    .locals 2

    .line 429
    iget-object p1, p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;->itemView:Landroid/view/View;

    sget-object v0, Landroid/support/animation/DynamicAnimation;->TRANSLATION_Y:Landroid/support/animation/DynamicAnimation$ViewProperty;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Ldef/gr;->a(Landroid/view/View;Landroid/support/animation/FloatPropertyCompat;F)Landroid/support/animation/SpringAnimation;

    move-result-object p1

    return-object p1
.end method

.method public synthetic q(Ljava/lang/Object;)Landroid/support/animation/SpringAnimation;
    .locals 0

    .line 412
    check-cast p1, Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$a;->e(Lcom/android/launcher3/allapps/AllAppsGridAdapter$d;)Landroid/support/animation/SpringAnimation;

    move-result-object p1

    return-object p1
.end method
