.class public Ldef/at;
.super Ljava/lang/Object;
.source "TransformKeyframeAnimation.java"


# instance fields
.field private final hL:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private final hM:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private final hN:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ldef/dz;",
            "Ldef/dz;",
            ">;"
        }
    .end annotation
.end field

.field private final hO:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final hP:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final hQ:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final hR:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final matrix:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Ldef/bt;)V
    .locals 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    .line 34
    invoke-virtual {p1}, Ldef/bt;->cD()Ldef/bm;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bm;->cB()Ldef/af;

    move-result-object v0

    iput-object v0, p0, Ldef/at;->hL:Ldef/af;

    .line 35
    invoke-virtual {p1}, Ldef/bt;->cE()Ldef/bu;

    move-result-object v0

    invoke-interface {v0}, Ldef/bu;->cB()Ldef/af;

    move-result-object v0

    iput-object v0, p0, Ldef/at;->hM:Ldef/af;

    .line 36
    invoke-virtual {p1}, Ldef/bt;->cF()Ldef/bo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bo;->cB()Ldef/af;

    move-result-object v0

    iput-object v0, p0, Ldef/at;->hN:Ldef/af;

    .line 37
    invoke-virtual {p1}, Ldef/bt;->cG()Ldef/bj;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bj;->cB()Ldef/af;

    move-result-object v0

    iput-object v0, p0, Ldef/at;->hO:Ldef/af;

    .line 38
    invoke-virtual {p1}, Ldef/bt;->cH()Ldef/bl;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bl;->cB()Ldef/af;

    move-result-object v0

    iput-object v0, p0, Ldef/at;->hP:Ldef/af;

    .line 39
    invoke-virtual {p1}, Ldef/bt;->cI()Ldef/bj;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 40
    invoke-virtual {p1}, Ldef/bt;->cI()Ldef/bj;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bj;->cB()Ldef/af;

    move-result-object v0

    iput-object v0, p0, Ldef/at;->hQ:Ldef/af;

    goto :goto_0

    .line 42
    :cond_0
    iput-object v1, p0, Ldef/at;->hQ:Ldef/af;

    .line 44
    :goto_0
    invoke-virtual {p1}, Ldef/bt;->cJ()Ldef/bj;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 45
    invoke-virtual {p1}, Ldef/bt;->cJ()Ldef/bj;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bj;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/at;->hR:Ldef/af;

    goto :goto_1

    .line 47
    :cond_1
    iput-object v1, p0, Ldef/at;->hR:Ldef/af;

    :goto_1
    return-void
.end method


# virtual methods
.method public a(Lcom/airbnb/lottie/model/layer/a;)V
    .locals 1

    .line 52
    iget-object v0, p0, Ldef/at;->hL:Ldef/af;

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 53
    iget-object v0, p0, Ldef/at;->hM:Ldef/af;

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 54
    iget-object v0, p0, Ldef/at;->hN:Ldef/af;

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 55
    iget-object v0, p0, Ldef/at;->hO:Ldef/af;

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 56
    iget-object v0, p0, Ldef/at;->hP:Ldef/af;

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 57
    iget-object v0, p0, Ldef/at;->hQ:Ldef/af;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Ldef/at;->hQ:Ldef/af;

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 60
    :cond_0
    iget-object v0, p0, Ldef/at;->hR:Ldef/af;

    if-eqz v0, :cond_1

    .line 61
    iget-object v0, p0, Ldef/at;->hR:Ldef/af;

    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    :cond_1
    return-void
.end method

.method public a(Ldef/af$a;)V
    .locals 1

    .line 66
    iget-object v0, p0, Ldef/at;->hL:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->b(Ldef/af$a;)V

    .line 67
    iget-object v0, p0, Ldef/at;->hM:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->b(Ldef/af$a;)V

    .line 68
    iget-object v0, p0, Ldef/at;->hN:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->b(Ldef/af$a;)V

    .line 69
    iget-object v0, p0, Ldef/at;->hO:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->b(Ldef/af$a;)V

    .line 70
    iget-object v0, p0, Ldef/at;->hP:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->b(Ldef/af$a;)V

    .line 71
    iget-object v0, p0, Ldef/at;->hQ:Ldef/af;

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Ldef/at;->hQ:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->b(Ldef/af$a;)V

    .line 74
    :cond_0
    iget-object v0, p0, Ldef/at;->hR:Ldef/af;

    if-eqz v0, :cond_1

    .line 75
    iget-object v0, p0, Ldef/at;->hR:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->b(Ldef/af$a;)V

    :cond_1
    return-void
.end method

