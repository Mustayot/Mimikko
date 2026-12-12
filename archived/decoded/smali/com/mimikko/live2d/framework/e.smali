.class public Lcom/mimikko/live2d/framework/e;
.super Ljava/lang/Object;
.source "L2DHitAreas.java"


# instance fields
.field private bNo:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/live2d/framework/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/live2d/framework/e;->bNo:Ljava/util/ArrayList;

    return-void
.end method

.method public static A(Ljava/io/InputStream;)Lcom/mimikko/live2d/framework/e;
    .locals 0

    .line 18
    invoke-static {p0}, Ldef/bvj;->I(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 19
    invoke-static {p0}, Lcom/mimikko/live2d/framework/e;->Y([B)Lcom/mimikko/live2d/framework/e;

    move-result-object p0

    return-object p0
.end method

.method public static Y([B)Lcom/mimikko/live2d/framework/e;
    .locals 7

    .line 23
    new-instance v0, Lcom/mimikko/live2d/framework/e;

    invoke-direct {v0}, Lcom/mimikko/live2d/framework/e;-><init>()V

    .line 25
    invoke-static {p0}, Ldef/bvh;->aj([B)Ldef/bvh$a;

    move-result-object p0

    const-string v1, "hitareas"

    .line 27
    invoke-virtual {p0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p0

    const/4 v1, 0x0

    .line 28
    invoke-virtual {p0, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 31
    invoke-virtual {p0, v2}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object v3

    const-string v4, "action"

    .line 33
    invoke-virtual {v3, v4}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v4

    invoke-virtual {v4}, Ldef/bvh$a;->toInt()I

    move-result v4

    const-string v5, "actionName"

    .line 34
    invoke-virtual {v3, v5}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v5

    invoke-virtual {v5}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "areaId"

    .line 35
    invoke-virtual {v3, v6}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v3

    .line 37
    new-instance v6, Lcom/mimikko/live2d/framework/a;

    invoke-direct {v6, v4, v5, v3}, Lcom/mimikko/live2d/framework/a;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 38
    iget-object v3, v0, Lcom/mimikko/live2d/framework/e;->bNo:Ljava/util/ArrayList;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mimikko/live2d/framework/e;->bNo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public js(I)Lcom/mimikko/live2d/framework/a;
    .locals 1

    if-ltz p1, :cond_0

    .line 49
    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/e;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/live2d/framework/e;->bNo:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/live2d/framework/a;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method
