.class public Ldef/ac;
.super Ldef/l;
.source "StrokeContent.java"


# instance fields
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

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/ShapeStroke;)V
    .locals 11

    .line 26
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/ShapeStroke;->cV()Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/content/ShapeStroke$LineCapType;->toPaintCap()Landroid/graphics/Paint$Cap;

    move-result-object v4

    .line 27
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/ShapeStroke;->cW()Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/airbnb/lottie/model/content/ShapeStroke$LineJoinType;->toPaintJoin()Landroid/graphics/Paint$Join;

    move-result-object v5

    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/ShapeStroke;->cZ()F

    move-result v6

    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/ShapeStroke;->cH()Ldef/bl;

    move-result-object v7

    .line 28
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/ShapeStroke;->cU()Ldef/bj;

    move-result-object v8

    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/ShapeStroke;->cX()Ljava/util/List;

    move-result-object v9

    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/ShapeStroke;->cY()Ldef/bj;

    move-result-object v10

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .line 26
    invoke-direct/range {v1 .. v10}, Ldef/l;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Landroid/graphics/Paint$Cap;Landroid/graphics/Paint$Join;FLdef/bl;Ldef/bj;Ljava/util/List;Ldef/bj;)V

    .line 29
    iput-object p2, p0, Ldef/ac;->gv:Lcom/airbnb/lottie/model/layer/a;

    .line 30
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/ShapeStroke;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/ac;->name:Ljava/lang/String;

    .line 31
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/ShapeStroke;->dp()Ldef/bi;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bi;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/ac;->gN:Ldef/af;

    .line 32
    iget-object p1, p0, Ldef/ac;->gN:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 33
    iget-object p1, p0, Ldef/ac;->gN:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 2

    .line 37
    iget-object v0, p0, Ldef/ac;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Ldef/ac;->gN:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 38
    iget-object v0, p0, Ldef/ac;->gC:Ldef/af;

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Ldef/ac;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Ldef/ac;->gC:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 41
    :cond_0
    invoke-super {p0, p1, p2, p3}, Ldef/l;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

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

    .line 51
    invoke-super {p0, p1, p2}, Ldef/l;->a(Ljava/lang/Object;Ldef/dy;)V

    .line 52
    sget-object v0, Lcom/airbnb/lottie/l;->fE:Ljava/lang/Integer;

    if-ne p1, v0, :cond_0

    .line 53
    iget-object p1, p0, Ldef/ac;->gN:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 54
    :cond_0
    sget-object v0, Lcom/airbnb/lottie/l;->ga:Landroid/graphics/ColorFilter;

    if-ne p1, v0, :cond_2

    if-nez p2, :cond_1

    const/4 p1, 0x0

    .line 56
    iput-object p1, p0, Ldef/ac;->gC:Ldef/af;

    goto :goto_0

    .line 58
    :cond_1
    new-instance p1, Ldef/au;

    invoke-direct {p1, p2}, Ldef/au;-><init>(Ldef/dy;)V

    iput-object p1, p0, Ldef/ac;->gC:Ldef/af;

    .line 60
    iget-object p1, p0, Ldef/ac;->gC:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 61
    iget-object p1, p0, Ldef/ac;->gv:Lcom/airbnb/lottie/model/layer/a;

    iget-object p2, p0, Ldef/ac;->gN:Ldef/af;

    invoke-virtual {p1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/ac;->name:Ljava/lang/String;

    return-object v0
.end method
