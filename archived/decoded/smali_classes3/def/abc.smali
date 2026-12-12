.class public Ldef/abc;
.super Ldef/aay;
.source "Mp4TrackImpl.java"


# instance fields
.field private aNE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field

.field baM:Ldef/ux;

.field baN:[Ldef/sl;

.field private baO:Ldef/uk;

.field private baP:[J

.field private baQ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation
.end field

.field private baR:[J

.field private baS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation
.end field

.field private baT:Ldef/abg;

.field private baU:Ldef/us;

.field private handler:Ljava/lang/String;


# direct methods
.method public varargs constructor <init>(Ljava/lang/String;Ldef/ux;[Ldef/sl;)V
    .locals 34

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    .line 58
    invoke-direct/range {p0 .. p1}, Ldef/aay;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 43
    new-array v4, v3, [J

    iput-object v4, v0, Ldef/abc;->baR:[J

    .line 45
    new-instance v4, Ldef/abg;

    invoke-direct {v4}, Ldef/abg;-><init>()V

    iput-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    const/4 v4, 0x0

    .line 47
    iput-object v4, v0, Ldef/abc;->baU:Ldef/us;

    .line 59
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v4

    invoke-virtual {v4}, Ldef/uy;->DK()J

    move-result-wide v4

    .line 60
    new-instance v6, Ldef/wd;

    invoke-direct {v6, v1, v2}, Ldef/wd;-><init>(Ldef/ux;[Ldef/sl;)V

    iput-object v6, v0, Ldef/abc;->aNE:Ljava/util/List;

    .line 61
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->DJ()Ldef/tv;

    move-result-object v6

    invoke-virtual {v6}, Ldef/tv;->CA()Ldef/tx;

    move-result-object v6

    invoke-virtual {v6}, Ldef/tx;->CF()Ldef/um;

    move-result-object v6

    .line 63
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->DJ()Ldef/tv;

    move-result-object v7

    invoke-virtual {v7}, Ldef/tv;->CC()Ldef/tp;

    move-result-object v7

    invoke-virtual {v7}, Ldef/tp;->Cp()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Ldef/abc;->handler:Ljava/lang/String;

    .line 65
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 66
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v0, Ldef/abc;->baQ:Ljava/util/List;

    .line 67
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v0, Ldef/abc;->baS:Ljava/util/List;

    .line 69
    invoke-virtual {v6}, Ldef/um;->Do()Ldef/uv;

    move-result-object v8

    invoke-virtual {v8}, Ldef/uv;->Cg()Ljava/util/List;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 70
    invoke-virtual {v6}, Ldef/um;->Dq()Ldef/ta;

    move-result-object v8

    if-eqz v8, :cond_0

    .line 71
    iget-object v8, v0, Ldef/abc;->baQ:Ljava/util/List;

    invoke-virtual {v6}, Ldef/um;->Dq()Ldef/ta;

    move-result-object v9

    invoke-virtual {v9}, Ldef/ta;->Cg()Ljava/util/List;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 73
    :cond_0
    invoke-virtual {v6}, Ldef/um;->Dr()Ldef/uj;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 74
    iget-object v8, v0, Ldef/abc;->baS:Ljava/util/List;

    invoke-virtual {v6}, Ldef/um;->Dr()Ldef/uj;

    move-result-object v9

    invoke-virtual {v9}, Ldef/uj;->Cg()Ljava/util/List;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 76
    :cond_1
    invoke-virtual {v6}, Ldef/um;->Dp()Ldef/uu;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 77
    invoke-virtual {v6}, Ldef/um;->Dp()Ldef/uu;

    move-result-object v8

    invoke-virtual {v8}, Ldef/uu;->DG()[J

    move-result-object v8

    iput-object v8, v0, Ldef/abc;->baR:[J

    :cond_2
    const-string v8, "subs"

    .line 79
    invoke-static {v6, v8}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v8

    check-cast v8, Ldef/us;

    iput-object v8, v0, Ldef/abc;->baU:Ldef/us;

    .line 82
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 83
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v9

    check-cast v9, Ldef/sv;

    invoke-interface {v9}, Ldef/sv;->BV()Ldef/tb;

    move-result-object v9

    const-class v10, Ldef/vq;

    invoke-interface {v9, v10}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 84
    array-length v9, v2

    const/4 v10, 0x0

    :goto_0
    if-lt v10, v9, :cond_21

    .line 88
    invoke-virtual {v6}, Ldef/um;->Dk()Ldef/uk;

    move-result-object v2

    iput-object v2, v0, Ldef/abc;->baO:Ldef/uk;

    .line 90
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v2

    const-class v9, Ldef/vo;

    invoke-interface {v2, v9}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    .line 91
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    if-lez v9, :cond_1e

    .line 92
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_6

    .line 193
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 194
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 195
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    goto/16 :goto_12

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/vq;

    .line 196
    const-class v3, Ldef/vy;

    invoke-virtual {v2, v3}, Ldef/vq;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_4
    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_2

    :cond_5
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/vy;

    .line 197
    invoke-virtual {v2}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v3

    invoke-virtual {v3}, Ldef/vz;->DK()J

    move-result-wide v10

    cmp-long v3, v10, v4

    if-nez v3, :cond_4

    const-string v3, "sgpd"

    .line 198
    invoke-static {v2, v3}, Ldef/ahf;->b(Ldef/tb;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    const-string v8, "sbgp"

    invoke-static {v2, v8}, Ldef/ahf;->b(Ldef/tb;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    iget-object v8, v0, Ldef/abc;->baC:Ljava/util/Map;

    invoke-direct {v0, v3, v2, v8}, Ldef/abc;->a(Ljava/util/List;Ljava/util/List;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, v0, Ldef/abc;->baC:Ljava/util/Map;

    goto :goto_3

    .line 92
    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/vo;

    .line 93
    const-class v9, Ldef/vw;

    invoke-virtual {v6, v9}, Ldef/vo;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v6

    .line 94
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_7
    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_8

    goto :goto_1

    :cond_8
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/vw;

    .line 95
    invoke-virtual {v6}, Ldef/vw;->DK()J

    move-result-wide v10

    cmp-long v12, v10, v4

    if-nez v12, :cond_7

    .line 96
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v10

    check-cast v10, Ldef/sv;

    invoke-interface {v10}, Ldef/sv;->BV()Ldef/tb;

    move-result-object v10

    const-string v11, "/moof/traf/subs"

    invoke-static {v10, v11}, Ldef/ahf;->b(Ldef/tb;Ljava/lang/String;)Ljava/util/List;

    move-result-object v10

    .line 97
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-lez v10, :cond_9

    .line 98
    new-instance v10, Ldef/us;

    invoke-direct {v10}, Ldef/us;-><init>()V

    iput-object v10, v0, Ldef/abc;->baU:Ldef/us;

    .line 100
    :cond_9
    new-instance v10, Ljava/util/LinkedList;

    invoke-direct {v10}, Ljava/util/LinkedList;-><init>()V

    .line 103
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const-wide/16 v14, 0x1

    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-nez v16, :cond_b

    .line 181
    iget-object v6, v0, Ldef/abc;->baR:[J

    .line 182
    iget-object v11, v0, Ldef/abc;->baR:[J

    array-length v11, v11

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v12

    add-int/2addr v11, v12

    new-array v11, v11, [J

    iput-object v11, v0, Ldef/abc;->baR:[J

    .line 183
    iget-object v11, v0, Ldef/abc;->baR:[J

    array-length v12, v6

    invoke-static {v6, v3, v11, v3, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 184
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    .line 185
    array-length v6, v6

    .line 186
    :goto_6
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_a

    goto :goto_4

    .line 187
    :cond_a
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    .line 188
    iget-object v11, v0, Ldef/abc;->baR:[J

    add-int/lit8 v12, v6, 0x1

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    aput-wide v13, v11, v6

    move v6, v12

    goto :goto_6

    .line 103
    :cond_b
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v12, v16

    check-cast v12, Ldef/vq;

    .line 104
    const-class v13, Ldef/vy;

    invoke-virtual {v12, v13}, Ldef/vq;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v12

    .line 105
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_c
    :goto_7
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_d

    goto :goto_5

    :cond_d
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ldef/vy;

    .line 106
    invoke-virtual {v13}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ldef/vz;->DK()J

    move-result-wide v18

    cmp-long v16, v18, v4

    if-nez v16, :cond_c

    const-string v3, "subs"

    .line 109
    invoke-static {v13, v3}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v3

    check-cast v3, Ldef/us;

    if-eqz v3, :cond_10

    move-wide/from16 v20, v4

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    const/4 v4, 0x0

    int-to-long v11, v4

    sub-long v11, v14, v11

    const-wide/16 v16, 0x1

    sub-long v11, v11, v16

    .line 112
    invoke-virtual {v3}, Ldef/us;->Cg()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_e

    move-object/from16 v24, v2

    goto :goto_a

    :cond_e
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/us$a;

    .line 113
    new-instance v4, Ldef/us$a;

    invoke-direct {v4}, Ldef/us$a;-><init>()V

    move-object/from16 v24, v2

    .line 114
    invoke-virtual {v4}, Ldef/us$a;->DB()Ljava/util/List;

    move-result-object v2

    move-object/from16 v25, v3

    invoke-virtual {v5}, Ldef/us$a;->DB()Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const-wide/16 v2, 0x0

    cmp-long v16, v11, v2

    if-eqz v16, :cond_f

    .line 116
    invoke-virtual {v5}, Ldef/us$a;->Dz()J

    move-result-wide v18

    add-long v11, v11, v18

    invoke-virtual {v4, v11, v12}, Ldef/us$a;->aq(J)V

    move-wide v11, v2

    goto :goto_9

    .line 119
    :cond_f
    invoke-virtual {v5}, Ldef/us$a;->Dz()J

    move-result-wide v2

    invoke-virtual {v4, v2, v3}, Ldef/us$a;->aq(J)V

    .line 121
    :goto_9
    iget-object v2, v0, Ldef/abc;->baU:Ldef/us;

    invoke-virtual {v2}, Ldef/us;->Cg()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v24

    move-object/from16 v3, v25

    const/4 v4, 0x0

    goto :goto_8

    :cond_10
    move-object/from16 v24, v2

    move-wide/from16 v20, v4

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    .line 125
    :goto_a
    const-class v2, Ldef/wb;

    invoke-virtual {v13, v2}, Ldef/vy;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    .line 126
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_11

    move-wide/from16 v4, v20

    move-object/from16 v11, v22

    move-object/from16 v12, v23

    move-object/from16 v2, v24

    const/4 v3, 0x0

    goto/16 :goto_7

    :cond_11
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/wb;

    .line 127
    invoke-virtual {v3}, Ldef/wb;->BV()Ldef/tb;

    move-result-object v4

    check-cast v4, Ldef/vy;

    invoke-virtual {v4}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v4

    .line 129
    invoke-virtual {v3}, Ldef/wb;->Cg()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v11, 0x1

    const/4 v12, 0x1

    :goto_c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_12

    goto :goto_b

    :cond_12
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ldef/wb$a;

    .line 130
    invoke-virtual {v3}, Ldef/wb;->EV()Z

    move-result v16

    if-eqz v16, :cond_15

    .line 131
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v16

    if-eqz v16, :cond_14

    .line 132
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v16

    move-object/from16 v26, v2

    add-int/lit8 v2, v16, -0x1

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/uv$a;

    invoke-virtual {v2}, Ldef/uv$a;->DH()J

    move-result-wide v18

    invoke-virtual {v13}, Ldef/wb$a;->Fa()J

    move-result-wide v27

    cmp-long v2, v18, v27

    if-eqz v2, :cond_13

    goto :goto_d

    .line 135
    :cond_13
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v11

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/uv$a;

    .line 136
    invoke-virtual {v2}, Ldef/uv$a;->getCount()J

    move-result-wide v18

    move-object/from16 v30, v8

    move-object/from16 v31, v9

    move/from16 v29, v12

    const-wide/16 v11, 0x1

    add-long v8, v18, v11

    invoke-virtual {v2, v8, v9}, Ldef/uv$a;->at(J)V

    goto :goto_e

    :cond_14
    move-object/from16 v26, v2

    :goto_d
    move-object/from16 v30, v8

    move-object/from16 v31, v9

    move/from16 v29, v12

    const-wide/16 v11, 0x1

    .line 133
    new-instance v2, Ldef/uv$a;

    invoke-virtual {v13}, Ldef/wb$a;->Fa()J

    move-result-wide v8

    invoke-direct {v2, v11, v12, v8, v9}, Ldef/uv$a;-><init>(JJ)V

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_15
    move-object/from16 v26, v2

    move-object/from16 v30, v8

    move-object/from16 v31, v9

    move/from16 v29, v12

    const-wide/16 v11, 0x1

    .line 139
    invoke-virtual {v4}, Ldef/vz;->ED()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 140
    new-instance v2, Ldef/uv$a;

    invoke-virtual {v4}, Ldef/vz;->Ev()J

    move-result-wide v8

    invoke-direct {v2, v11, v12, v8, v9}, Ldef/uv$a;-><init>(JJ)V

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 142
    :cond_16
    new-instance v2, Ldef/uv$a;

    invoke-virtual {v6}, Ldef/vw;->Ev()J

    move-result-wide v8

    invoke-direct {v2, v11, v12, v8, v9}, Ldef/uv$a;-><init>(JJ)V

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 146
    :goto_e
    invoke-virtual {v3}, Ldef/wb;->EX()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 147
    iget-object v2, v0, Ldef/abc;->baQ:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_18

    .line 148
    iget-object v2, v0, Ldef/abc;->baQ:Ljava/util/List;

    iget-object v8, v0, Ldef/abc;->baQ:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/ta$a;

    invoke-virtual {v2}, Ldef/ta$a;->getOffset()I

    move-result v2

    int-to-long v8, v2

    invoke-virtual {v13}, Ldef/wb$a;->Fc()J

    move-result-wide v11

    cmp-long v2, v8, v11

    if-eqz v2, :cond_17

    goto :goto_f

    .line 151
    :cond_17
    iget-object v2, v0, Ldef/abc;->baQ:Ljava/util/List;

    iget-object v8, v0, Ldef/abc;->baQ:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/ta$a;

    .line 152
    invoke-virtual {v2}, Ldef/ta$a;->getCount()I

    move-result v8

    add-int/2addr v8, v9

    invoke-virtual {v2, v8}, Ldef/ta$a;->setCount(I)V

    goto :goto_10

    :cond_18
    :goto_f
    const/4 v9, 0x1

    .line 149
    iget-object v2, v0, Ldef/abc;->baQ:Ljava/util/List;

    new-instance v8, Ldef/ta$a;

    invoke-virtual {v13}, Ldef/wb$a;->Fc()J

    move-result-wide v11

    invoke-static {v11, v12}, Ldef/agv;->bA(J)I

    move-result v11

    invoke-direct {v8, v9, v11}, Ldef/ta$a;-><init>(II)V

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_19
    const/4 v9, 0x1

    .line 156
    :goto_10
    invoke-virtual {v3}, Ldef/wb;->EW()Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 157
    invoke-virtual {v13}, Ldef/wb$a;->Fb()Ldef/vu;

    move-result-object v2

    goto :goto_11

    :cond_1a
    if-eqz v29, :cond_1b

    .line 159
    invoke-virtual {v3}, Ldef/wb;->ET()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 160
    invoke-virtual {v3}, Ldef/wb;->EZ()Ldef/vu;

    move-result-object v2

    goto :goto_11

    .line 162
    :cond_1b
    invoke-virtual {v4}, Ldef/vz;->EF()Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 163
    invoke-virtual {v4}, Ldef/vz;->Ex()Ldef/vu;

    move-result-object v2

    goto :goto_11

    .line 165
    :cond_1c
    invoke-virtual {v6}, Ldef/vw;->Ex()Ldef/vu;

    move-result-object v2

    :goto_11
    if-eqz v2, :cond_1d

    .line 169
    invoke-virtual {v2}, Ldef/vu;->Es()Z

    move-result v2

    if-nez v2, :cond_1d

    .line 171
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1d
    const/4 v2, 0x0

    const-wide/16 v11, 0x1

    add-long/2addr v14, v11

    move-object/from16 v2, v26

    move-object/from16 v8, v30

    move-object/from16 v9, v31

    const/4 v11, 0x1

    const/4 v12, 0x0

    goto/16 :goto_c

    .line 203
    :cond_1e
    const-class v2, Ldef/afn;

    invoke-virtual {v6, v2}, Ldef/um;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    const-class v3, Ldef/afo;

    invoke-virtual {v6, v3}, Ldef/um;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v3

    iget-object v4, v0, Ldef/abc;->baC:Ljava/util/Map;

    invoke-direct {v0, v2, v3, v4}, Ldef/abc;->a(Ljava/util/List;Ljava/util/List;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, v0, Ldef/abc;->baC:Ljava/util/Map;

    .line 206
    :goto_12
    invoke-static {v7}, Ldef/uv;->H(Ljava/util/List;)[J

    move-result-object v2

    iput-object v2, v0, Ldef/abc;->baP:[J

    .line 208
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->DJ()Ldef/tv;

    move-result-object v2

    invoke-virtual {v2}, Ldef/tv;->CB()Ldef/tw;

    move-result-object v2

    .line 209
    invoke-virtual/range {p2 .. p2}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v3

    .line 211
    iget-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    invoke-virtual {v3}, Ldef/uy;->DK()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ldef/abg;->av(J)V

    .line 212
    iget-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    invoke-virtual {v2}, Ldef/tw;->getCreationTime()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v4, v5}, Ldef/abg;->setCreationTime(Ljava/util/Date;)V

    .line 213
    iget-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    invoke-virtual {v2}, Ldef/tw;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ldef/abg;->setLanguage(Ljava/lang/String;)V

    .line 215
    iget-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    invoke-virtual {v2}, Ldef/tw;->CD()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v4, v5}, Ldef/abg;->b(Ljava/util/Date;)V

    .line 216
    iget-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    invoke-virtual {v2}, Ldef/tw;->CE()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ldef/abg;->ai(J)V

    .line 217
    iget-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    invoke-virtual {v3}, Ldef/uy;->DM()D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ldef/abg;->m(D)V

    .line 218
    iget-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    invoke-virtual {v3}, Ldef/uy;->cw()D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ldef/abg;->l(D)V

    .line 219
    iget-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    invoke-virtual {v3}, Ldef/uy;->getLayer()I

    move-result v5

    invoke-virtual {v4, v5}, Ldef/abg;->dI(I)V

    .line 220
    iget-object v4, v0, Ldef/abc;->baT:Ldef/abg;

    invoke-virtual {v3}, Ldef/uy;->CK()Ldef/ahe;

    move-result-object v3

    invoke-virtual {v4, v3}, Ldef/abg;->a(Ldef/ahe;)V

    const-string v3, "edts/elst"

    .line 221
    invoke-static {v1, v3}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v3

    check-cast v3, Ldef/tj;

    const-string v4, "../mvhd"

    .line 222
    invoke-static {v1, v4}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v1

    check-cast v1, Ldef/ua;

    if-eqz v3, :cond_20

    .line 224
    invoke-virtual {v3}, Ldef/tj;->Cg()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1f

    goto :goto_14

    :cond_1f
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/tj$a;

    .line 225
    iget-object v5, v0, Ldef/abc;->baB:Ljava/util/List;

    new-instance v15, Ldef/aba;

    invoke-virtual {v4}, Ldef/tj$a;->Ck()J

    move-result-wide v7

    invoke-virtual {v2}, Ldef/tw;->CE()J

    move-result-wide v9

    invoke-virtual {v4}, Ldef/tj$a;->Cl()D

    move-result-wide v11

    invoke-virtual {v4}, Ldef/tj$a;->Cj()J

    move-result-wide v13

    long-to-double v13, v13

    move-object/from16 v32, v2

    move-object/from16 v33, v3

    invoke-virtual {v1}, Ldef/ua;->CE()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v13, v2

    move-object v6, v15

    invoke-direct/range {v6 .. v14}, Ldef/aba;-><init>(JJDD)V

    invoke-interface {v5, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v32

    move-object/from16 v3, v33

    goto :goto_13

    :cond_20
    :goto_14
    return-void

    :cond_21
    move-wide/from16 v20, v4

    move-object/from16 v30, v8

    .line 84
    aget-object v3, v2, v10

    .line 85
    const-class v4, Ldef/vq;

    invoke-virtual {v3, v4}, Ldef/sl;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v3

    move-object/from16 v4, v30

    invoke-interface {v4, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v10, v10, 0x1

    move-object v8, v4

    move-wide/from16 v4, v20

    const/4 v3, 0x0

    goto/16 :goto_0
.end method

.method private a(Ljava/util/List;Ljava/util/List;Ljava/util/Map;)Ljava/util/Map;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/afn;",
            ">;",
            "Ljava/util/List<",
            "Ldef/afo;",
            ">;",
            "Ljava/util/Map<",
            "Ldef/afk;",
            "[J>;)",
            "Ljava/util/Map<",
            "Ldef/afk;",
            "[J>;"
        }
    .end annotation

    move-object/from16 v0, p3

    .line 233
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    return-object v0

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/afn;

    .line 235
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_3

    if-eqz v6, :cond_2

    goto :goto_0

    .line 261
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Could not find SampleToGroupBox for "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ldef/afn;->NE()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/afk;

    invoke-virtual {v2}, Ldef/afk;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 235
    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/afo;

    .line 236
    invoke-virtual {v7}, Ldef/afo;->NF()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Ldef/afn;->NE()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/afk;

    invoke-virtual {v9}, Ldef/afk;->getType()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 239
    invoke-virtual {v7}, Ldef/afo;->Cg()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v6, 0x0

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_4

    const/4 v6, 0x1

    goto :goto_1

    :cond_4
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/afo$a;

    .line 240
    invoke-virtual {v8}, Ldef/afo$a;->NH()I

    move-result v9

    if-lez v9, :cond_7

    .line 241
    invoke-virtual {v2}, Ldef/afn;->NE()Ljava/util/List;

    move-result-object v9

    invoke-virtual {v8}, Ldef/afo$a;->NH()I

    move-result v10

    sub-int/2addr v10, v4

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/afk;

    .line 242
    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [J

    if-nez v10, :cond_5

    .line 244
    new-array v10, v5, [J

    .line 247
    :cond_5
    invoke-virtual {v8}, Ldef/afo$a;->Di()J

    move-result-wide v11

    invoke-static {v11, v12}, Ldef/agv;->bA(J)I

    move-result v11

    array-length v12, v10

    add-int/2addr v11, v12

    new-array v11, v11, [J

    .line 248
    array-length v12, v10

    invoke-static {v10, v5, v11, v5, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v12, 0x0

    :goto_3
    int-to-long v13, v12

    .line 249
    invoke-virtual {v8}, Ldef/afo$a;->Di()J

    move-result-wide v15

    cmp-long v17, v13, v15

    if-ltz v17, :cond_6

    .line 252
    invoke-interface {v0, v9, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 250
    :cond_6
    array-length v13, v10

    add-int/2addr v13, v12

    add-int v14, v6, v12

    int-to-long v14, v14

    aput-wide v14, v11, v13

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_7
    :goto_4
    int-to-long v9, v6

    .line 255
    invoke-virtual {v8}, Ldef/afo$a;->Di()J

    move-result-wide v11

    add-long/2addr v9, v11

    long-to-int v6, v9

    goto :goto_2
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 288
    iget-object v0, p0, Ldef/abc;->baO:Ldef/uk;

    return-object v0
.end method

.method public JJ()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    .line 292
    iget-object v0, p0, Ldef/abc;->baQ:Ljava/util/List;

    return-object v0
.end method

.method public JK()[J
    .locals 2

    .line 296
    iget-object v0, p0, Ldef/abc;->baR:[J

    array-length v0, v0

    iget-object v1, p0, Ldef/abc;->aNE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 299
    :cond_0
    iget-object v0, p0, Ldef/abc;->baR:[J

    return-object v0
.end method

.method public JL()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation

    .line 304
    iget-object v0, p0, Ldef/abc;->baS:Ljava/util/List;

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    .line 316
    iget-object v0, p0, Ldef/abc;->baU:Ldef/us;

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 280
    iget-object v0, p0, Ldef/abc;->aNE:Ljava/util/List;

    return-object v0
.end method

.method public declared-synchronized JZ()[J
    .locals 1

    monitor-enter p0

    .line 284
    :try_start_0
    iget-object v0, p0, Ldef/abc;->baP:[J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 308
    iget-object v0, p0, Ldef/abc;->baT:Ldef/abg;

    return-object v0
.end method

.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 268
    iget-object v0, p0, Ldef/abc;->baM:Ldef/ux;

    invoke-virtual {v0}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v0

    .line 269
    instance-of v1, v0, Ldef/aao;

    if-eqz v1, :cond_0

    .line 270
    check-cast v0, Ldef/aao;

    invoke-virtual {v0}, Ldef/aao;->close()V

    .line 272
    :cond_0
    iget-object v0, p0, Ldef/abc;->baN:[Ldef/sl;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_1

    return-void

    :cond_1
    aget-object v3, v0, v2

    .line 273
    invoke-virtual {v3}, Ldef/sl;->close()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    .line 312
    iget-object v0, p0, Ldef/abc;->handler:Ljava/lang/String;

    return-object v0
.end method
