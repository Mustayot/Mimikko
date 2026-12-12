.class public Lcom/airbnb/lottie/h;
.super Landroid/graphics/drawable/Drawable;
.source "LottieDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Animatable;
.implements Landroid/graphics/drawable/Drawable$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/airbnb/lottie/h$a;,
        Lcom/airbnb/lottie/h$c;,
        Lcom/airbnb/lottie/h$b;
    }
.end annotation


# static fields
.field public static final INFINITE:I = -0x1

.field public static final RESTART:I = 0x1

.field public static final REVERSE:I = 0x2

.field private static final TAG:Ljava/lang/String; = "h"


# instance fields
.field private alpha:I

.field private eA:Lcom/airbnb/lottie/f;

.field private eF:Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final fc:Ldef/dk;

.field private final fe:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/airbnb/lottie/h$a;",
            ">;"
        }
    .end annotation
.end field

.field private final ff:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/airbnb/lottie/h$b;",
            ">;"
        }
    .end annotation
.end field

.field private fg:Ldef/ay;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private fh:Lcom/airbnb/lottie/d;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private fi:Ldef/ax;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field fj:Lcom/airbnb/lottie/c;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field fk:Lcom/airbnb/lottie/s;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private fl:Z

.field private fm:Lcom/airbnb/lottie/model/layer/b;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private fn:Z

.field private final matrix:Landroid/graphics/Matrix;

.field private scale:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 99
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 61
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/h;->matrix:Landroid/graphics/Matrix;

    .line 63
    new-instance v0, Ldef/dk;

    invoke-direct {v0}, Ldef/dk;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 64
    iput v0, p0, Lcom/airbnb/lottie/h;->scale:F

    .line 66
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/h;->fe:Ljava/util/Set;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    const/16 v0, 0xff

    .line 76
    iput v0, p0, Lcom/airbnb/lottie/h;->alpha:I

    .line 100
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    new-instance v1, Lcom/airbnb/lottie/h$1;

    invoke-direct {v1, p0}, Lcom/airbnb/lottie/h$1;-><init>(Lcom/airbnb/lottie/h;)V

    invoke-virtual {v0, v1}, Ldef/dk;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method private a(Landroid/graphics/Canvas;)F
    .locals 2
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 929
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 930
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iget-object v1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p1, v1

    .line 931
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method

.method static synthetic a(Lcom/airbnb/lottie/h;)Lcom/airbnb/lottie/model/layer/b;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    return-object p0
.end method

.method static synthetic b(Lcom/airbnb/lottie/h;)Ldef/dk;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    return-object p0
.end method

.method private bD()V
    .locals 3

    .line 712
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    return-void

    .line 715
    :cond_0
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getScale()F

    move-result v0

    .line 716
    iget-object v1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    float-to-int v1, v1

    iget-object v2, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    .line 717
    invoke-virtual {v2}, Lcom/airbnb/lottie/f;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v0

    float-to-int v0, v2

    const/4 v2, 0x0

    .line 716
    invoke-virtual {p0, v2, v2, v1, v0}, Lcom/airbnb/lottie/h;->setBounds(IIII)V

    return-void
.end method

