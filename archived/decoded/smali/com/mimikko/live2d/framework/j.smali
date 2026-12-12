.class public Lcom/mimikko/live2d/framework/j;
.super Ljava/lang/Object;
.source "L2DPhysics.java"


# instance fields
.field private bMX:J

.field private bNu:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljp/live2d/physics/PhysicsHair;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/live2d/framework/j;->bNu:Ljava/util/ArrayList;

    .line 29
    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/live2d/framework/j;->bMX:J

    return-void
.end method

.method public static B(Ljava/io/InputStream;)Lcom/mimikko/live2d/framework/j;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    invoke-static {p0}, Ldef/bvj;->I(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 43
    invoke-static {p0}, Lcom/mimikko/live2d/framework/j;->Z([B)Lcom/mimikko/live2d/framework/j;

    move-result-object p0

    return-object p0
.end method

.method public static Z([B)Lcom/mimikko/live2d/framework/j;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    new-instance v0, Lcom/mimikko/live2d/framework/j;

    invoke-direct {v0}, Lcom/mimikko/live2d/framework/j;-><init>()V

    .line 51
    invoke-static/range {p0 .. p0}, Ldef/bvh;->aj([B)Ldef/bvh$a;

    move-result-object v1

    const-string v2, "physics_hair"

    .line 54
    invoke-virtual {v1, v2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v1

    const/4 v2, 0x0

    .line 55
    invoke-virtual {v1, v2}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_7

    .line 58
    invoke-virtual {v1, v5}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object v6

    .line 60
    new-instance v7, Ljp/live2d/physics/PhysicsHair;

    invoke-direct {v7}, Ljp/live2d/physics/PhysicsHair;-><init>()V

    const-string v8, "setup"

    .line 62
    invoke-virtual {v6, v8}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v8

    const-string v9, "length"

    .line 64
    invoke-virtual {v8, v9}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v9

    invoke-virtual {v9}, Ldef/bvh$a;->aMi()F

    move-result v9

    const-string v10, "regist"

    .line 66
    invoke-virtual {v8, v10}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v10

    invoke-virtual {v10}, Ldef/bvh$a;->aMi()F

    move-result v10

    const-string v11, "mass"

    .line 68
    invoke-virtual {v8, v11}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v8

    invoke-virtual {v8}, Ldef/bvh$a;->aMi()F

    move-result v8

    .line 69
    invoke-virtual {v7, v9, v10, v8}, Ljp/live2d/physics/PhysicsHair;->q(FFF)V

    const-string v8, "src"

    .line 72
    invoke-virtual {v6, v8}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v8

    .line 73
    invoke-virtual {v8, v2}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_1
    const/4 v11, 0x1

    if-ge v10, v9, :cond_3

    .line 75
    invoke-virtual {v8, v10}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object v12

    const-string v13, "id"

    .line 76
    invoke-virtual {v12, v13}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v13

    invoke-virtual {v13}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v13

    .line 77
    sget-object v14, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_X:Ljp/live2d/physics/PhysicsHair$Src;

    const-string v15, "ptype"

    .line 78
    invoke-virtual {v12, v15}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v15

    invoke-virtual {v15}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v15

    const-string v2, "x"

    .line 79
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 80
    sget-object v14, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_X:Ljp/live2d/physics/PhysicsHair$Src;

    goto :goto_2

    :cond_0
    const-string v2, "y"

    .line 81
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 82
    sget-object v14, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_Y:Ljp/live2d/physics/PhysicsHair$Src;

    goto :goto_2

    :cond_1
    const-string v2, "angle"

    .line 83
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 84
    sget-object v14, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_G_ANGLE:Ljp/live2d/physics/PhysicsHair$Src;

    goto :goto_2

    :cond_2
    const-string v2, "live2d"

    .line 86
    new-array v11, v11, [Ljava/lang/Object;

    const-string v15, "Invalid parameter:PhysicsHair.Src"

    aput-object v15, v11, v4

    invoke-static {v2, v11}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2
    const-string v2, "scale"

    .line 89
    invoke-virtual {v12, v2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bvh$a;->aMi()F

    move-result v2

    const-string v11, "weight"

    .line 90
    invoke-virtual {v12, v11}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v11

    invoke-virtual {v11}, Ldef/bvh$a;->aMi()F

    move-result v11

    .line 91
    invoke-virtual {v7, v14, v13, v2, v11}, Ljp/live2d/physics/PhysicsHair;->a(Ljp/live2d/physics/PhysicsHair$Src;Ljava/lang/String;FF)V

    add-int/lit8 v10, v10, 0x1

    const/4 v2, 0x0

    goto :goto_1

    :cond_3
    const-string v2, "targets"

    .line 95
    invoke-virtual {v6, v2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v2

    const/4 v6, 0x0

    .line 96
    invoke-virtual {v2, v6}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_3
    if-ge v9, v8, :cond_6

    .line 98
    invoke-virtual {v2, v9}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object v10

    const-string v12, "id"

    .line 99
    invoke-virtual {v10, v12}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v12

    invoke-virtual {v12}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v12

    .line 100
    sget-object v13, Ljp/live2d/physics/PhysicsHair$Target;->TARGET_FROM_ANGLE:Ljp/live2d/physics/PhysicsHair$Target;

    const-string v14, "ptype"

    .line 101
    invoke-virtual {v10, v14}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v14

    invoke-virtual {v14}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v14

    const-string v15, "angle"

    .line 102
    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_4

    .line 103
    sget-object v13, Ljp/live2d/physics/PhysicsHair$Target;->TARGET_FROM_ANGLE:Ljp/live2d/physics/PhysicsHair$Target;

    goto :goto_4

    :cond_4
    const-string v15, "angle_v"

    .line 104
    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 105
    sget-object v13, Ljp/live2d/physics/PhysicsHair$Target;->TARGET_FROM_ANGLE_V:Ljp/live2d/physics/PhysicsHair$Target;

    goto :goto_4

    :cond_5
    const-string v14, "live2d"

    .line 107
    new-array v15, v11, [Ljava/lang/Object;

    const-string v16, "Invalid parameter:PhysicsHair.Target"

    aput-object v16, v15, v4

    invoke-static {v14, v15}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_4
    const-string v14, "scale"

    .line 110
    invoke-virtual {v10, v14}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v14

    invoke-virtual {v14}, Ldef/bvh$a;->aMi()F

    move-result v14

    const-string v15, "weight"

    .line 111
    invoke-virtual {v10, v15}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v10

    invoke-virtual {v10}, Ldef/bvh$a;->aMi()F

    move-result v10

    .line 112
    invoke-virtual {v7, v13, v12, v14, v10}, Ljp/live2d/physics/PhysicsHair;->a(Ljp/live2d/physics/PhysicsHair$Target;Ljava/lang/String;FF)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 116
    :cond_6
    iget-object v2, v0, Lcom/mimikko/live2d/framework/j;->bNu:Ljava/util/ArrayList;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move-object v2, v6

    goto/16 :goto_0

    :cond_7
    return-object v0
.end method


# virtual methods
.method public a(Ljp/live2d/ALive2DModel;)V
    .locals 4

    .line 34
    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/mimikko/live2d/framework/j;->bMX:J

    sub-long/2addr v0, v2

    const/4 v2, 0x0

    .line 35
    :goto_0
    iget-object v3, p0, Lcom/mimikko/live2d/framework/j;->bNu:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 36
    iget-object v3, p0, Lcom/mimikko/live2d/framework/j;->bNu:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljp/live2d/physics/PhysicsHair;

    invoke-virtual {v3, p1, v0, v1}, Ljp/live2d/physics/PhysicsHair;->a(Ljp/live2d/ALive2DModel;J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
