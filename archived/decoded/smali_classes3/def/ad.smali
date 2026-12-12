.class public Ldef/ad;
.super Ljava/lang/Object;
.source "TrimPathContent.java"

# interfaces
.implements Ldef/af$a;
.implements Ldef/m;


# instance fields
.field private final hr:Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

.field private final hs:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final ht:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final hu:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/af$a;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/ShapeTrimPath;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/ad;->listeners:Ljava/util/List;

    .line 20
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/ad;->name:Ljava/lang/String;

    .line 21
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->bY()Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    move-result-object v0

    iput-object v0, p0, Ldef/ad;->hr:Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    .line 22
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->ds()Ldef/bj;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bj;->cB()Ldef/af;

    move-result-object v0

    iput-object v0, p0, Ldef/ad;->hs:Ldef/af;

    .line 23
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->dr()Ldef/bj;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bj;->cB()Ldef/af;

    move-result-object v0

    iput-object v0, p0, Ldef/ad;->ht:Ldef/af;

    .line 24
    invoke-virtual {p2}, Lcom/airbnb/lottie/model/content/ShapeTrimPath;->dl()Ldef/bj;

    move-result-object p2

    invoke-virtual {p2}, Ldef/bj;->cB()Ldef/af;

    move-result-object p2

    iput-object p2, p0, Ldef/ad;->hu:Ldef/af;

    .line 26
    iget-object p2, p0, Ldef/ad;->hs:Ldef/af;

    invoke-virtual {p1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 27
    iget-object p2, p0, Ldef/ad;->ht:Ldef/af;

    invoke-virtual {p1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 28
    iget-object p2, p0, Ldef/ad;->hu:Ldef/af;

    invoke-virtual {p1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 30
    iget-object p1, p0, Ldef/ad;->hs:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 31
    iget-object p1, p0, Ldef/ad;->ht:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 32
    iget-object p1, p0, Ldef/ad;->hu:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    return-void
.end method


# virtual methods
.method a(Ldef/af$a;)V
    .locals 1

    .line 50
    iget-object v0, p0, Ldef/ad;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Ljava/util/List;Ljava/util/List;)V
    .locals 0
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

    return-void
.end method

.method public bP()V
    .locals 2

    const/4 v0, 0x0

    .line 36
    :goto_0
    iget-object v1, p0, Ldef/ad;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 37
    iget-object v1, p0, Ldef/ad;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/af$a;

    invoke-interface {v1}, Ldef/af$a;->bP()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method bY()Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;
    .locals 1

    .line 54
    iget-object v0, p0, Ldef/ad;->hr:Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    return-object v0
.end method

.method public bZ()Ldef/af;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Ldef/ad;->hs:Ldef/af;

    return-object v0
.end method

.method public ca()Ldef/af;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Ldef/ad;->ht:Ldef/af;

    return-object v0
.end method

.method public cb()Ldef/af;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Ldef/ad;->hu:Ldef/af;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Ldef/ad;->name:Ljava/lang/String;

    return-object v0
.end method