.method private bE()Ldef/ay;
    .locals 5

    .line 845
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 850
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    invoke-direct {p0}, Lcom/airbnb/lottie/h;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldef/ay;->u(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 851
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    invoke-virtual {v0}, Ldef/ay;->aW()V

    .line 852
    iput-object v1, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    .line 855
    :cond_1
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    if-nez v0, :cond_2

    .line 856
    new-instance v0, Ldef/ay;

    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    iget-object v2, p0, Lcom/airbnb/lottie/h;->eF:Ljava/lang/String;

    iget-object v3, p0, Lcom/airbnb/lottie/h;->fh:Lcom/airbnb/lottie/d;

    iget-object v4, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    .line 857
    invoke-virtual {v4}, Lcom/airbnb/lottie/f;->bu()Ljava/util/Map;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Ldef/ay;-><init>(Landroid/graphics/drawable/Drawable$Callback;Ljava/lang/String;Lcom/airbnb/lottie/d;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    .line 860
    :cond_2
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    return-object v0
.end method

.method private bF()Ldef/ax;
    .locals 3

    .line 872
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 877
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fi:Ldef/ax;

    if-nez v0, :cond_1

    .line 878
    new-instance v0, Ldef/ax;

    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v1

    iget-object v2, p0, Lcom/airbnb/lottie/h;->fj:Lcom/airbnb/lottie/c;

    invoke-direct {v0, v1, v2}, Ldef/ax;-><init>(Landroid/graphics/drawable/Drawable$Callback;Lcom/airbnb/lottie/c;)V

    iput-object v0, p0, Lcom/airbnb/lottie/h;->fi:Ldef/ax;

    .line 881
    :cond_1
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fi:Ldef/ax;

    return-object v0
.end method

.method private bz()V
    .locals 4

    .line 242
    new-instance v0, Lcom/airbnb/lottie/model/layer/b;

    iget-object v1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    .line 243
    invoke-static {v1}, Ldef/cp;->e(Lcom/airbnb/lottie/f;)Lcom/airbnb/lottie/model/layer/Layer;

    move-result-object v1

    iget-object v2, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v2}, Lcom/airbnb/lottie/f;->bq()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/airbnb/lottie/model/layer/b;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;Ljava/util/List;Lcom/airbnb/lottie/f;)V

    iput-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    return-void
.end method

.method private getContext()Landroid/content/Context;
    .locals 3
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 885
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 890
    :cond_0
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_1

    .line 891
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0

    :cond_1
    return-object v1
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 1
    .param p2    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 825
    invoke-direct {p0}, Lcom/airbnb/lottie/h;->bE()Ldef/ay;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "LOTTIE"

    const-string p2, "Cannot update bitmap. Most likely the drawable is not added to a View which prevents Lottie from getting a Context."

    .line 827
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1

    .line 831
    :cond_0
    invoke-virtual {v0, p1, p2}, Ldef/ay;->a(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 832
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    return-object p1
.end method

.method public a(Ldef/be;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/be;",
            ")",
            "Ljava/util/List<",
            "Ldef/be;",
            ">;"
        }
    .end annotation

    .line 752
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    if-nez v0, :cond_0

    const-string p1, "LOTTIE"

    const-string v0, "Cannot resolve KeyPath. Composition is not set yet."

    .line 753
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 754
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 756
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 757
    iget-object v1, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    new-instance v2, Ldef/be;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/String;

    invoke-direct {v2, v4}, Ldef/be;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1, p1, v3, v0, v2}, Lcom/airbnb/lottie/model/layer/b;->a(Ldef/be;ILjava/util/List;Ldef/be;)V

    return-object v0
.end method

