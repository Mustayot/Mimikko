.class public Lcom/mimikko/live2d/framework/d;
.super Ljp/live2d/motion/a;
.source "L2DExpressionMotion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/live2d/framework/d$a;
    }
.end annotation


# static fields
.field public static final TYPE_ADD:I = 0x1

.field private static final bMY:Ljava/lang/String; = "DEFAULT"

.field public static final bMZ:I = 0x0

.field public static final bNa:I = 0x2


# instance fields
.field private bNb:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/live2d/framework/d$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljp/live2d/motion/a;-><init>()V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/live2d/framework/d;->bNb:Ljava/util/ArrayList;

    return-void
.end method

.method public static X([B)Lcom/mimikko/live2d/framework/d;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    new-instance v0, Lcom/mimikko/live2d/framework/d;

    invoke-direct {v0}, Lcom/mimikko/live2d/framework/d;-><init>()V

    .line 61
    invoke-static {p0}, Ldef/bvh;->aj([B)Ldef/bvh$a;

    move-result-object p0

    const-string v1, "fade_in"

    .line 64
    invoke-virtual {p0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v1

    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Ldef/bvh$a;->rk(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/framework/d;->rh(I)V

    const-string v1, "fade_out"

    .line 65
    invoke-virtual {p0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v1

    invoke-virtual {v1, v2}, Ldef/bvh$a;->rk(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/framework/d;->ri(I)V

    const-string v1, "params"

    .line 67
    invoke-virtual {p0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v1, "params"

    .line 70
    invoke-virtual {p0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p0

    const/4 v1, 0x0

    .line 71
    invoke-virtual {p0, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 73
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, v0, Lcom/mimikko/live2d/framework/d;->bNb:Ljava/util/ArrayList;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_a

    .line 76
    invoke-virtual {p0, v3}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object v4

    const-string v5, "id"

    .line 77
    invoke-virtual {v4, v5}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v5

    invoke-virtual {v5}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "val"

    .line 78
    invoke-virtual {v4, v6}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v6

    invoke-virtual {v6}, Ldef/bvh$a;->aMi()F

    move-result v6

    const-string v7, "calc"

    .line 82
    invoke-virtual {v4, v7}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v7

    if-eqz v7, :cond_1

    const-string v7, "calc"

    invoke-virtual {v4, v7}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v7

    invoke-virtual {v7}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    const-string v7, "add"

    :goto_1
    const-string v8, "add"

    .line 83
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-eqz v8, :cond_3

    :cond_2
    const/4 v7, 0x1

    goto :goto_2

    :cond_3
    const-string v8, "mult"

    .line 85
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/4 v7, 0x2

    goto :goto_2

    :cond_4
    const-string v8, "set"

    .line 87
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const/4 v7, 0x0

    :goto_2
    const/4 v8, 0x0

    if-ne v7, v10, :cond_6

    const-string v9, "def"

    .line 94
    invoke-virtual {v4, v9}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v9

    if-nez v9, :cond_5

    goto :goto_3

    :cond_5
    const-string v8, "def"

    invoke-virtual {v4, v8}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v4

    invoke-virtual {v4}, Ldef/bvh$a;->aMi()F

    move-result v8

    :goto_3
    sub-float/2addr v6, v8

    goto :goto_5

    :cond_6
    if-ne v7, v9, :cond_9

    const-string v9, "def"

    .line 97
    invoke-virtual {v4, v9}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v9

    const/high16 v10, 0x3f800000    # 1.0f

    if-nez v9, :cond_7

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_7
    const-string v9, "def"

    invoke-virtual {v4, v9}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v4

    invoke-virtual {v4, v8}, Ldef/bvh$a;->bD(F)F

    move-result v4

    :goto_4
    cmpl-float v8, v4, v8

    if-nez v8, :cond_8

    const/high16 v4, 0x3f800000    # 1.0f

    :cond_8
    div-float/2addr v6, v4

    .line 102
    :cond_9
    :goto_5
    new-instance v4, Lcom/mimikko/live2d/framework/d$a;

    invoke-direct {v4}, Lcom/mimikko/live2d/framework/d$a;-><init>()V

    .line 104
    iput-object v5, v4, Lcom/mimikko/live2d/framework/d$a;->id:Ljava/lang/String;

    .line 105
    iput v7, v4, Lcom/mimikko/live2d/framework/d$a;->type:I

    .line 106
    iput v6, v4, Lcom/mimikko/live2d/framework/d$a;->value:F

    .line 108
    iget-object v5, v0, Lcom/mimikko/live2d/framework/d;->bNb:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_a
    return-object v0
.end method

.method private static a(Ldef/bvh$a;Ldef/bvh$a;)Lcom/mimikko/live2d/framework/d;
    .locals 8

    .line 140
    new-instance v0, Lcom/mimikko/live2d/framework/d;

    invoke-direct {v0}, Lcom/mimikko/live2d/framework/d;-><init>()V

    const-string v1, "FADE_IN"

    .line 141
    invoke-virtual {p1, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v1

    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Ldef/bvh$a;->rk(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/framework/d;->rh(I)V

    const-string v1, "FADE_OUT"

    .line 142
    invoke-virtual {p1, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v1

    invoke-virtual {v1, v2}, Ldef/bvh$a;->rk(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/framework/d;->ri(I)V

    const-string v1, "PARAMS"

    .line 144
    invoke-virtual {p0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p0

    const-string v1, "PARAMS"

    .line 145
    invoke-virtual {p1, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    .line 148
    invoke-virtual {p1}, Ldef/bvh$a;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 149
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 151
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 152
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 155
    :cond_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    :goto_1
    if-ltz v1, :cond_1

    .line 156
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 158
    invoke-virtual {p0, v4}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ldef/bvh$a;->bD(F)F

    move-result v5

    .line 159
    invoke-virtual {p1, v4}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v7

    invoke-virtual {v7, v6}, Ldef/bvh$a;->bD(F)F

    move-result v6

    sub-float/2addr v6, v5

    .line 162
    new-instance v5, Lcom/mimikko/live2d/framework/d$a;

    invoke-direct {v5}, Lcom/mimikko/live2d/framework/d$a;-><init>()V

    .line 163
    iput-object v4, v5, Lcom/mimikko/live2d/framework/d$a;->id:Ljava/lang/String;

    .line 164
    iput v3, v5, Lcom/mimikko/live2d/framework/d$a;->type:I

    .line 165
    iput v6, v5, Lcom/mimikko/live2d/framework/d$a;->value:F

    .line 166
    iget-object v4, v0, Lcom/mimikko/live2d/framework/d;->bNb:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    :cond_1
    return-object v0
.end method

.method public static y(Ljava/io/InputStream;)Lcom/mimikko/live2d/framework/d;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
    invoke-static {p0}, Ldef/bvj;->I(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 54
    invoke-static {p0}, Lcom/mimikko/live2d/framework/d;->X([B)Lcom/mimikko/live2d/framework/d;

    move-result-object p0

    return-object p0
.end method

.method public static z(Ljava/io/InputStream;)Ljava/util/HashMap;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljp/live2d/motion/a;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 117
    invoke-static {p0}, Ldef/bvj;->I(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 119
    invoke-static {p0}, Ldef/bvh;->aj([B)Ldef/bvh$a;

    move-result-object p0

    const-string v1, "DEFAULT"

    .line 121
    invoke-virtual {p0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v1

    .line 124
    invoke-virtual {p0}, Ldef/bvh$a;->keySet()Ljava/util/Set;

    move-result-object v2

    .line 125
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "DEFAULT"

    .line 126
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 128
    :cond_0
    invoke-virtual {p0, v3}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v4

    .line 130
    invoke-static {v1, v4}, Lcom/mimikko/live2d/framework/d;->a(Ldef/bvh$a;Ldef/bvh$a;)Lcom/mimikko/live2d/framework/d;

    move-result-object v4

    .line 131
    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public a(Ljp/live2d/ALive2DModel;JFLjp/live2d/motion/d$a;)V
    .locals 2

    .line 39
    iget-object p2, p0, Lcom/mimikko/live2d/framework/d;->bNb:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 p3, 0x1

    sub-int/2addr p2, p3

    :goto_0
    if-ltz p2, :cond_3

    .line 40
    iget-object p5, p0, Lcom/mimikko/live2d/framework/d;->bNb:Ljava/util/ArrayList;

    invoke-virtual {p5, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/mimikko/live2d/framework/d$a;

    .line 41
    iget v0, p5, Lcom/mimikko/live2d/framework/d$a;->type:I

    if-ne v0, p3, :cond_0

    .line 42
    iget-object v0, p5, Lcom/mimikko/live2d/framework/d$a;->id:Ljava/lang/String;

    iget p5, p5, Lcom/mimikko/live2d/framework/d$a;->value:F

    invoke-virtual {p1, v0, p5, p4}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    goto :goto_1

    .line 43
    :cond_0
    iget v0, p5, Lcom/mimikko/live2d/framework/d$a;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 44
    iget-object v0, p5, Lcom/mimikko/live2d/framework/d$a;->id:Ljava/lang/String;

    iget p5, p5, Lcom/mimikko/live2d/framework/d$a;->value:F

    invoke-virtual {p1, v0, p5, p4}, Ljp/live2d/ALive2DModel;->e(Ljava/lang/String;FF)V

    goto :goto_1

    .line 45
    :cond_1
    iget v0, p5, Lcom/mimikko/live2d/framework/d$a;->type:I

    if-nez v0, :cond_2

    .line 46
    iget-object v0, p5, Lcom/mimikko/live2d/framework/d$a;->id:Ljava/lang/String;

    iget p5, p5, Lcom/mimikko/live2d/framework/d$a;->value:F

    invoke-virtual {p1, v0, p5, p4}, Ljp/live2d/ALive2DModel;->c(Ljava/lang/String;FF)V

    :cond_2
    :goto_1
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_3
    return-void
.end method
