.class public Lcom/airbnb/lottie/model/layer/e;
.super Lcom/airbnb/lottie/model/layer/a;
.source "ShapeLayer.java"


# instance fields
.field private final hp:Ldef/n;


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V
    .locals 2

    .line 21
    invoke-direct {p0, p1, p2}, Lcom/airbnb/lottie/model/layer/a;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/Layer;)V

    .line 24
    new-instance v0, Lcom/airbnb/lottie/model/content/j;

    const-string v1, "__container"

    invoke-virtual {p2}, Lcom/airbnb/lottie/model/layer/Layer;->cu()Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, v1, p2}, Lcom/airbnb/lottie/model/content/j;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 25
    new-instance p2, Ldef/n;

    invoke-direct {p2, p1, p0, v0}, Ldef/n;-><init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/j;)V

    iput-object p2, p0, Lcom/airbnb/lottie/model/layer/e;->hp:Ldef/n;

    .line 26
    iget-object p1, p0, Lcom/airbnb/lottie/model/layer/e;->hp:Ldef/n;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p2

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ldef/n;->b(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 1

    .line 34
    invoke-super {p0, p1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 35
    iget-object p2, p0, Lcom/airbnb/lottie/model/layer/e;->hp:Ldef/n;

    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/e;->jS:Landroid/graphics/Matrix;

    invoke-virtual {p2, p1, v0}, Ldef/n;->a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    return-void
.end method

.method b(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 1
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 30
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/e;->hp:Ldef/n;

    invoke-virtual {v0, p1, p2, p3}, Ldef/n;->a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    return-void
.end method

.method protected b(Ldef/be;ILjava/util/List;Ldef/be;)V
    .locals 1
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

    .line 41
    iget-object v0, p0, Lcom/airbnb/lottie/model/layer/e;->hp:Ldef/n;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldef/n;->a(Ldef/be;ILjava/util/List;Ldef/be;)V

    return-void
.end method
