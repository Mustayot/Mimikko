.class public Lcom/airbnb/lottie/f;
.super Ljava/lang/Object;
.source "LottieComposition.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/airbnb/lottie/f$a;
    }
.end annotation


# instance fields
.field private bounds:Landroid/graphics/Rect;

.field private final eG:Lcom/airbnb/lottie/p;

.field private final eH:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private eI:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/airbnb/lottie/model/layer/Layer;",
            ">;>;"
        }
    .end annotation
.end field

.field private eJ:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/airbnb/lottie/i;",
            ">;"
        }
    .end annotation
.end field

.field private eK:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldef/bc;",
            ">;"
        }
    .end annotation
.end field

.field private eL:Landroid/support/v4/util/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/SparseArrayCompat<",
            "Ldef/bd;",
            ">;"
        }
    .end annotation
.end field

.field private eM:Landroid/support/v4/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/LongSparseArray<",
            "Lcom/airbnb/lottie/model/layer/Layer;",
            ">;"
        }
    .end annotation
.end field

.field private eN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/airbnb/lottie/model/layer/Layer;",
            ">;"
        }
    .end annotation
.end field

.field private eO:F

.field private eP:F

.field private eQ:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Lcom/airbnb/lottie/p;

    invoke-direct {v0}, Lcom/airbnb/lottie/p;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/f;->eG:Lcom/airbnb/lottie/p;

    .line 41
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/f;->eH:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Rect;FFFLjava/util/List;Landroid/support/v4/util/LongSparseArray;Ljava/util/Map;Ljava/util/Map;Landroid/support/v4/util/SparseArrayCompat;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Rect;",
            "FFF",
            "Ljava/util/List<",
            "Lcom/airbnb/lottie/model/layer/Layer;",
            ">;",
            "Landroid/support/v4/util/LongSparseArray<",
            "Lcom/airbnb/lottie/model/layer/Layer;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/airbnb/lottie/model/layer/Layer;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/airbnb/lottie/i;",
            ">;",
            "Landroid/support/v4/util/SparseArrayCompat<",
            "Ldef/bd;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldef/bc;",
            ">;)V"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lcom/airbnb/lottie/f;->bounds:Landroid/graphics/Rect;

    .line 60
    iput p2, p0, Lcom/airbnb/lottie/f;->eO:F

    .line 61
    iput p3, p0, Lcom/airbnb/lottie/f;->eP:F

    .line 62
    iput p4, p0, Lcom/airbnb/lottie/f;->eQ:F

    .line 63
    iput-object p5, p0, Lcom/airbnb/lottie/f;->eN:Ljava/util/List;

    .line 64
    iput-object p6, p0, Lcom/airbnb/lottie/f;->eM:Landroid/support/v4/util/LongSparseArray;

    .line 65
    iput-object p7, p0, Lcom/airbnb/lottie/f;->eI:Ljava/util/Map;

    .line 66
    iput-object p8, p0, Lcom/airbnb/lottie/f;->eJ:Ljava/util/Map;

    .line 67
    iput-object p9, p0, Lcom/airbnb/lottie/f;->eL:Landroid/support/v4/util/SparseArrayCompat;

    .line 68
    iput-object p10, p0, Lcom/airbnb/lottie/f;->eK:Ljava/util/Map;

    return-void
.end method

.method public bm()Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/airbnb/lottie/f;->eH:Ljava/util/HashSet;

    iget-object v2, p0, Lcom/airbnb/lottie/f;->eH:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public bn()F
    .locals 2

    .line 99
    invoke-virtual {p0}, Lcom/airbnb/lottie/f;->bv()F

    move-result v0

    iget v1, p0, Lcom/airbnb/lottie/f;->eQ:F

    div-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float v0, v0, v1

    float-to-long v0, v0

    long-to-float v0, v0

    return v0
.end method

.method public bo()F
    .locals 1
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 104
    iget v0, p0, Lcom/airbnb/lottie/f;->eO:F

    return v0
.end method

.method public bp()F
    .locals 1
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 109
    iget v0, p0, Lcom/airbnb/lottie/f;->eP:F

    return v0
.end method

.method public bq()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/airbnb/lottie/model/layer/Layer;",
            ">;"
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eN:Ljava/util/List;

    return-object v0
.end method

.method public br()Landroid/support/v4/util/SparseArrayCompat;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/support/v4/util/SparseArrayCompat<",
            "Ldef/bd;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eL:Landroid/support/v4/util/SparseArrayCompat;

    return-object v0
.end method

.method public bs()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldef/bc;",
            ">;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eK:Ljava/util/Map;

    return-object v0
.end method

.method public bt()Z
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eJ:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public bu()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/airbnb/lottie/i;",
            ">;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eJ:Ljava/util/Map;

    return-object v0
.end method

.method public bv()F
    .locals 2

    .line 143
    iget v0, p0, Lcom/airbnb/lottie/f;->eP:F

    iget v1, p0, Lcom/airbnb/lottie/f;->eO:F

    sub-float/2addr v0, v1

    return v0
.end method

.method public getBounds()Landroid/graphics/Rect;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/airbnb/lottie/f;->bounds:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getFrameRate()F
    .locals 1

    .line 113
    iget v0, p0, Lcom/airbnb/lottie/f;->eQ:F

    return v0
.end method

.method public getPerformanceTracker()Lcom/airbnb/lottie/p;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eG:Lcom/airbnb/lottie/p;

    return-object v0
.end method

.method public k(J)Lcom/airbnb/lottie/model/layer/Layer;
    .locals 1
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eM:Landroid/support/v4/util/LongSparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/support/v4/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/airbnb/lottie/model/layer/Layer;

    return-object p1
.end method

.method public o(Ljava/lang/String;)V
    .locals 1
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    const-string v0, "LOTTIE"

    .line 73
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eH:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public p(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/airbnb/lottie/model/layer/Layer;",
            ">;"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eI:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public setPerformanceTrackingEnabled(Z)V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/airbnb/lottie/f;->eG:Lcom/airbnb/lottie/p;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/p;->setEnabled(Z)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LottieComposition:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 149
    iget-object v1, p0, Lcom/airbnb/lottie/f;->eN:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/airbnb/lottie/model/layer/Layer;

    const-string v3, "\t"

    .line 150
    invoke-virtual {v2, v3}, Lcom/airbnb/lottie/model/layer/Layer;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 152
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