.method public b(Ljava/lang/Object;Ldef/dy;)Z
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
            "TT;>;)Z"
        }
    .end annotation

    .line 154
    sget-object v0, Lcom/airbnb/lottie/l;->fH:Landroid/graphics/PointF;

    if-ne p1, v0, :cond_0

    .line 155
    iget-object p1, p0, Ldef/at;->hL:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 156
    :cond_0
    sget-object v0, Lcom/airbnb/lottie/l;->fI:Landroid/graphics/PointF;

    if-ne p1, v0, :cond_1

    .line 157
    iget-object p1, p0, Ldef/at;->hM:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 158
    :cond_1
    sget-object v0, Lcom/airbnb/lottie/l;->fL:Ldef/dz;

    if-ne p1, v0, :cond_2

    .line 159
    iget-object p1, p0, Ldef/at;->hN:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 160
    :cond_2
    sget-object v0, Lcom/airbnb/lottie/l;->fM:Ljava/lang/Float;

    if-ne p1, v0, :cond_3

    .line 161
    iget-object p1, p0, Ldef/at;->hO:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 162
    :cond_3
    sget-object v0, Lcom/airbnb/lottie/l;->fF:Ljava/lang/Integer;

    if-ne p1, v0, :cond_4

    .line 163
    iget-object p1, p0, Ldef/at;->hP:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 164
    :cond_4
    sget-object v0, Lcom/airbnb/lottie/l;->fX:Ljava/lang/Float;

    if-ne p1, v0, :cond_5

    iget-object v0, p0, Ldef/at;->hQ:Ldef/af;

    if-eqz v0, :cond_5

    .line 165
    iget-object p1, p0, Ldef/at;->hQ:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 166
    :cond_5
    sget-object v0, Lcom/airbnb/lottie/l;->fY:Ljava/lang/Float;

    if-ne p1, v0, :cond_6

    iget-object p1, p0, Ldef/at;->hR:Ldef/af;

    if-eqz p1, :cond_6

    .line 167
    iget-object p1, p0, Ldef/at;->hR:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public c(F)Landroid/graphics/Matrix;
    .locals 10

    .line 134
    iget-object v0, p0, Ldef/at;->hM:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    .line 135
    iget-object v1, p0, Ldef/at;->hL:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    .line 136
    iget-object v2, p0, Ldef/at;->hN:Ldef/af;

    invoke-virtual {v2}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/dz;

    .line 137
    iget-object v3, p0, Ldef/at;->hO:Ldef/af;

    invoke-virtual {v3}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    .line 139
    iget-object v4, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v4}, Landroid/graphics/Matrix;->reset()V

    .line 140
    iget-object v4, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    iget v5, v0, Landroid/graphics/PointF;->x:F

    mul-float v5, v5, p1

    iget v0, v0, Landroid/graphics/PointF;->y:F

    mul-float v0, v0, p1

    invoke-virtual {v4, v5, v0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 141
    iget-object v0, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    .line 142
    invoke-virtual {v2}, Ldef/dz;->getScaleX()F

    move-result v4

    float-to-double v4, v4

    float-to-double v6, p1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v4, v4

    .line 143
    invoke-virtual {v2}, Ldef/dz;->getScaleY()F

    move-result v2

    float-to-double v8, v2

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v2, v5

    .line 141
    invoke-virtual {v0, v4, v2}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 144
    iget-object v0, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    mul-float v3, v3, p1

    iget p1, v1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v3, p1, v1}, Landroid/graphics/Matrix;->preRotate(FFF)Z

    .line 146
    iget-object p1, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    return-object p1
.end method

.method public cm()Ldef/af;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/af<",
            "*",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Ldef/at;->hP:Ldef/af;

    return-object v0
.end method

.method public cn()Ldef/af;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 98
    iget-object v0, p0, Ldef/at;->hQ:Ldef/af;

    return-object v0
.end method

.method public co()Ldef/af;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Ldef/at;->hR:Ldef/af;

    return-object v0
.end method

.method public getMatrix()Landroid/graphics/Matrix;
    .locals 4

    .line 107
    iget-object v0, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 108
    iget-object v0, p0, Ldef/at;->hM:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    .line 109
    iget v1, v0, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_0

    iget v1, v0, Landroid/graphics/PointF;->y:F

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_1

    .line 110
    :cond_0
    iget-object v1, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v3, v0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 113
    :cond_1
    iget-object v0, p0, Ldef/at;->hO:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v1, v0, v2

    if-eqz v1, :cond_2

    .line 115
    iget-object v1, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->preRotate(F)Z

    .line 118
    :cond_2
    iget-object v0, p0, Ldef/at;->hN:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/dz;

    .line 119
    invoke-virtual {v0}, Ldef/dz;->getScaleX()F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v3

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ldef/dz;->getScaleY()F

    move-result v1

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_4

    .line 120
    :cond_3
    iget-object v1, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Ldef/dz;->getScaleX()F

    move-result v3

    invoke-virtual {v0}, Ldef/dz;->getScaleY()F

    move-result v0

    invoke-virtual {v1, v3, v0}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 123
    :cond_4
    iget-object v0, p0, Ldef/at;->hL:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    .line 124
    iget v1, v0, Landroid/graphics/PointF;->x:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_5

    iget v1, v0, Landroid/graphics/PointF;->y:F

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_6

    .line 125
    :cond_5
    iget-object v1, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    iget v2, v0, Landroid/graphics/PointF;->x:F

    neg-float v2, v2

    iget v0, v0, Landroid/graphics/PointF;->y:F

    neg-float v0, v0

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 127
    :cond_6
    iget-object v0, p0, Ldef/at;->matrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public setProgress(F)V
    .locals 1

    .line 80
    iget-object v0, p0, Ldef/at;->hL:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->setProgress(F)V

    .line 81
    iget-object v0, p0, Ldef/at;->hM:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->setProgress(F)V

    .line 82
    iget-object v0, p0, Ldef/at;->hN:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->setProgress(F)V

    .line 83
    iget-object v0, p0, Ldef/at;->hO:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->setProgress(F)V

    .line 84
    iget-object v0, p0, Ldef/at;->hP:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->setProgress(F)V

    .line 85
    iget-object v0, p0, Ldef/at;->hQ:Ldef/af;

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, Ldef/at;->hQ:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->setProgress(F)V

    .line 88
    :cond_0
    iget-object v0, p0, Ldef/at;->hR:Ldef/af;

    if-eqz v0, :cond_1

    .line 89
    iget-object v0, p0, Ldef/at;->hR:Ldef/af;

    invoke-virtual {v0, p1}, Ldef/af;->setProgress(F)V

    :cond_1
    return-void
.end method