.method public a(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 533
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public a(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 1

    .line 521
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public a(Ldef/be;Ljava/lang/Object;Ldef/dy;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/be;",
            "TT;",
            "Ldef/dy<",
            "TT;>;)V"
        }
    .end annotation

    .line 770
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    if-nez v0, :cond_0

    .line 771
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$4;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/airbnb/lottie/h$4;-><init>(Lcom/airbnb/lottie/h;Ldef/be;Ljava/lang/Object;Ldef/dy;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 779
    :cond_0
    invoke-virtual {p1}, Ldef/be;->cx()Ldef/bf;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 780
    invoke-virtual {p1}, Ldef/be;->cx()Ldef/bf;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Ldef/bf;->a(Ljava/lang/Object;Ldef/dy;)V

    goto :goto_1

    .line 783
    :cond_1
    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/h;->a(Ldef/be;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    .line 785
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 787
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/be;

    invoke-virtual {v2}, Ldef/be;->cx()Ldef/bf;

    move-result-object v2

    invoke-interface {v2, p2, p3}, Ldef/bf;->a(Ljava/lang/Object;Ldef/dy;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 789
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/2addr v1, p1

    :goto_1
    if-eqz v1, :cond_3

    .line 792
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    .line 793
    sget-object p1, Lcom/airbnb/lottie/l;->fZ:Ljava/lang/Float;

    if-ne p2, p1, :cond_3

    .line 797
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getProgress()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/h;->setProgress(F)V

    :cond_3
    return-void
.end method

.method public a(Ldef/be;Ljava/lang/Object;Ldef/ea;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/be;",
            "TT;",
            "Ldef/ea<",
            "TT;>;)V"
        }
    .end annotation

    .line 809
    new-instance v0, Lcom/airbnb/lottie/h$5;

    invoke-direct {v0, p0, p3}, Lcom/airbnb/lottie/h$5;-><init>(Lcom/airbnb/lottie/h;Ldef/ea;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/airbnb/lottie/h;->a(Ldef/be;Ljava/lang/Object;Ldef/dy;)V

    return-void
.end method

.method public aW()V
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    invoke-virtual {v0}, Ldef/ay;->aW()V

    :cond_0
    return-void
.end method

.method public aX()Z
    .locals 1

    .line 150
    iget-boolean v0, p0, Lcom/airbnb/lottie/h;->fl:Z

    return v0
.end method

.method public b(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 537
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->removeListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public b(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 1

    .line 525
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->removeUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public b(Lcom/airbnb/lottie/f;)Z
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 203
    :cond_0
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->bj()V

    .line 204
    iput-object p1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    .line 205
    invoke-direct {p0}, Lcom/airbnb/lottie/h;->bz()V

    .line 206
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->setComposition(Lcom/airbnb/lottie/f;)V

    .line 207
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->getAnimatedFraction()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/h;->setProgress(F)V

    .line 208
    iget v0, p0, Lcom/airbnb/lottie/h;->scale:F

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/h;->setScale(F)V

    .line 209
    invoke-direct {p0}, Lcom/airbnb/lottie/h;->bD()V

    .line 213
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 214
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 215
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/airbnb/lottie/h$b;

    .line 216
    invoke-interface {v1, p1}, Lcom/airbnb/lottie/h$b;->c(Lcom/airbnb/lottie/f;)V

    .line 217
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 219
    :cond_1
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 221
    iget-boolean v0, p0, Lcom/airbnb/lottie/h;->fn:Z

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/f;->setPerformanceTrackingEnabled(Z)V

    const/4 p1, 0x1

    return p1
.end method

.method public bA()V
    .locals 1
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 362
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 363
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->bA()V

    return-void
.end method

.method public bB()Lcom/airbnb/lottie/s;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 696
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fk:Lcom/airbnb/lottie/s;

    return-object v0
.end method

.method public bC()Z
    .locals 1

    .line 700
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fk:Lcom/airbnb/lottie/s;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->br()Landroid/support/v4/util/SparseArrayCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/util/SparseArrayCompat;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bb()Z
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/layer/b;->bb()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bc()Z
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/layer/b;->bc()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bd()V
    .locals 2
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 349
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    if-nez v0, :cond_0

    .line 350
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$6;

    invoke-direct {v1, p0}, Lcom/airbnb/lottie/h$6;-><init>(Lcom/airbnb/lottie/h;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->bd()V

    return-void
.end method

.method public be()V
    .locals 2
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 372
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    if-nez v0, :cond_0

    .line 373
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$7;

    invoke-direct {v1, p0}, Lcom/airbnb/lottie/h$7;-><init>(Lcom/airbnb/lottie/h;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 380
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->be()V

    return-void
.end method

.method public bf()V
    .locals 1

    .line 503
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->bf()V

    return-void
.end method

.method public bg()V
    .locals 1

    .line 541
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->removeAllListeners()V

    return-void
.end method

.method public bh()V
    .locals 1

    .line 721
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 722
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->cancel()V

    return-void
.end method

.method public bi()V
    .locals 1

    .line 726
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 727
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->bi()V

    return-void
.end method

.method public bj()V
    .locals 1

    .line 247
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->aW()V

    .line 248
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 251
    iput-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    .line 252
    iput-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    .line 253
    iput-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    .line 254
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->bj()V

    .line 255
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    return-void
.end method

.method public by()Z
    .locals 1

    .line 124
    iget-boolean v0, p0, Lcom/airbnb/lottie/h;->fl:Z

    return v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 8
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "Drawable#draw"

    .line 282
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 283
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    if-nez v0, :cond_0

    return-void

    .line 287
    :cond_0
    iget v0, p0, Lcom/airbnb/lottie/h;->scale:F

    .line 289
    invoke-direct {p0, p1}, Lcom/airbnb/lottie/h;->a(Landroid/graphics/Canvas;)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, v0, v1

    if-lez v3, :cond_1

    .line 292
    iget v0, p0, Lcom/airbnb/lottie/h;->scale:F

    div-float/2addr v0, v1

    goto :goto_0

    :cond_1
    move v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    cmpl-float v3, v0, v2

    if-lez v3, :cond_2

    .line 305
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 306
    iget-object v3, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v3}, Lcom/airbnb/lottie/f;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    .line 307
    iget-object v5, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v5}, Lcom/airbnb/lottie/f;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    mul-float v4, v3, v1

    mul-float v6, v5, v1

    .line 312
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getScale()F

    move-result v7

    mul-float v7, v7, v3

    sub-float/2addr v7, v4

    .line 313
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getScale()F

    move-result v3

    mul-float v3, v3, v5

    sub-float/2addr v3, v6

    .line 311
    invoke-virtual {p1, v7, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 314
    invoke-virtual {p1, v0, v0, v4, v6}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 317
    :cond_2
    iget-object v3, p0, Lcom/airbnb/lottie/h;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    .line 318
    iget-object v3, p0, Lcom/airbnb/lottie/h;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v1, v1}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 319
    iget-object v1, p0, Lcom/airbnb/lottie/h;->fm:Lcom/airbnb/lottie/model/layer/b;

    iget-object v3, p0, Lcom/airbnb/lottie/h;->matrix:Landroid/graphics/Matrix;

    iget v4, p0, Lcom/airbnb/lottie/h;->alpha:I

    invoke-virtual {v1, p1, v3, v4}, Lcom/airbnb/lottie/model/layer/b;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    const-string v1, "Drawable#draw"

    .line 320
    invoke-static {v1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3

    .line 323
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_3
    return-void
.end method

.method public getAlpha()I
    .locals 1

    .line 270
    iget v0, p0, Lcom/airbnb/lottie/h;->alpha:I

    return v0
.end method

.method public getComposition()Lcom/airbnb/lottie/f;
    .locals 1

    .line 708
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    return-object v0
.end method

.method public getFrame()I
    .locals 1

    .line 566
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->dW()F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getImageAssetsFolder()Ljava/lang/String;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 177
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eF:Ljava/lang/String;

    return-object v0
.end method

.method public getIntrinsicHeight()I
    .locals 2

    .line 740
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getScale()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    :goto_0
    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 2

    .line 736
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getScale()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    :goto_0
    return v0
.end method

.method public getMaxFrame()F
    .locals 1

    .line 441
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->getMaxFrame()F

    move-result v0

    return v0
.end method

.method public getMinFrame()F
    .locals 1

    .line 403
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->getMinFrame()F

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public getPerformanceTracker()Lcom/airbnb/lottie/p;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 235
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-eqz v0, :cond_0

    .line 236
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->getPerformanceTracker()Lcom/airbnb/lottie/p;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getProgress()F
    .locals 1
    .annotation build Landroid/support/annotation/FloatRange;
        from = 0.0
        to = 1.0
    .end annotation

    .line 732
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->dV()F

    move-result v0

    return v0
.end method

.method public getRepeatCount()I
    .locals 1

    .line 630
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->getRepeatCount()I

    move-result v0

    return v0
.end method

.method public getRepeatMode()I
    .locals 1

    .line 608
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->getRepeatMode()I

    move-result v0

    return v0
.end method

.method public getScale()F
    .locals 1

    .line 704
    iget v0, p0, Lcom/airbnb/lottie/h;->scale:F

    return v0
.end method

.method public getSpeed()F
    .locals 1

    .line 517
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->getSpeed()F

    move-result v0

    return v0
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 901
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 905
    :cond_0
    invoke-interface {p1, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public invalidateSelf()V
    .locals 1

    .line 259
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 261
    invoke-interface {v0, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public isAnimating()Z
    .locals 1

    .line 639
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->isRunning()Z

    move-result v0

    return v0
.end method

.method public isLooping()Z
    .locals 2

    .line 635
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->getRepeatCount()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 340
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->isAnimating()Z

    move-result v0

    return v0
.end method

.method public j(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 864
    invoke-direct {p0}, Lcom/airbnb/lottie/h;->bF()Ldef/ax;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 866
    invoke-virtual {v0, p1, p2}, Ldef/ax;->j(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public m(Z)V
    .locals 2

    .line 135
    iget-boolean v0, p0, Lcom/airbnb/lottie/h;->fl:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 139
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-ge v0, v1, :cond_1

    .line 140
    sget-object p1, Lcom/airbnb/lottie/h;->TAG:Ljava/lang/String;

    const-string v0, "Merge paths are not supported pre-Kit Kat."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 143
    :cond_1
    iput-boolean p1, p0, Lcom/airbnb/lottie/h;->fl:Z

    .line 144
    iget-object p1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-eqz p1, :cond_2

    .line 145
    invoke-direct {p0}, Lcom/airbnb/lottie/h;->bz()V

    :cond_2
    return-void
.end method

.method public p(Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 587
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Ldef/dk;->setRepeatCount(I)V

    return-void
.end method

.method public r(Ljava/lang/String;)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 173
    iput-object p1, p0, Lcom/airbnb/lottie/h;->eF:Ljava/lang/String;

    return-void
.end method

.method public removeAllUpdateListeners()V
    .locals 1

    .line 529
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0}, Ldef/dk;->removeAllUpdateListeners()V

    return-void
.end method

.method public s(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 837
    invoke-direct {p0}, Lcom/airbnb/lottie/h;->bE()Ldef/ay;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 839
    invoke-virtual {v0, p1}, Ldef/ay;->A(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Runnable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 909
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 913
    :cond_0
    invoke-interface {p1, p0, p2, p3, p4}, Landroid/graphics/drawable/Drawable$Callback;->scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V

    return-void
.end method

.method public setAlpha(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
            to = 0xffL
        .end annotation
    .end param

    .line 266
    iput p1, p0, Lcom/airbnb/lottie/h;->alpha:I

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1
    .param p1    # Landroid/graphics/ColorFilter;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const-string p1, "LOTTIE"

    const-string v0, "Use addColorFilter instead."

    .line 274
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setFontAssetDelegate(Lcom/airbnb/lottie/c;)V
    .locals 1

    .line 685
    iput-object p1, p0, Lcom/airbnb/lottie/h;->fj:Lcom/airbnb/lottie/c;

    .line 686
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fi:Ldef/ax;

    if-eqz v0, :cond_0

    .line 687
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fi:Ldef/ax;

    invoke-virtual {v0, p1}, Ldef/ax;->a(Lcom/airbnb/lottie/c;)V

    :cond_0
    return-void
.end method

.method public setFrame(I)V
    .locals 2

    .line 550
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    .line 551
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$2;

    invoke-direct {v1, p0, p1}, Lcom/airbnb/lottie/h$2;-><init>(Lcom/airbnb/lottie/h;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 559
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->setFrame(I)V

    return-void
.end method

.method public setImageAssetDelegate(Lcom/airbnb/lottie/d;)V
    .locals 1

    .line 674
    iput-object p1, p0, Lcom/airbnb/lottie/h;->fh:Lcom/airbnb/lottie/d;

    .line 675
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    if-eqz v0, :cond_0

    .line 676
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fg:Ldef/ay;

    invoke-virtual {v0, p1}, Ldef/ay;->a(Lcom/airbnb/lottie/d;)V

    :cond_0
    return-void
.end method

.method public setMaxFrame(I)V
    .locals 2

    .line 425
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    .line 426
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$10;

    invoke-direct {v1, p0, p1}, Lcom/airbnb/lottie/h$10;-><init>(Lcom/airbnb/lottie/h;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 434
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->setMaxFrame(I)V

    return-void
.end method

.method public setMaxProgress(F)V
    .locals 2
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param

    .line 448
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    .line 449
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$11;

    invoke-direct {v1, p0, p1}, Lcom/airbnb/lottie/h$11;-><init>(Lcom/airbnb/lottie/h;F)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 456
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bo()F

    move-result v0

    iget-object v1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->bp()F

    move-result v1

    invoke-static {v0, v1, p1}, Ldef/dm;->lerp(FFF)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/h;->setMaxFrame(I)V

    return-void
.end method

.method public setMinAndMaxFrame(II)V
    .locals 2

    .line 464
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    .line 465
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$12;

    invoke-direct {v1, p0, p1, p2}, Lcom/airbnb/lottie/h$12;-><init>(Lcom/airbnb/lottie/h;II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 473
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1, p2}, Ldef/dk;->d(II)V

    return-void
.end method

.method public setMinAndMaxProgress(FF)V
    .locals 2
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param
    .param p2    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param

    .line 483
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    .line 484
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$13;

    invoke-direct {v1, p0, p1, p2}, Lcom/airbnb/lottie/h$13;-><init>(Lcom/airbnb/lottie/h;FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 492
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bo()F

    move-result v0

    iget-object v1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->bp()F

    move-result v1

    invoke-static {v0, v1, p1}, Ldef/dm;->lerp(FFF)F

    move-result p1

    float-to-int p1, p1

    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    .line 493
    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bo()F

    move-result v0

    iget-object v1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->bp()F

    move-result v1

    invoke-static {v0, v1, p2}, Ldef/dm;->lerp(FFF)F

    move-result p2

    float-to-int p2, p2

    .line 492
    invoke-virtual {p0, p1, p2}, Lcom/airbnb/lottie/h;->setMinAndMaxFrame(II)V

    return-void
.end method

.method public setMinFrame(I)V
    .locals 2

    .line 387
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    .line 388
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$8;

    invoke-direct {v1, p0, p1}, Lcom/airbnb/lottie/h$8;-><init>(Lcom/airbnb/lottie/h;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 396
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->setMinFrame(I)V

    return-void
.end method

.method public setMinProgress(F)V
    .locals 2

    .line 410
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    .line 411
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$9;

    invoke-direct {v1, p0, p1}, Lcom/airbnb/lottie/h$9;-><init>(Lcom/airbnb/lottie/h;F)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 418
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bo()F

    move-result v0

    iget-object v1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->bp()F

    move-result v1

    invoke-static {v0, v1, p1}, Ldef/dm;->lerp(FFF)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/h;->setMinFrame(I)V

    return-void
.end method

.method public setPerformanceTrackingEnabled(Z)V
    .locals 1

    .line 227
    iput-boolean p1, p0, Lcom/airbnb/lottie/h;->fn:Z

    .line 228
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-eqz v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/f;->setPerformanceTrackingEnabled(Z)V

    :cond_0
    return-void
.end method

.method public setProgress(F)V
    .locals 2
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param

    .line 570
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    if-nez v0, :cond_0

    .line 571
    iget-object v0, p0, Lcom/airbnb/lottie/h;->ff:Ljava/util/ArrayList;

    new-instance v1, Lcom/airbnb/lottie/h$3;

    invoke-direct {v1, p0, p1}, Lcom/airbnb/lottie/h$3;-><init>(Lcom/airbnb/lottie/h;F)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 578
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bo()F

    move-result v0

    iget-object v1, p0, Lcom/airbnb/lottie/h;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v1}, Lcom/airbnb/lottie/f;->bp()F

    move-result v1

    invoke-static {v0, v1, p1}, Ldef/dm;->lerp(FFF)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/h;->setFrame(I)V

    return-void
.end method

.method public setRepeatCount(I)V
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->setRepeatCount(I)V

    return-void
.end method

.method public setRepeatMode(I)V
    .locals 1

    .line 598
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->setRepeatMode(I)V

    return-void
.end method

.method public setScale(F)V
    .locals 0

    .line 657
    iput p1, p0, Lcom/airbnb/lottie/h;->scale:F

    .line 658
    invoke-direct {p0}, Lcom/airbnb/lottie/h;->bD()V

    return-void
.end method

.method public setSpeed(F)V
    .locals 1

    .line 510
    iget-object v0, p0, Lcom/airbnb/lottie/h;->fc:Ldef/dk;

    invoke-virtual {v0, p1}, Ldef/dk;->setSpeed(F)V

    return-void
.end method

.method public setTextDelegate(Lcom/airbnb/lottie/s;)V
    .locals 0

    .line 692
    iput-object p1, p0, Lcom/airbnb/lottie/h;->fk:Lcom/airbnb/lottie/s;

    return-void
.end method

.method public start()V
    .locals 0
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 331
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->bd()V

    return-void
.end method

.method public stop()V
    .locals 0
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 336
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->bA()V

    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Runnable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 917
    invoke-virtual {p0}, Lcom/airbnb/lottie/h;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 921
    :cond_0
    invoke-interface {p1, p0, p2}, Landroid/graphics/drawable/Drawable$Callback;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V

    return-void
.end method
