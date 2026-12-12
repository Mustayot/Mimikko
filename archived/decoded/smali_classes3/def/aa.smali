.class public Ldef/aa;
.super Ljava/lang/Object;
.source "RepeaterContent.java"

# interfaces
.implements Ldef/af$a;
.implements Ldef/o;
.implements Ldef/t;
.implements Ldef/u;
.implements Ldef/x;


# instance fields
.field private final es:Lcom/airbnb/lottie/h;

.field private final gv:Lcom/airbnb/lottie/model/layer/a;

.field private final hm:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final hn:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final ho:Ldef/at;

.field private hp:Ldef/n;

.field private final matrix:Landroid/graphics/Matrix;

.field private final name:Ljava/lang/String;

.field private final path:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/g;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldef/aa;->matrix:Landroid/graphics/Matrix;

    .line 27
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldef/aa;->path:Landroid/graphics/Path;

    .line 39
    iput-object p1, p0, Ldef/aa;->es:Lcom/airbnb/lottie/h;

    .line 40
    iput-object p2, p0, Ldef/aa;->gv:Lcom/airbnb/lottie/model/layer/a;

    .line 41
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/g;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/aa;->name:Ljava/lang/String;

    .line 42
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/g;->dk()Ldef/bj;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bj;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/aa;->hm:Ldef/af;

    .line 43
    iget-object p1, p0, Ldef/aa;->hm:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 44
    iget-object p1, p0, Ldef/aa;->hm:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 46
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/g;->dl()Ldef/bj;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bj;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/aa;->hn:Ldef/af;

    .line 47
    iget-object p1, p0, Ldef/aa;->hn:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 48
    iget-object p1, p0, Ldef/aa;->hn:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 50
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/g;->dm()Ldef/bt;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bt;->cK()Ldef/at;

    move-result-object p1

    iput-object p1, p0, Ldef/aa;->ho:Ldef/at;

    .line 51
    iget-object p1, p0, Ldef/aa;->ho:Ldef/at;

    invoke-virtual {p1, p2}, Ldef/at;->a(Lcom/airbnb/lottie/model/layer/a;)V

    .line 52
    iget-object p1, p0, Ldef/aa;->ho:Ldef/at;

    invoke-virtual {p1, p0}, Ldef/at;->a(Ldef/af$a;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 9

    .line 105
    iget-object v0, p0, Ldef/aa;->hm:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 106
    iget-object v1, p0, Ldef/aa;->hn:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 108
    iget-object v2, p0, Ldef/aa;->ho:Ldef/at;

    invoke-virtual {v2}, Ldef/at;->cn()Ldef/af;

    move-result-object v2

    invoke-virtual {v2}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    .line 110
    iget-object v4, p0, Ldef/aa;->ho:Ldef/at;

    invoke-virtual {v4}, Ldef/at;->co()Ldef/af;

    move-result-object v4

    invoke-virtual {v4}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    div-float/2addr v4, v3

    float-to-int v3, v0

    add-int/lit8 v3, v3, -0x1

    :goto_0
    if-ltz v3, :cond_0

    .line 112
    iget-object v5, p0, Ldef/aa;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 113
    iget-object v5, p0, Ldef/aa;->matrix:Landroid/graphics/Matrix;

    iget-object v6, p0, Ldef/aa;->ho:Ldef/at;

    int-to-float v7, v3

    add-float v8, v7, v1

    invoke-virtual {v6, v8}, Ldef/at;->c(F)Landroid/graphics/Matrix;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    int-to-float v5, p3

    div-float/2addr v7, v0

    .line 114
    invoke-static {v2, v4, v7}, Ldef/dm;->lerp(FFF)F

    move-result v6

    mul-float v5, v5, v6

    .line 115
    iget-object v6, p0, Ldef/aa;->hp:Ldef/n;

    iget-object v7, p0, Ldef/aa;->matrix:Landroid/graphics/Matrix;

    float-to-int v5, v5

    invoke-virtual {v6, p1, v7, v5}, Ldef/n;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 1

    .line 120
    iget-object v0, p0, Ldef/aa;->hp:Ldef/n;

    invoke-virtual {v0, p1, p2}, Ldef/n;->a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    return-void
.end method

.method public a(Ldef/be;ILjava/util/List;Ldef/be;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/be;",
            "I",
            "Ljava/util/List<",
            "Ldef/be;",
            ">;",
            "Ldef/be;",
            ")V"
        }
    .end annotation

    .line 129
    invoke-static {p1, p2, p3, p4, p0}, Ldef/dm;->a(Ldef/be;ILjava/util/List;Ldef/be;Ldef/u;)V

    return-void
.end method

.method public a(Ljava/lang/Object;Ldef/dy;)V
    .locals 1
    .param p2    # Ldef/dy;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ldef/dy<",
            "TT;>;)V"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Ldef/aa;->ho:Ldef/at;

    invoke-virtual {v0, p1, p2}, Ldef/at;->b(Ljava/lang/Object;Ldef/dy;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 139
    :cond_0
    sget-object v0, Lcom/airbnb/lottie/l;->fP:Ljava/lang/Float;

    if-ne p1, v0, :cond_1

    .line 140
    iget-object p1, p0, Ldef/aa;->hm:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 141
    :cond_1
    sget-object v0, Lcom/airbnb/lottie/l;->fQ:Ljava/lang/Float;

    if-ne p1, v0, :cond_2

    .line 142
    iget-object p1, p0, Ldef/aa;->hn:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Ljava/util/ListIterator;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ListIterator<",
            "Ldef/m;",
            ">;)V"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Ldef/aa;->hp:Ldef/n;

    if-eqz v0, :cond_0

    return-void

    .line 74
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_1

    goto :goto_0

    .line 75
    :cond_1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 76
    :goto_1
    invoke-interface {p1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 77
    invoke-interface {p1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    invoke-interface {p1}, Ljava/util/ListIterator;->remove()V

    goto :goto_1

    .line 80
    :cond_2
    invoke-static {v5}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 81
    new-instance p1, Ldef/n;

    iget-object v2, p0, Ldef/aa;->es:Lcom/airbnb/lottie/h;

    iget-object v3, p0, Ldef/aa;->gv:Lcom/airbnb/lottie/model/layer/a;

    const-string v4, "Repeater"

    const/4 v6, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Ldef/n;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Ljava/lang/String;Ljava/util/List;Ldef/bt;)V

    iput-object p1, p0, Ldef/aa;->hp:Ldef/n;

    return-void
.end method

.method public b(Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/m;",
            ">;",
            "Ljava/util/List<",
            "Ldef/m;",
            ">;)V"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Ldef/aa;->hp:Ldef/n;

    invoke-virtual {v0, p1, p2}, Ldef/n;->b(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public bP()V
    .locals 1

    .line 124
    iget-object v0, p0, Ldef/aa;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Ldef/aa;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Landroid/graphics/Path;
    .locals 6

    .line 93
    iget-object v0, p0, Ldef/aa;->hp:Ldef/n;

    invoke-virtual {v0}, Ldef/n;->getPath()Landroid/graphics/Path;

    move-result-object v0

    .line 94
    iget-object v1, p0, Ldef/aa;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 95
    iget-object v1, p0, Ldef/aa;->hm:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 96
    iget-object v2, p0, Ldef/aa;->hn:Ldef/af;

    invoke-virtual {v2}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    float-to-int v1, v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_0

    .line 98
    iget-object v3, p0, Ldef/aa;->matrix:Landroid/graphics/Matrix;

    iget-object v4, p0, Ldef/aa;->ho:Ldef/at;

    int-to-float v5, v1

    add-float/2addr v5, v2

    invoke-virtual {v4, v5}, Ldef/at;->c(F)Landroid/graphics/Matrix;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 99
    iget-object v3, p0, Ldef/aa;->path:Landroid/graphics/Path;

    iget-object v4, p0, Ldef/aa;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v0, v4}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 101
    :cond_0
    iget-object v0, p0, Ldef/aa;->path:Landroid/graphics/Path;

    return-object v0
.end method
