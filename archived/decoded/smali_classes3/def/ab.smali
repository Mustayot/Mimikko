.class public Ldef/ab;
.super Ljava/lang/Object;
.source "ShapeContent.java"

# interfaces
.implements Ldef/af$a;
.implements Ldef/x;


# instance fields
.field private final es:Lcom/airbnb/lottie/h;

.field private gE:Ldef/ad;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private gM:Z

.field private final hq:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;

.field private final path:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/k;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldef/ab;->path:Landroid/graphics/Path;

    .line 26
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/k;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/ab;->name:Ljava/lang/String;

    .line 27
    iput-object p1, p0, Ldef/ab;->es:Lcom/airbnb/lottie/h;

    .line 28
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/k;->dq()Ldef/bp;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bp;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/ab;->hq:Ldef/af;

    .line 29
    iget-object p1, p0, Ldef/ab;->hq:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 30
    iget-object p1, p0, Ldef/ab;->hq:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    return-void
.end method

.method private invalidate()V
    .locals 1

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Ldef/ab;->gM:Z

    .line 39
    iget-object v0, p0, Ldef/ab;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    return-void
.end method


# virtual methods
.method public b(Ljava/util/List;Ljava/util/List;)V
    .locals 3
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

    const/4 p2, 0x0

    .line 43
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 44
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/m;

    .line 45
    instance-of v1, v0, Ldef/ad;

    if-eqz v1, :cond_0

    check-cast v0, Ldef/ad;

    .line 46
    invoke-virtual {v0}, Ldef/ad;->bY()Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    move-result-object v1

    sget-object v2, Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;->Simultaneously:Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    if-ne v1, v2, :cond_0

    .line 48
    iput-object v0, p0, Ldef/ab;->gE:Ldef/ad;

    .line 49
    iget-object v0, p0, Ldef/ab;->gE:Ldef/ad;

    invoke-virtual {v0, p0}, Ldef/ad;->a(Ldef/af$a;)V

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public bP()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ldef/ab;->invalidate()V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Ldef/ab;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Landroid/graphics/Path;
    .locals 2

    .line 55
    iget-boolean v0, p0, Ldef/ab;->gM:Z

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Ldef/ab;->path:Landroid/graphics/Path;

    return-object v0

    .line 59
    :cond_0
    iget-object v0, p0, Ldef/ab;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 61
    iget-object v0, p0, Ldef/ab;->path:Landroid/graphics/Path;

    iget-object v1, p0, Ldef/ab;->hq:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 62
    iget-object v0, p0, Ldef/ab;->path:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 64
    iget-object v0, p0, Ldef/ab;->path:Landroid/graphics/Path;

    iget-object v1, p0, Ldef/ab;->gE:Ldef/ad;

    invoke-static {v0, v1}, Ldef/dn;->a(Landroid/graphics/Path;Ldef/ad;)V

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Ldef/ab;->gM:Z

    .line 67
    iget-object v0, p0, Ldef/ab;->path:Landroid/graphics/Path;

    return-object v0
.end method
