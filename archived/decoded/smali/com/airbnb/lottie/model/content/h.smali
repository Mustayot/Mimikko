.class public Lcom/airbnb/lottie/model/content/h;
.super Ljava/lang/Object;
.source "ShapeData.java"


# instance fields
.field private closed:Z

.field private final jx:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/ba;",
            ">;"
        }
    .end annotation
.end field

.field private jy:Landroid/graphics/PointF;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/PointF;ZLjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/PointF;",
            "Z",
            "Ljava/util/List<",
            "Ldef/ba;",
            ">;)V"
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    .line 20
    iput-object p1, p0, Lcom/airbnb/lottie/model/content/h;->jy:Landroid/graphics/PointF;

    .line 21
    iput-boolean p2, p0, Lcom/airbnb/lottie/model/content/h;->closed:Z

    .line 22
    iget-object p1, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private d(FF)V
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jy:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    .line 30
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jy:Landroid/graphics/PointF;

    .line 32
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jy:Landroid/graphics/PointF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/model/content/h;Lcom/airbnb/lottie/model/content/h;F)V
    .locals 10
    .param p3    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param

    .line 49
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jy:Landroid/graphics/PointF;

    if-nez v0, :cond_0

    .line 50
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jy:Landroid/graphics/PointF;

    .line 52
    :cond_0
    invoke-virtual {p1}, Lcom/airbnb/lottie/model/content/h;->isClosed()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/h;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lcom/airbnb/lottie/model/content/h;->closed:Z

    .line 55
    invoke-virtual {p1}, Lcom/airbnb/lottie/model/content/h;->do()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/h;->do()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-eq v0, v3, :cond_3

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Curves must have the same number of control points. Shape 1: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    invoke-virtual {p1}, Lcom/airbnb/lottie/model/content/h;->do()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "\tShape 2: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/h;->do()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-static {v0}, Lcom/airbnb/lottie/e;->warn(Ljava/lang/String;)V

    .line 60
    :cond_3
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 61
    invoke-virtual {p1}, Lcom/airbnb/lottie/model/content/h;->do()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/h;->do()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_2
    if-ge v1, v0, :cond_4

    .line 63
    iget-object v3, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    new-instance v4, Ldef/ba;

    invoke-direct {v4}, Ldef/ba;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 67
    :cond_4
    invoke-virtual {p1}, Lcom/airbnb/lottie/model/content/h;->dn()Landroid/graphics/PointF;

    move-result-object v0

    .line 68
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/h;->dn()Landroid/graphics/PointF;

    move-result-object v1

    .line 70
    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v4, v1, Landroid/graphics/PointF;->x:F

    invoke-static {v3, v4, p3}, Ldef/dm;->lerp(FFF)F

    move-result v3

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    .line 71
    invoke-static {v0, v1, p3}, Ldef/dm;->lerp(FFF)F

    move-result v0

    .line 70
    invoke-direct {p0, v3, v0}, Lcom/airbnb/lottie/model/content/h;->d(FF)V

    .line 73
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    :goto_3
    if-ltz v0, :cond_5

    .line 74
    invoke-virtual {p1}, Lcom/airbnb/lottie/model/content/h;->do()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/ba;

    .line 75
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/h;->do()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/ba;

    .line 77
    invoke-virtual {v1}, Ldef/ba;->cp()Landroid/graphics/PointF;

    move-result-object v3

    .line 78
    invoke-virtual {v1}, Ldef/ba;->cq()Landroid/graphics/PointF;

    move-result-object v4

    .line 79
    invoke-virtual {v1}, Ldef/ba;->cr()Landroid/graphics/PointF;

    move-result-object v1

    .line 81
    invoke-virtual {v2}, Ldef/ba;->cp()Landroid/graphics/PointF;

    move-result-object v5

    .line 82
    invoke-virtual {v2}, Ldef/ba;->cq()Landroid/graphics/PointF;

    move-result-object v6

    .line 83
    invoke-virtual {v2}, Ldef/ba;->cr()Landroid/graphics/PointF;

    move-result-object v2

    .line 85
    iget-object v7, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/ba;

    iget v8, v3, Landroid/graphics/PointF;->x:F

    iget v9, v5, Landroid/graphics/PointF;->x:F

    .line 86
    invoke-static {v8, v9, p3}, Ldef/dm;->lerp(FFF)F

    move-result v8

    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-static {v3, v5, p3}, Ldef/dm;->lerp(FFF)F

    move-result v3

    .line 85
    invoke-virtual {v7, v8, v3}, Ldef/ba;->a(FF)V

    .line 88
    iget-object v3, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/ba;

    iget v5, v4, Landroid/graphics/PointF;->x:F

    iget v7, v6, Landroid/graphics/PointF;->x:F

    .line 89
    invoke-static {v5, v7, p3}, Ldef/dm;->lerp(FFF)F

    move-result v5

    iget v4, v4, Landroid/graphics/PointF;->y:F

    iget v6, v6, Landroid/graphics/PointF;->y:F

    invoke-static {v4, v6, p3}, Ldef/dm;->lerp(FFF)F

    move-result v4

    .line 88
    invoke-virtual {v3, v5, v4}, Ldef/ba;->b(FF)V

    .line 91
    iget-object v3, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/ba;

    iget v4, v1, Landroid/graphics/PointF;->x:F

    iget v5, v2, Landroid/graphics/PointF;->x:F

    .line 92
    invoke-static {v4, v5, p3}, Ldef/dm;->lerp(FFF)F

    move-result v4

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-static {v1, v2, p3}, Ldef/dm;->lerp(FFF)F

    move-result v1

    .line 91
    invoke-virtual {v3, v4, v1}, Ldef/ba;->c(FF)V

    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_3

    :cond_5
    return-void
.end method

.method public dn()Landroid/graphics/PointF;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jy:Landroid/graphics/PointF;

    return-object v0
.end method

.method public do()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ba;",
            ">;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    return-object v0
.end method

.method public isClosed()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/airbnb/lottie/model/content/h;->closed:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ShapeData{numCurves="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/airbnb/lottie/model/content/h;->jx:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "closed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/airbnb/lottie/model/content/h;->closed:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
