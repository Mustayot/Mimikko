.class public Ldef/q;
.super Ljava/lang/Object;
.source "FillContent.java"

# interfaces
.implements Ldef/af$a;
.implements Ldef/o;
.implements Ldef/u;


# instance fields
.field private final es:Lcom/airbnb/lottie/h;

.field private gC:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Landroid/graphics/ColorFilter;",
            "Landroid/graphics/ColorFilter;",
            ">;"
        }
    .end annotation
.end field

.field private final gD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/x;",
            ">;"
        }
    .end annotation
.end field

.field private final gN:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final gv:Lcom/airbnb/lottie/model/layer/a;

.field private final gz:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/i;)V
    .locals 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldef/q;->path:Landroid/graphics/Path;

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldef/q;->paint:Landroid/graphics/Paint;

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/q;->gD:Ljava/util/List;

    .line 40
    iput-object p2, p0, Ldef/q;->gv:Lcom/airbnb/lottie/model/layer/a;

    .line 41
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/i;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/q;->name:Ljava/lang/String;

    .line 42
    iput-object p1, p0, Ldef/q;->es:Lcom/airbnb/lottie/h;

    .line 43
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/i;->dp()Ldef/bi;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/i;->cH()Ldef/bl;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    iget-object p1, p0, Ldef/q;->path:Landroid/graphics/Path;

    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/i;->getFillType()Landroid/graphics/Path$FillType;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 51
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/i;->dp()Ldef/bi;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bi;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/q;->gN:Ldef/af;

    .line 52
    iget-object p1, p0, Ldef/q;->gN:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 53
    iget-object p1, p0, Ldef/q;->gN:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 54
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/i;->cH()Ldef/bl;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bl;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/q;->gz:Ldef/af;

    .line 55
    iget-object p1, p0, Ldef/q;->gz:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 56
    iget-object p1, p0, Ldef/q;->gz:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    return-void

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 44
    iput-object p1, p0, Ldef/q;->gN:Ldef/af;

    .line 45
    iput-object p1, p0, Ldef/q;->gz:Ldef/af;

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 3

    const-string v0, "FillContent#draw"

    .line 77
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 78
    iget-object v0, p0, Ldef/q;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Ldef/q;->gN:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p3, p3

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p3, v0

    .line 79
    iget-object v1, p0, Ldef/q;->gz:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    mul-float p3, p3, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p3, v1

    mul-float p3, p3, v0

    float-to-int p3, p3

    .line 80
    iget-object v0, p0, Ldef/q;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/16 v2, 0xff

    invoke-static {p3, v1, v2}, Ldef/dm;->clamp(III)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 82
    iget-object p3, p0, Ldef/q;->gC:Ldef/af;

    if-eqz p3, :cond_0

    .line 83
    iget-object p3, p0, Ldef/q;->paint:Landroid/graphics/Paint;

    iget-object v0, p0, Ldef/q;->gC:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/ColorFilter;

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 86
    :cond_0
    iget-object p3, p0, Ldef/q;->path:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    .line 87
    :goto_0
    iget-object p3, p0, Ldef/q;->gD:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge v1, p3, :cond_1

    .line 88
    iget-object p3, p0, Ldef/q;->path:Landroid/graphics/Path;

    iget-object v0, p0, Ldef/q;->gD:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/x;

    invoke-interface {v0}, Ldef/x;->getPath()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {p3, v0, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 91
    :cond_1
    iget-object p2, p0, Ldef/q;->path:Landroid/graphics/Path;

    iget-object p3, p0, Ldef/q;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const-string p1, "FillContent#draw"

    .line 93
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void
.end method

.method public a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 4

    .line 97
    iget-object v0, p0, Ldef/q;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 98
    :goto_0
    iget-object v2, p0, Ldef/q;->gD:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 99
    iget-object v2, p0, Ldef/q;->path:Landroid/graphics/Path;

    iget-object v3, p0, Ldef/q;->gD:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/x;

    invoke-interface {v3}, Ldef/x;->getPath()Landroid/graphics/Path;

    move-result-object v3

    invoke-virtual {v2, v3, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 101
    :cond_0
    iget-object p2, p0, Ldef/q;->path:Landroid/graphics/Path;

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 103
    iget p2, p1, Landroid/graphics/RectF;->left:F

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p2, v0

    iget v1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v0

    iget v2, p1, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v0

    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v3, v0

    invoke-virtual {p1, p2, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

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

    .line 113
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

    .line 119
    sget-object v0, Lcom/airbnb/lottie/l;->fD:Ljava/lang/Integer;

    if-ne p1, v0, :cond_0

    .line 120
    iget-object p1, p0, Ldef/q;->gN:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 121
    :cond_0
    sget-object v0, Lcom/airbnb/lottie/l;->fG:Ljava/lang/Integer;

    if-ne p1, v0, :cond_1

    .line 122
    iget-object p1, p0, Ldef/q;->gz:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 123
    :cond_1
    sget-object v0, Lcom/airbnb/lottie/l;->ga:Landroid/graphics/ColorFilter;

    if-ne p1, v0, :cond_3

    if-nez p2, :cond_2

    const/4 p1, 0x0

    .line 125
    iput-object p1, p0, Ldef/q;->gC:Ldef/af;

    goto :goto_0

    .line 127
    :cond_2
    new-instance p1, Ldef/au;

    invoke-direct {p1, p2}, Ldef/au;-><init>(Ldef/dy;)V

    iput-object p1, p0, Ldef/q;->gC:Ldef/af;

    .line 129
    iget-object p1, p0, Ldef/q;->gC:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 130
    iget-object p1, p0, Ldef/q;->gv:Lcom/airbnb/lottie/model/layer/a;

    iget-object p2, p0, Ldef/q;->gC:Ldef/af;

    invoke-virtual {p1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public b(Ljava/util/List;Ljava/util/List;)V
    .locals 2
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

    const/4 p1, 0x0

    .line 64
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 65
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/m;

    .line 66
    instance-of v1, v0, Ldef/x;

    if-eqz v1, :cond_0

    .line 67
    iget-object v1, p0, Ldef/q;->gD:Ljava/util/List;

    check-cast v0, Ldef/x;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public bP()V
    .locals 1

    .line 60
    iget-object v0, p0, Ldef/q;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Ldef/q;->name:Ljava/lang/String;

    return-object v0
.end method
