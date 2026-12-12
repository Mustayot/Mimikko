.class public Lcom/mimikko/mimikkoui/launcher3/customization/model/f;
.super Lcom/android/launcher3/model/i;
.source "MimikkoLoaderTask.java"


# static fields
.field public static final cqW:Z = false


# instance fields
.field private cqX:Lcom/mimikko/mimikkoui/launcher3/customization/model/a;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/b;Lcom/android/launcher3/model/c;Lcom/android/launcher3/model/h;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/launcher3/model/i;-><init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/b;Lcom/android/launcher3/model/c;Lcom/android/launcher3/model/h;)V

    .line 98
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->ky()Lcom/mimikko/mimikkoui/launcher3/customization/model/a;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->cqX:Lcom/mimikko/mimikkoui/launcher3/customization/model/a;

    return-void
.end method

.method private a(Landroid/util/Pair;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "[I>;)V"
        }
    .end annotation

    const-string v0, "LoaderTask#addSystemAppFolder"

    .line 884
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 885
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 886
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, [I

    const-wide/16 v0, 0x0

    cmp-long v2, v9, v0

    if-ltz v2, :cond_a

    const/4 v0, 0x0

    .line 887
    aget v1, p1, v0

    if-ltz v1, :cond_a

    const/4 v1, 0x1

    aget v2, p1, v1

    if-gez v2, :cond_0

    goto/16 :goto_5

    .line 890
    :cond_0
    invoke-static {}, Lcom/android/launcher3/compat/r;->oY()Landroid/os/UserHandle;

    move-result-object v2

    .line 891
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xo:Lcom/android/launcher3/compat/i;

    const/4 v4, 0x0

    .line 892
    invoke-static {}, Lcom/android/launcher3/compat/r;->oY()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/android/launcher3/compat/i;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 893
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_4

    .line 896
    :cond_1
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 897
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v5, v5, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v5}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 898
    :cond_2
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 899
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/aa;

    .line 900
    invoke-virtual {v6}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 902
    invoke-virtual {v4, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 905
    :cond_3
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v5}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 907
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 908
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/compat/f;

    .line 909
    invoke-virtual {v6}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    if-eqz v7, :cond_4

    .line 910
    invoke-virtual {v4, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 911
    invoke-virtual {v7}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Ldef/bgp;->U(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 912
    new-instance v7, Lcom/android/launcher3/e;

    invoke-direct {v7, v5, v6, v2}, Lcom/android/launcher3/e;-><init>(Landroid/content/Context;Lcom/android/launcher3/compat/f;Landroid/os/UserHandle;)V

    .line 913
    iget-object v8, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->pk:Lcom/android/launcher3/t;

    invoke-virtual {v8, v7, v6, v1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Lcom/android/launcher3/compat/f;Z)V

    .line 914
    invoke-virtual {v7}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 917
    :cond_5
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string p1, "LoaderTask"

    const-string v0, "system app is empty"

    .line 918
    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 922
    :cond_6
    new-instance v12, Lcom/android/launcher3/q;

    invoke-direct {v12}, Lcom/android/launcher3/q;-><init>()V

    .line 923
    sget v2, Lcom/android/launcher3/ba$q;->mimikko_default_folder_system_app:I

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v12, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    .line 924
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/bb;

    .line 925
    invoke-virtual {v12, v3, v0}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/bb;Z)V

    goto :goto_2

    .line 928
    :cond_7
    new-instance v13, Lcom/android/launcher3/model/j;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    invoke-direct {v13, v5, v2, v0}, Lcom/android/launcher3/model/j;-><init>(Landroid/content/Context;Lcom/android/launcher3/model/c;Z)V

    const-wide/16 v3, -0x64

    .line 929
    aget v7, p1, v0

    aget v8, p1, v1

    move-object v1, v13

    move-object v2, v12

    move-wide v5, v9

    invoke-virtual/range {v1 .. v8}, Lcom/android/launcher3/model/j;->b(Lcom/android/launcher3/aa;JJII)V

    .line 930
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/launcher3/bb;

    .line 931
    iget-wide v3, v12, Lcom/android/launcher3/q;->id:J

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, v13

    move-wide v5, v9

    invoke-virtual/range {v1 .. v8}, Lcom/android/launcher3/model/j;->b(Lcom/android/launcher3/aa;JJII)V

    goto :goto_3

    :cond_8
    const-string p1, "LoaderTask#addSystemAppFolder"

    .line 933
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void

    :cond_9
    :goto_4
    return-void

    :cond_a
    :goto_5
    return-void
.end method

.method private a(Z[I[I[[Lcom/android/launcher3/aa;II)Z
    .locals 5

    const/4 v0, 0x1

    .line 855
    aget v1, p3, v0

    mul-int v1, v1, p5

    const/4 v2, 0x0

    aget v3, p3, v2

    add-int/2addr v1, v3

    .line 856
    aget v3, p2, v0

    mul-int v3, v3, p5

    aget v4, p2, v2

    add-int/2addr v3, v4

    if-ge v1, v3, :cond_0

    if-nez p1, :cond_1

    :cond_0
    if-le v1, v3, :cond_2

    if-nez p1, :cond_2

    .line 859
    :cond_1
    aget v1, p2, v2

    aput v1, p3, v2

    .line 860
    aget p2, p2, v0

    aput p2, p3, v0

    .line 863
    :cond_2
    aget p2, p3, v0

    if-eqz p1, :cond_3

    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, -0x1

    :goto_0
    if-ge p2, p6, :cond_8

    if-ltz p2, :cond_8

    .line 866
    aget v3, p3, v0

    if-eq p2, v3, :cond_5

    if-eqz p1, :cond_4

    const/4 v3, 0x0

    goto :goto_1

    :cond_4
    add-int/lit8 v3, p5, -0x1

    goto :goto_1

    :cond_5
    aget v3, p3, v2

    :goto_1
    if-ge v3, p5, :cond_7

    if-ltz v3, :cond_7

    .line 868
    aget-object v4, p4, v3

    aget-object v4, v4, p2

    .line 869
    invoke-direct {p0, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->x(Lcom/android/launcher3/aa;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 870
    aput v3, p3, v2

    .line 871
    aput p2, p3, v0

    return v0

    :cond_6
    add-int/2addr v3, v1

    goto :goto_1

    :cond_7
    add-int/2addr p2, v1

    goto :goto_0

    :cond_8
    return v2
.end method

.method private alB()Landroid/util/Pair;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "[I>;"
        }
    .end annotation

    move-object/from16 v7, p0

    .line 773
    new-instance v8, Lcom/android/launcher3/util/n;

    invoke-direct {v8}, Lcom/android/launcher3/util/n;-><init>()V

    .line 774
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, v7, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v1, v1, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 775
    iget-object v1, v7, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v1, v1, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 777
    iget-object v1, v7, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v1}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v1

    .line 778
    iget v9, v1, Lcom/android/launcher3/y;->numColumns:I

    .line 779
    iget v10, v1, Lcom/android/launcher3/y;->numRows:I

    .line 780
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 781
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-wide/16 v11, -0x64

    const/4 v2, 0x2

    if-eqz v1, :cond_4

    .line 782
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/aa;

    .line 783
    iget-wide v3, v1, Lcom/android/launcher3/aa;->tH:J

    cmp-long v5, v3, v11

    if-eqz v5, :cond_1

    iget v3, v1, Lcom/android/launcher3/aa;->ze:I

    if-ne v3, v2, :cond_0

    .line 785
    :cond_1
    iget-wide v2, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v8, v2, v3}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Lcom/android/launcher3/aa;

    if-nez v2, :cond_2

    add-int/lit8 v2, v9, 0x1

    add-int/lit8 v3, v10, 0x1

    .line 787
    filled-new-array {v2, v3}, [I

    move-result-object v2

    const-class v3, Lcom/android/launcher3/aa;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Lcom/android/launcher3/aa;

    .line 788
    iget-wide v3, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v8, v3, v4, v2}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 790
    :cond_2
    iget v3, v1, Lcom/android/launcher3/aa;->tN:I

    :goto_0
    iget v4, v1, Lcom/android/launcher3/aa;->tN:I

    iget v5, v1, Lcom/android/launcher3/aa;->spanX:I

    add-int/2addr v4, v5

    if-ge v3, v4, :cond_0

    .line 791
    iget v4, v1, Lcom/android/launcher3/aa;->tO:I

    :goto_1
    iget v5, v1, Lcom/android/launcher3/aa;->tO:I

    iget v6, v1, Lcom/android/launcher3/aa;->spanY:I

    add-int/2addr v5, v6

    if-ge v4, v5, :cond_3

    .line 792
    aget-object v5, v2, v3

    aput-object v1, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 797
    :cond_4
    iget-object v0, v7, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v0, v0, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    .line 798
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 799
    new-array v14, v2, [I

    .line 800
    new-array v15, v2, [I

    const-wide/16 v1, 0x0

    .line 802
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_2
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_a

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 803
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v8, v3, v4}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, [[Lcom/android/launcher3/aa;

    if-nez v17, :cond_5

    const-string v3, "LoaderTask"

    .line 805
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "reorderScreenItems occupied not contain this page screenId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 808
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    aput v6, v14, v6

    const/16 v20, 0x1

    aput v6, v14, v20

    .line 813
    aget v0, v14, v6

    aput v0, v15, v6

    .line 814
    aget v0, v14, v20

    aput v0, v15, v20

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v10, :cond_9

    if-ltz v5, :cond_9

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v9, :cond_8

    if-ltz v4, :cond_8

    .line 821
    aget-object v0, v17, v4

    aget-object v0, v0, v5

    if-nez v0, :cond_7

    aput v4, v14, v6

    aput v5, v14, v20

    const/4 v1, 0x1

    move-object/from16 v0, p0

    move-object v2, v14

    move-object v3, v15

    move v11, v4

    move-object/from16 v4, v17

    move v12, v5

    move v5, v9

    move-object/from16 v21, v8

    const/4 v8, 0x0

    move v6, v10

    .line 825
    invoke-direct/range {v0 .. v6}, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->a(Z[I[I[[Lcom/android/launcher3/aa;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 827
    aget v0, v15, v8

    .line 828
    aget v1, v15, v20

    .line 829
    aget-object v2, v17, v0

    aget-object v2, v2, v1

    .line 830
    aget-object v0, v17, v0

    const/4 v3, 0x0

    aput-object v3, v0, v1

    .line 831
    aget-object v0, v17, v11

    aput-object v2, v0, v12

    const-wide/16 v3, -0x64

    .line 832
    iput-wide v3, v2, Lcom/android/launcher3/aa;->tH:J

    .line 833
    iput v11, v2, Lcom/android/launcher3/aa;->tN:I

    .line 834
    iput v12, v2, Lcom/android/launcher3/aa;->tO:I

    .line 835
    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_6
    const-wide/16 v3, -0x64

    goto :goto_6

    :cond_7
    move-object/from16 v21, v8

    const/4 v8, 0x0

    move-wide/from16 v22, v11

    move v11, v4

    move v12, v5

    move-wide/from16 v3, v22

    :goto_5
    add-int/lit8 v0, v11, 0x1

    move v5, v12

    move-object/from16 v8, v21

    const/4 v6, 0x0

    move-wide v11, v3

    move v4, v0

    goto :goto_4

    :cond_8
    move-object/from16 v21, v8

    move-wide v3, v11

    const/4 v8, 0x0

    move v12, v5

    add-int/lit8 v5, v12, 0x1

    move-wide v11, v3

    move-object/from16 v8, v21

    const/4 v6, 0x0

    goto :goto_3

    :cond_9
    move-object/from16 v21, v8

    move-wide v3, v11

    :goto_6
    move-wide v11, v3

    move-wide/from16 v1, v18

    move-object/from16 v8, v21

    goto/16 :goto_2

    :cond_a
    const/4 v8, 0x0

    .line 844
    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 845
    new-instance v0, Lcom/android/launcher3/model/j;

    iget-object v3, v7, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v3}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v7, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    invoke-direct {v0, v3, v4, v8}, Lcom/android/launcher3/model/j;-><init>(Landroid/content/Context;Lcom/android/launcher3/model/c;Z)V

    .line 846
    invoke-virtual {v0, v13}, Lcom/android/launcher3/model/j;->o(Ljava/util/ArrayList;)V

    .line 848
    :cond_b
    new-instance v0, Landroid/util/Pair;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {v0, v1, v14}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private x(Lcom/android/launcher3/aa;)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 880
    iget v1, p1, Lcom/android/launcher3/aa;->spanX:I

    if-ne v1, v0, :cond_0

    iget p1, p1, Lcom/android/launcher3/aa;->spanY:I

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method protected rD()V
    .locals 44

    move-object/from16 v1, p0

    .line 108
    iget-object v2, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v2}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 109
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    .line 110
    new-instance v10, Lcom/android/launcher3/util/t;

    invoke-direct {v10, v2}, Lcom/android/launcher3/util/t;-><init>(Landroid/content/Context;)V

    .line 111
    invoke-virtual {v10}, Lcom/android/launcher3/util/t;->isSafeMode()Z

    move-result v11

    .line 112
    invoke-static {}, Lcom/android/launcher3/bf;->mx()Z

    move-result v12

    .line 113
    new-instance v13, Lcom/android/launcher3/util/r;

    invoke-direct {v13}, Lcom/android/launcher3/util/r;-><init>()V

    .line 117
    :try_start_0
    invoke-static {v2}, Ldef/hg;->aH(Landroid/content/Context;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    goto :goto_0

    :catch_0
    const/4 v3, 0x1

    :goto_0
    if-nez v3, :cond_0

    .line 123
    sget-boolean v4, Lcom/android/launcher3/model/f;->aci:Z

    if-eqz v4, :cond_0

    .line 124
    invoke-static {v2}, Lcom/android/launcher3/model/f;->aC(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v3, 0x1

    :cond_0
    if-eqz v3, :cond_1

    const-string v3, "LoaderTask"

    const-string v4, "loadWorkspace: resetting launcher database"

    .line 130
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "create_empty_db"

    .line 131
    invoke-static {v9, v3}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    :cond_1
    const-string v3, "LoaderTask"

    const-string v4, "loadWorkspace: loading default favorites"

    .line 135
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "load_default_favorites"

    .line 136
    invoke-static {v9, v3}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    .line 139
    iget-object v8, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    monitor-enter v8

    .line 140
    :try_start_1
    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v3}, Lcom/android/launcher3/model/c;->clear()V

    .line 142
    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aeA:Lcom/android/launcher3/compat/m;

    .line 143
    invoke-virtual {v3}, Lcom/android/launcher3/compat/m;->oP()Ljava/util/HashMap;

    move-result-object v7

    .line 144
    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v3, v3, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v2}, Lcom/android/launcher3/LauncherModel;->Y(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 146
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 147
    new-instance v5, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;

    sget-object v4, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v3, v9

    move-object v14, v5

    move-object/from16 v5, v16

    move-object v15, v6

    move-object/from16 v6, v17

    move-object/from16 v20, v7

    move-object/from16 v7, v18

    move-object/from16 v16, v8

    move-object/from16 v8, v19

    :try_start_2
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    iget-object v4, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-direct {v14, v3, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;-><init>(Landroid/database/Cursor;Lcom/android/launcher3/ad;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    const-string v3, "appWidgetId"

    .line 153
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "appWidgetProvider"

    .line 155
    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "spanX"

    .line 157
    invoke-virtual {v14, v5}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v6, "spanY"

    .line 159
    invoke-virtual {v14, v6}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v7, "rank"

    .line 161
    invoke-virtual {v14, v7}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    const-string v8, "options"

    .line 163
    invoke-virtual {v14, v8}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    move-object/from16 v21, v9

    .line 166
    iget-object v9, v14, Lcom/android/launcher3/model/g;->adN:Landroid/util/LongSparseArray;

    move-object/from16 v22, v2

    .line 167
    new-instance v2, Landroid/util/LongSparseArray;

    invoke-direct {v2}, Landroid/util/LongSparseArray;-><init>()V

    move/from16 v23, v7

    .line 168
    new-instance v7, Landroid/util/LongSparseArray;

    invoke-direct {v7}, Landroid/util/LongSparseArray;-><init>()V

    move-object/from16 v24, v13

    .line 169
    iget-object v13, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v13}, Lcom/android/launcher3/compat/s;->getUserProfiles()Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    move/from16 v25, v12

    if-eqz v17, :cond_5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v12, v17

    check-cast v12, Landroid/os/UserHandle;

    move-object/from16 v26, v13

    .line 170
    iget-object v13, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xn:Lcom/android/launcher3/compat/s;

    move-object/from16 v27, v10

    move/from16 v28, v11

    invoke-virtual {v13, v12}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v10

    .line 171
    invoke-virtual {v9, v10, v11, v12}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 172
    iget-object v13, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v13, v12}, Lcom/android/launcher3/compat/s;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v13

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-virtual {v2, v10, v11, v13}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 174
    iget-object v13, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v13, v12}, Lcom/android/launcher3/compat/s;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result v13

    if-eqz v13, :cond_3

    move-object/from16 v29, v9

    .line 178
    iget-object v9, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aez:Lcom/android/launcher3/shortcuts/a;

    move/from16 v30, v13

    const/4 v13, 0x0

    .line 179
    invoke-virtual {v9, v13, v12}, Lcom/android/launcher3/shortcuts/a;->h(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v9

    .line 180
    iget-object v12, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aez:Lcom/android/launcher3/shortcuts/a;

    invoke-virtual {v12}, Lcom/android/launcher3/shortcuts/a;->sn()Z

    move-result v12

    if-eqz v12, :cond_2

    .line 181
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/launcher3/shortcuts/e;

    .line 182
    invoke-static {v12}, Lcom/android/launcher3/shortcuts/f;->a(Lcom/android/launcher3/shortcuts/e;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v13

    invoke-interface {v15, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_2
    const/16 v30, 0x0

    goto :goto_3

    :cond_3
    move-object/from16 v29, v9

    move/from16 v30, v13

    .line 192
    :cond_4
    :goto_3
    invoke-static/range {v30 .. v30}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v7, v10, v11, v9}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    move/from16 v12, v25

    move-object/from16 v13, v26

    move-object/from16 v10, v27

    move/from16 v11, v28

    move-object/from16 v9, v29

    goto :goto_1

    :cond_5
    move-object/from16 v27, v10

    move/from16 v28, v11

    .line 200
    new-instance v9, Lcom/android/launcher3/folder/c;

    iget-object v10, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    .line 201
    invoke-virtual {v10}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v10

    invoke-direct {v9, v10}, Lcom/android/launcher3/folder/c;-><init>(Lcom/android/launcher3/y;)V

    const/4 v12, 0x0

    .line 202
    :goto_4
    iget-boolean v10, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->mStopped:Z

    if-nez v10, :cond_3b

    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->moveToNext()Z

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v10, :cond_3b

    .line 204
    :try_start_4
    iget-object v10, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_22
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v10, :cond_6

    :try_start_5
    const-string v10, "User has been deleted"

    .line 206
    invoke-virtual {v14, v10}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v37, v2

    move/from16 v32, v3

    move/from16 v33, v4

    move/from16 v39, v5

    move/from16 v40, v6

    move-object v11, v7

    move/from16 v38, v8

    move-object v5, v15

    move-object/from16 v8, v20

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object v15, v9

    move/from16 v9, v23

    goto/16 :goto_2a

    :catch_1
    move-exception v0

    move-object/from16 v37, v2

    move/from16 v32, v3

    move/from16 v33, v4

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v41, v7

    move/from16 v38, v8

    move-object v5, v15

    move-object/from16 v8, v20

    move-object/from16 v6, v22

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object v2, v0

    move-object v15, v9

    move/from16 v9, v23

    goto/16 :goto_35

    .line 211
    :cond_6
    :try_start_6
    iget v10, v14, Lcom/android/launcher3/model/g;->ze:I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_22
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    sparse-switch v10, :sswitch_data_0

    move-object/from16 v37, v2

    move/from16 v32, v3

    move/from16 v33, v4

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v41, v7

    move/from16 v38, v8

    move-object/from16 v42, v12

    move-object v5, v15

    move-object/from16 v8, v20

    move-object/from16 v6, v22

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object v15, v9

    move/from16 v9, v23

    goto/16 :goto_32

    :sswitch_0
    :try_start_7
    const-string v10, "mimikkoUUID"

    .line 588
    invoke-virtual {v14, v10}, Lcom/android/launcher3/model/g;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 590
    invoke-virtual {v14, v10}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 591
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_7

    const-string v11, "Mimikko spec widget uuid can\'t be null"

    .line 592
    invoke-virtual {v14, v11}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    .line 598
    :cond_7
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->getInt(I)I

    .line 599
    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 601
    invoke-static {v11}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v11

    .line 602
    new-instance v13, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-object/from16 v31, v15

    :try_start_8
    iget v15, v14, Lcom/android/launcher3/model/g;->ze:I

    invoke-direct {v13, v11, v15}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;-><init>(Landroid/content/ComponentName;I)V

    .line 607
    invoke-virtual {v14, v5}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v11

    iput v11, v13, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->spanX:I

    .line 608
    invoke-virtual {v14, v6}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v11

    iput v11, v13, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->spanY:I

    .line 609
    iget-object v11, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    iput-object v11, v13, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->yl:Landroid/os/UserHandle;

    .line 610
    iput-object v10, v13, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->csx:Ljava/lang/String;

    .line 611
    iget-boolean v10, v13, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->csy:Z

    if-eqz v10, :cond_8

    .line 612
    iget-object v10, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v10}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v10

    iget v10, v10, Lcom/android/launcher3/y;->numColumns:I

    iput v10, v13, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->spanX:I

    .line 615
    :cond_8
    invoke-virtual {v14, v13}, Lcom/android/launcher3/model/g;->l(Lcom/android/launcher3/aa;)V

    .line 616
    iget-object v10, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v14, v13, v10}, Lcom/android/launcher3/model/g;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/model/c;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    move-object/from16 v37, v2

    move/from16 v32, v3

    move/from16 v33, v4

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v41, v7

    move/from16 v38, v8

    move-object v15, v9

    move-object/from16 v42, v12

    move-object/from16 v8, v20

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object/from16 v5, v31

    goto/16 :goto_32

    :sswitch_1
    move-object/from16 v31, v15

    goto :goto_8

    :sswitch_2
    move-object/from16 v31, v15

    :try_start_9
    const-string v10, "appWidgetProvider"

    .line 441
    invoke-virtual {v14, v10}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_b
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 444
    :try_start_a
    invoke-virtual {v14, v10}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_5

    :catch_2
    move-exception v0

    move-object v10, v0

    :try_start_b
    const-string v15, "LoaderTask"

    .line 446
    invoke-virtual {v10}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v15, v10}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string v10, ""

    .line 450
    :goto_5
    invoke-static {}, Ldef/ayx;->alY()Ldef/ayx;

    move-result-object v15

    invoke-virtual {v15, v10}, Ldef/ayx;->gA(Ljava/lang/String;)Z

    move-result v10
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    if-eqz v10, :cond_9

    :try_start_c
    const-string v10, "\u5254\u9664\u534e\u4e3a\u81ea\u5e26\u7684\u5c0f\u90e8\u4ef6 com.android.gallery3d \u548c com.android.mediacenter"

    .line 451
    invoke-virtual {v14, v10}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto :goto_8

    :catch_3
    move-exception v0

    move-object/from16 v37, v2

    move/from16 v32, v3

    move/from16 v33, v4

    :goto_6
    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v41, v7

    move/from16 v38, v8

    move-object v15, v9

    move-object/from16 v8, v20

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    :goto_7
    move-object/from16 v5, v31

    goto/16 :goto_34

    .line 461
    :cond_9
    :goto_8
    :try_start_d
    iget v10, v14, Lcom/android/launcher3/model/g;->ze:I

    const/4 v15, 0x5

    if-ne v10, v15, :cond_a

    const/4 v10, 0x1

    goto :goto_9

    :cond_a
    const/4 v10, 0x0

    .line 464
    :goto_9
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v15

    .line 465
    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 468
    invoke-static {v11}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v13
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_b
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    move/from16 v32, v3

    const/4 v3, 0x1

    .line 470
    :try_start_e
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v17

    xor-int/lit8 v17, v17, 0x1

    const/4 v3, 0x2

    .line 472
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v3
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_a
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    const/16 v18, 0x1

    xor-int/lit8 v3, v3, 0x1

    if-nez v12, :cond_b

    move/from16 v33, v4

    .line 476
    :try_start_f
    iget-object v4, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->zU:Lcom/android/launcher3/compat/b;

    invoke-virtual {v4}, Lcom/android/launcher3/compat/b;->oK()Ljava/util/HashMap;

    move-result-object v4
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    move-object v12, v4

    goto :goto_a

    :catch_4
    move-exception v0

    move-object/from16 v37, v2

    goto :goto_6

    :cond_b
    move/from16 v33, v4

    .line 478
    :goto_a
    :try_start_10
    new-instance v4, Lcom/android/launcher3/util/b;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_9
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    move-object/from16 v34, v7

    .line 480
    :try_start_11
    invoke-static {v11}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v7
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_8
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    move-object/from16 v35, v9

    :try_start_12
    iget-object v9, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-direct {v4, v7, v9}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 478
    invoke-virtual {v12, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/appwidget/AppWidgetProviderInfo;

    .line 483
    invoke-static {v4}, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->a(Landroid/appwidget/AppWidgetProviderInfo;)Z

    move-result v7
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_7
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    if-nez v28, :cond_c

    if-nez v10, :cond_c

    if-eqz v3, :cond_c

    if-nez v7, :cond_c

    .line 486
    :try_start_13
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Deleting widget that isn\'t installed anymore: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    move/from16 v36, v8

    move-object/from16 v8, v20

    goto/16 :goto_f

    :cond_c
    if-eqz v7, :cond_e

    .line 491
    new-instance v7, Lcom/android/launcher3/af;

    iget-object v9, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-direct {v7, v15, v9}, Lcom/android/launcher3/af;-><init>(ILandroid/content/ComponentName;)V

    .line 497
    iget v9, v14, Lcom/android/launcher3/model/g;->aef:I

    and-int/lit8 v9, v9, -0x9

    and-int/lit8 v9, v9, -0x3

    if-nez v3, :cond_d

    if-eqz v17, :cond_d

    or-int/lit8 v9, v9, 0x4

    .line 509
    :cond_d
    iput v9, v7, Lcom/android/launcher3/af;->Cn:I
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_5
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    move/from16 v36, v8

    move-object/from16 v8, v20

    goto/16 :goto_d

    :catch_5
    move-exception v0

    move-object/from16 v37, v2

    move/from16 v39, v5

    move/from16 v40, v6

    move/from16 v38, v8

    move-object/from16 v8, v20

    goto/16 :goto_30

    :cond_e
    :try_start_14
    const-string v3, "LoaderTask"

    .line 511
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Widget restore pending id="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_7
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    move/from16 v36, v8

    :try_start_15
    iget-wide v8, v14, Lcom/android/launcher3/model/g;->id:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " appWidgetId="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " status ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v14, Lcom/android/launcher3/model/g;->aef:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    new-instance v7, Lcom/android/launcher3/af;

    invoke-direct {v7, v15, v13}, Lcom/android/launcher3/af;-><init>(ILandroid/content/ComponentName;)V

    .line 516
    iget v3, v14, Lcom/android/launcher3/model/g;->aef:I

    iput v3, v7, Lcom/android/launcher3/af;->Cn:I

    .line 517
    invoke-virtual {v13}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_6
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    move-object/from16 v8, v20

    :try_start_16
    invoke-virtual {v8, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    const/16 v9, 0x8

    .line 519
    invoke-virtual {v14, v9}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v15

    if-eqz v15, :cond_f

    goto :goto_b

    :cond_f
    if-eqz v3, :cond_10

    .line 523
    iget v15, v7, Lcom/android/launcher3/af;->Cn:I

    or-int/2addr v9, v15

    iput v9, v7, Lcom/android/launcher3/af;->Cn:I

    goto :goto_b

    :cond_10
    if-nez v28, :cond_11

    .line 526
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unrestored widget removed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    goto :goto_e

    :cond_11
    :goto_b
    if-nez v3, :cond_12

    const/4 v3, 0x0

    goto :goto_c

    .line 531
    :cond_12
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_c
    iput v3, v7, Lcom/android/launcher3/af;->Co:I

    .line 535
    :goto_d
    invoke-static {}, Ldef/ayx;->alY()Ldef/ayx;

    move-result-object v3

    .line 536
    invoke-virtual {v13}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    .line 535
    invoke-virtual {v3, v9}, Ldef/ayx;->gA(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 537
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Deleting widget that created in last version "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    :cond_13
    const/16 v3, 0x20

    .line 542
    invoke-virtual {v7, v3}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 544
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rp()Landroid/content/Intent;

    move-result-object v3

    iput-object v3, v7, Lcom/android/launcher3/af;->Cp:Landroid/content/Intent;

    .line 547
    :cond_14
    invoke-virtual {v14, v7}, Lcom/android/launcher3/model/g;->l(Lcom/android/launcher3/aa;)V

    .line 548
    invoke-virtual {v14, v5}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v3

    iput v3, v7, Lcom/android/launcher3/af;->spanX:I

    .line 549
    invoke-virtual {v14, v6}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v3

    iput v3, v7, Lcom/android/launcher3/af;->spanY:I

    .line 550
    iget-object v3, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    iput-object v3, v7, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    .line 552
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rv()Z

    move-result v3

    if-nez v3, :cond_15

    const-string v3, "Widget found where container != CONTAINER_DESKTOP nor CONTAINER_HOTSEAT - ignoring!"

    .line 553
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    :goto_e
    move-object/from16 v20, v8

    move-object/from16 v15, v31

    move/from16 v3, v32

    move/from16 v4, v33

    move-object/from16 v7, v34

    move-object/from16 v9, v35

    move/from16 v8, v36

    goto/16 :goto_4

    :cond_15
    if-nez v10, :cond_17

    .line 559
    iget-object v3, v7, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    .line 560
    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v3

    .line 561
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    iget v4, v7, Lcom/android/launcher3/af;->Cn:I

    iget v9, v14, Lcom/android/launcher3/model/g;->aef:I

    if-eq v4, v9, :cond_17

    .line 563
    :cond_16
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rr()Lcom/android/launcher3/util/d;

    move-result-object v4

    const-string v9, "appWidgetProvider"

    .line 564
    invoke-virtual {v4, v9, v3}, Lcom/android/launcher3/util/d;->y(Ljava/lang/String;Ljava/lang/String;)Lcom/android/launcher3/util/d;

    move-result-object v3

    const-string v4, "restored"

    iget v9, v7, Lcom/android/launcher3/af;->Cn:I

    .line 567
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 566
    invoke-virtual {v3, v4, v9}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object v3

    .line 568
    invoke-virtual {v3}, Lcom/android/launcher3/util/d;->commit()I

    .line 572
    :cond_17
    iget v3, v7, Lcom/android/launcher3/af;->Cn:I

    if-eqz v3, :cond_18

    .line 574
    iget-object v3, v7, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 575
    new-instance v4, Lcom/android/launcher3/model/l;

    invoke-direct {v4, v3}, Lcom/android/launcher3/model/l;-><init>(Ljava/lang/String;)V

    iput-object v4, v7, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    .line 576
    iget-object v3, v7, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    iget-object v4, v7, Lcom/android/launcher3/af;->yl:Landroid/os/UserHandle;

    iput-object v4, v3, Lcom/android/launcher3/model/l;->yl:Landroid/os/UserHandle;

    .line 577
    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->pk:Lcom/android/launcher3/t;

    iget-object v4, v7, Lcom/android/launcher3/af;->Cq:Lcom/android/launcher3/model/l;

    const/4 v9, 0x0

    invoke-virtual {v3, v4, v9}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/model/l;Z)V

    .line 581
    :cond_18
    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v14, v7, v3}, Lcom/android/launcher3/model/g;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/model/c;)V

    :goto_f
    move-object/from16 v37, v2

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object/from16 v5, v31

    move-object/from16 v41, v34

    move-object/from16 v15, v35

    move/from16 v38, v36

    goto/16 :goto_33

    :catch_6
    move-exception v0

    goto :goto_10

    :catch_7
    move-exception v0

    move/from16 v36, v8

    :goto_10
    move-object/from16 v8, v20

    goto/16 :goto_13

    :catch_8
    move-exception v0

    move/from16 v36, v8

    move-object/from16 v8, v20

    move-object/from16 v37, v2

    move/from16 v39, v5

    move/from16 v40, v6

    move-object v15, v9

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object/from16 v5, v31

    move-object/from16 v41, v34

    goto/16 :goto_14

    :catch_9
    move-exception v0

    goto :goto_12

    :catch_a
    move-exception v0

    goto :goto_11

    :catch_b
    move-exception v0

    move/from16 v32, v3

    :goto_11
    move/from16 v33, v4

    :goto_12
    move/from16 v36, v8

    move-object/from16 v8, v20

    move-object/from16 v37, v2

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v41, v7

    move-object v15, v9

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object/from16 v5, v31

    goto/16 :goto_14

    :sswitch_3
    move/from16 v32, v3

    move/from16 v33, v4

    move-object/from16 v34, v7

    move/from16 v36, v8

    move-object/from16 v35, v9

    move-object/from16 v31, v15

    move-object/from16 v8, v20

    .line 424
    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-wide v9, v14, Lcom/android/launcher3/model/g;->id:J

    invoke-virtual {v3, v9, v10}, Lcom/android/launcher3/model/c;->z(J)Lcom/android/launcher3/q;

    move-result-object v3

    .line 425
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->l(Lcom/android/launcher3/aa;)V

    .line 428
    iget v4, v14, Lcom/android/launcher3/model/g;->adV:I

    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    const/4 v4, 0x1

    .line 429
    iput v4, v3, Lcom/android/launcher3/q;->spanX:I

    .line 430
    iput v4, v3, Lcom/android/launcher3/q;->spanY:I
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_c
    .catchall {:try_start_16 .. :try_end_16} :catchall_0

    move/from16 v4, v36

    .line 431
    :try_start_17
    invoke-virtual {v14, v4}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v7

    iput v7, v3, Lcom/android/launcher3/q;->wV:I

    .line 434
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rt()V

    .line 436
    iget-object v7, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v14, v3, v7}, Lcom/android/launcher3/model/g;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/model/c;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_d
    .catchall {:try_start_17 .. :try_end_17} :catchall_0

    move-object/from16 v37, v2

    move/from16 v38, v4

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v42, v12

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object/from16 v5, v31

    move-object/from16 v41, v34

    move-object/from16 v15, v35

    goto/16 :goto_32

    :catch_c
    move-exception v0

    :goto_13
    move-object/from16 v37, v2

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object/from16 v5, v31

    move-object/from16 v41, v34

    move-object/from16 v15, v35

    :goto_14
    move/from16 v38, v36

    goto/16 :goto_34

    :sswitch_4
    move/from16 v32, v3

    move/from16 v33, v4

    move-object/from16 v34, v7

    move v4, v8

    move-object/from16 v35, v9

    move-object/from16 v31, v15

    move-object/from16 v8, v20

    .line 215
    :try_start_18
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rp()Landroid/content/Intent;

    move-result-object v3
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_21
    .catchall {:try_start_18 .. :try_end_18} :catchall_0

    if-nez v3, :cond_19

    :try_start_19
    const-string v3, "Invalid or null intent"

    .line 217
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_d
    .catchall {:try_start_19 .. :try_end_19} :catchall_0

    :goto_15
    move-object/from16 v37, v2

    move/from16 v38, v4

    move/from16 v39, v5

    move/from16 v40, v6

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    :goto_16
    move-object/from16 v5, v31

    move-object/from16 v11, v34

    move-object/from16 v15, v35

    goto/16 :goto_2a

    :catch_d
    move-exception v0

    move-object/from16 v37, v2

    move/from16 v38, v4

    move/from16 v39, v5

    move/from16 v40, v6

    goto/16 :goto_30

    .line 221
    :cond_19
    :try_start_1a
    iget-wide v9, v14, Lcom/android/launcher3/model/g;->aee:J

    invoke-virtual {v2, v9, v10}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_1a

    const/16 v7, 0x8

    goto :goto_17

    :cond_1a
    const/4 v7, 0x0

    .line 223
    :goto_17
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v9
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_21
    .catchall {:try_start_1a .. :try_end_1a} :catchall_0

    if-nez v9, :cond_1b

    .line 224
    :try_start_1b
    invoke-virtual {v3}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v10
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_d
    .catchall {:try_start_1b .. :try_end_1b} :catchall_0

    goto :goto_18

    :cond_1b
    :try_start_1c
    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    .line 226
    :goto_18
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v11

    iget-object v13, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-virtual {v11, v13}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_21
    .catchall {:try_start_1c .. :try_end_1c} :catchall_0

    if-nez v11, :cond_1d

    .line 227
    :try_start_1d
    iget v11, v14, Lcom/android/launcher3/model/g;->ze:I

    const/4 v13, 0x1

    if-ne v11, v13, :cond_1c

    const-string v3, "Legacy shortcuts are only allowed for default user"

    .line 228
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    goto :goto_15

    .line 230
    :cond_1c
    iget v11, v14, Lcom/android/launcher3/model/g;->aef:I

    if-eqz v11, :cond_1d

    const-string v3, "Restore from managed profile not supported"

    .line 232
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_0

    goto :goto_15

    .line 236
    :cond_1d
    :try_start_1e
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_21
    .catchall {:try_start_1e .. :try_end_1e} :catchall_0

    if-eqz v11, :cond_1e

    :try_start_1f
    iget v11, v14, Lcom/android/launcher3/model/g;->ze:I

    const/4 v13, 0x1

    if-eq v11, v13, :cond_1e

    const-string v3, "Only legacy shortcuts can have null package"

    .line 238
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_d
    .catchall {:try_start_1f .. :try_end_1f} :catchall_0

    goto :goto_15

    .line 244
    :cond_1e
    :try_start_20
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_21
    .catchall {:try_start_20 .. :try_end_20} :catchall_0

    if-nez v11, :cond_20

    :try_start_21
    iget-object v11, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xo:Lcom/android/launcher3/compat/i;

    iget-object v13, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    .line 245
    invoke-virtual {v11, v10, v13}, Lcom/android/launcher3/compat/i;->g(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v11
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_d
    .catchall {:try_start_21 .. :try_end_21} :catchall_0

    if-eqz v11, :cond_1f

    goto :goto_19

    :cond_1f
    const/4 v11, 0x0

    goto :goto_1a

    :cond_20
    :goto_19
    const/4 v11, 0x1

    :goto_1a
    if-eqz v9, :cond_24

    if-eqz v11, :cond_24

    .line 252
    :try_start_22
    iget-object v13, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xo:Lcom/android/launcher3/compat/i;

    iget-object v15, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-virtual {v13, v9, v15}, Lcom/android/launcher3/compat/i;->d(Landroid/content/ComponentName;Landroid/os/UserHandle;)Z

    move-result v13
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_10
    .catchall {:try_start_22 .. :try_end_22} :catchall_0

    if-eqz v13, :cond_21

    .line 254
    :try_start_23
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rt()V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_d
    .catchall {:try_start_23 .. :try_end_23} :catchall_0

    goto/16 :goto_1f

    :cond_21
    const/4 v3, 0x2

    .line 256
    :try_start_24
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 259
    iget-object v3, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_10
    .catchall {:try_start_24 .. :try_end_24} :catchall_0

    move-object/from16 v13, v27

    :try_start_25
    invoke-virtual {v13, v10, v3}, Lcom/android/launcher3/util/t;->l(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_22

    const/4 v9, 0x0

    .line 261
    iput v9, v14, Lcom/android/launcher3/model/g;->aef:I

    .line 262
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rr()Lcom/android/launcher3/util/d;

    move-result-object v15
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_f
    .catchall {:try_start_25 .. :try_end_25} :catchall_0

    move-object/from16 v37, v2

    :try_start_26
    const-string v2, "intent"
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_e
    .catchall {:try_start_26 .. :try_end_26} :catchall_0

    move/from16 v38, v4

    .line 264
    :try_start_27
    invoke-virtual {v3, v9}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v4

    .line 262
    invoke-virtual {v15, v2, v4}, Lcom/android/launcher3/util/d;->y(Ljava/lang/String;Ljava/lang/String;)Lcom/android/launcher3/util/d;

    move-result-object v2

    .line 264
    invoke-virtual {v2}, Lcom/android/launcher3/util/d;->commit()I

    .line 265
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    goto :goto_20

    :catch_e
    move-exception v0

    goto :goto_1c

    :cond_22
    move-object/from16 v37, v2

    move/from16 v38, v4

    const-string v2, "Unable to find a launch target"

    .line 267
    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    :goto_1b
    move/from16 v39, v5

    move/from16 v40, v6

    move/from16 v9, v23

    move-object/from16 v4, v24

    goto/16 :goto_16

    :catch_f
    move-exception v0

    move-object/from16 v37, v2

    :goto_1c
    move/from16 v38, v4

    goto :goto_1d

    :cond_23
    move-object/from16 v37, v2

    move/from16 v38, v4

    move-object/from16 v13, v27

    .line 273
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid component removed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_11
    .catchall {:try_start_27 .. :try_end_27} :catchall_0

    goto :goto_1b

    :catch_10
    move-exception v0

    move-object/from16 v37, v2

    move/from16 v38, v4

    move-object/from16 v13, v27

    :goto_1d
    move-object v2, v0

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    :goto_1e
    move-object/from16 v5, v31

    move-object/from16 v41, v34

    move-object/from16 v15, v35

    goto/16 :goto_35

    :cond_24
    :goto_1f
    move-object/from16 v37, v2

    move/from16 v38, v4

    move-object/from16 v13, v27

    .line 281
    :goto_20
    :try_start_28
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_20
    .catchall {:try_start_28 .. :try_end_28} :catchall_0

    if-nez v2, :cond_2a

    if-nez v11, :cond_2a

    .line 285
    :try_start_29
    iget v2, v14, Lcom/android/launcher3/model/g;->aef:I
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_12
    .catchall {:try_start_29 .. :try_end_29} :catchall_0

    if-eqz v2, :cond_27

    :try_start_2a
    const-string v2, "LoaderTask"

    .line 288
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "package not yet restored: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ldef/hc;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    .line 290
    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result v4

    if-eqz v4, :cond_25

    goto/16 :goto_23

    .line 292
    :cond_25
    invoke-virtual {v8, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26

    .line 294
    iget v4, v14, Lcom/android/launcher3/model/g;->aef:I

    or-int/2addr v2, v4

    iput v2, v14, Lcom/android/launcher3/model/g;->aef:I

    .line 295
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rr()Lcom/android/launcher3/util/d;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/launcher3/util/d;->commit()I

    goto/16 :goto_23

    .line 297
    :cond_26
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unrestored app removed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_11
    .catchall {:try_start_2a .. :try_end_2a} :catchall_0

    goto/16 :goto_1b

    :catch_11
    move-exception v0

    goto :goto_1d

    .line 300
    :cond_27
    :try_start_2b
    iget-object v2, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-virtual {v13, v10, v2}, Lcom/android/launcher3/util/t;->j(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_28

    or-int/lit8 v7, v7, 0x2

    move-object/from16 v4, v24

    :goto_21
    const/4 v2, 0x1

    goto :goto_24

    :cond_28
    if-nez v25, :cond_29

    const-string v2, "LoaderTask"

    .line 308
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Missing pkg, will check later: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    iget-object v2, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_12
    .catchall {:try_start_2b .. :try_end_2b} :catchall_0

    move-object/from16 v4, v24

    :try_start_2c
    invoke-virtual {v4, v2, v10}, Lcom/android/launcher3/util/r;->addToList(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_21

    :cond_29
    move-object/from16 v4, v24

    .line 314
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid package removed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_13
    .catchall {:try_start_2c .. :try_end_2c} :catchall_0

    move/from16 v39, v5

    move/from16 v40, v6

    move/from16 v9, v23

    goto/16 :goto_16

    :catch_12
    move-exception v0

    move-object/from16 v4, v24

    :goto_22
    move-object v2, v0

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v6, v22

    move/from16 v9, v23

    goto/16 :goto_1e

    :cond_2a
    :goto_23
    move-object/from16 v4, v24

    const/4 v2, 0x0

    .line 319
    :goto_24
    :try_start_2d
    iget v9, v14, Lcom/android/launcher3/model/g;->aef:I
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_1f
    .catchall {:try_start_2d .. :try_end_2d} :catchall_0

    and-int/lit8 v9, v9, 0x10

    if-eqz v9, :cond_2b

    const/4 v11, 0x0

    :cond_2b
    if-eqz v11, :cond_2c

    .line 326
    :try_start_2e
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rt()V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_13
    .catchall {:try_start_2e .. :try_end_2e} :catchall_0

    goto :goto_25

    :catch_13
    move-exception v0

    goto :goto_22

    .line 329
    :cond_2c
    :goto_25
    :try_start_2f
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rv()Z

    move-result v9
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_1f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_0

    if-nez v9, :cond_2d

    move/from16 v9, v23

    .line 330
    :try_start_30
    invoke-virtual {v14, v9}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v11
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_15
    .catchall {:try_start_30 .. :try_end_30} :catchall_0

    move-object/from16 v15, v35

    :try_start_31
    invoke-virtual {v15, v11}, Lcom/android/launcher3/folder/c;->bi(I)Z

    move-result v11
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_14
    .catchall {:try_start_31 .. :try_end_31} :catchall_0

    if-nez v11, :cond_2e

    move/from16 v39, v5

    const/4 v11, 0x1

    goto :goto_28

    :catch_14
    move-exception v0

    goto :goto_26

    :catch_15
    move-exception v0

    move-object/from16 v15, v35

    :goto_26
    move-object v2, v0

    move/from16 v39, v5

    :goto_27
    move/from16 v40, v6

    move-object/from16 v6, v22

    move-object/from16 v5, v31

    move-object/from16 v41, v34

    goto/16 :goto_35

    :cond_2d
    move/from16 v9, v23

    move-object/from16 v15, v35

    :cond_2e
    move/from16 v39, v5

    const/4 v11, 0x0

    .line 332
    :goto_28
    :try_start_32
    iget v5, v14, Lcom/android/launcher3/model/g;->aef:I
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_1e
    .catchall {:try_start_32 .. :try_end_32} :catchall_0

    if-eqz v5, :cond_2f

    .line 334
    :try_start_33
    invoke-virtual {v14, v3}, Lcom/android/launcher3/model/g;->f(Landroid/content/Intent;)Lcom/android/launcher3/bb;

    move-result-object v2
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_33} :catch_16
    .catchall {:try_start_33 .. :try_end_33} :catchall_0

    :goto_29
    move/from16 v40, v6

    move-object/from16 v42, v12

    move-object/from16 v6, v22

    move-object/from16 v5, v31

    move-object/from16 v41, v34

    goto/16 :goto_2d

    :catch_16
    move-exception v0

    move-object v2, v0

    goto :goto_27

    .line 335
    :cond_2f
    :try_start_34
    iget v5, v14, Lcom/android/launcher3/model/g;->ze:I
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_34} :catch_1e
    .catchall {:try_start_34 .. :try_end_34} :catchall_0

    if-nez v5, :cond_30

    .line 337
    :try_start_35
    invoke-virtual {v14, v3, v2, v11}, Lcom/android/launcher3/model/g;->a(Landroid/content/Intent;ZZ)Lcom/android/launcher3/bb;

    move-result-object v2
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_35} :catch_16
    .catchall {:try_start_35 .. :try_end_35} :catchall_0

    goto :goto_29

    .line 339
    :cond_30
    :try_start_36
    iget v2, v14, Lcom/android/launcher3/model/g;->ze:I

    const/4 v5, 0x6

    if-ne v2, v5, :cond_34

    .line 342
    iget-object v2, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-static {v3, v2}, Lcom/android/launcher3/shortcuts/f;->c(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v2
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_36} :catch_1e
    .catchall {:try_start_36 .. :try_end_36} :catchall_0

    move/from16 v40, v6

    .line 343
    :try_start_37
    iget-wide v5, v14, Lcom/android/launcher3/model/g;->aee:J
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_37} :catch_1c
    .catchall {:try_start_37 .. :try_end_37} :catchall_0

    move-object/from16 v11, v34

    :try_start_38
    invoke-virtual {v11, v5, v6}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_38} :catch_1b
    .catchall {:try_start_38 .. :try_end_38} :catchall_0

    if-eqz v5, :cond_33

    move-object/from16 v5, v31

    .line 345
    :try_start_39
    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/shortcuts/e;
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_39} :catch_1a
    .catchall {:try_start_39 .. :try_end_39} :catchall_0

    if-nez v2, :cond_31

    :try_start_3a
    const-string v2, "Pinned shortcut not found"

    .line 348
    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3a} :catch_17
    .catchall {:try_start_3a .. :try_end_3a} :catchall_0

    :goto_2a
    move-object/from16 v24, v4

    move-object/from16 v20, v8

    move/from16 v23, v9

    move-object v7, v11

    move-object/from16 v27, v13

    move-object v9, v15

    move/from16 v3, v32

    move/from16 v4, v33

    move-object/from16 v2, v37

    move/from16 v8, v38

    move/from16 v6, v40

    :goto_2b
    move-object v15, v5

    move/from16 v5, v39

    goto/16 :goto_4

    :catch_17
    move-exception v0

    move-object v2, v0

    move-object/from16 v41, v11

    move-object/from16 v6, v22

    goto/16 :goto_35

    .line 351
    :cond_31
    :try_start_3b
    new-instance v3, Lcom/android/launcher3/bb;
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3b} :catch_1a
    .catchall {:try_start_3b .. :try_end_3b} :catchall_0

    move-object/from16 v6, v22

    :try_start_3c
    invoke-direct {v3, v2, v6}, Lcom/android/launcher3/bb;-><init>(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_3c} :catch_19
    .catchall {:try_start_3c .. :try_end_3c} :catchall_0

    move-object/from16 v41, v11

    .line 353
    :try_start_3d
    new-instance v11, Lcom/mimikko/mimikkoui/launcher3/customization/model/f$1;

    invoke-direct {v11, v1, v14, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/model/f$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/model/f;Lcom/android/launcher3/model/g;Lcom/android/launcher3/bb;)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_3d} :catch_18
    .catchall {:try_start_3d .. :try_end_3d} :catchall_0

    move-object/from16 v42, v12

    const/4 v12, 0x1

    .line 362
    :try_start_3e
    invoke-static {v2, v6, v12, v11}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;ZLcom/android/launcher3/util/w;)Landroid/graphics/Bitmap;

    move-result-object v11

    iput-object v11, v3, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 365
    invoke-virtual {v2}, Lcom/android/launcher3/shortcuts/e;->getPackage()Ljava/lang/String;

    move-result-object v2

    iget-object v11, v3, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    .line 364
    invoke-virtual {v13, v2, v11}, Lcom/android/launcher3/util/t;->k(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 366
    iget v2, v3, Lcom/android/launcher3/bb;->pt:I

    or-int/lit8 v2, v2, 0x4

    iput v2, v3, Lcom/android/launcher3/bb;->pt:I

    .line 368
    :cond_32
    iget-object v2, v3, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    move-object/from16 v43, v3

    move-object v3, v2

    move-object/from16 v2, v43

    goto/16 :goto_2d

    :catch_18
    move-exception v0

    goto :goto_2c

    :catch_19
    move-exception v0

    move-object/from16 v41, v11

    :goto_2c
    move-object/from16 v42, v12

    goto/16 :goto_34

    :catch_1a
    move-exception v0

    move-object/from16 v41, v11

    move-object/from16 v42, v12

    move-object/from16 v6, v22

    goto/16 :goto_34

    :cond_33
    move-object/from16 v41, v11

    move-object/from16 v42, v12

    move-object/from16 v6, v22

    move-object/from16 v5, v31

    .line 371
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rq()Lcom/android/launcher3/bb;

    move-result-object v2

    .line 372
    iget v11, v2, Lcom/android/launcher3/bb;->pt:I

    const/16 v12, 0x20

    or-int/2addr v11, v12

    iput v11, v2, Lcom/android/launcher3/bb;->pt:I

    goto :goto_2d

    :catch_1b
    move-exception v0

    move-object/from16 v41, v11

    move-object/from16 v42, v12

    move-object/from16 v6, v22

    goto/16 :goto_7

    :catch_1c
    move-exception v0

    goto/16 :goto_2f

    :cond_34
    move/from16 v40, v6

    move-object/from16 v42, v12

    move-object/from16 v6, v22

    move-object/from16 v5, v31

    move-object/from16 v41, v34

    .line 375
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rq()Lcom/android/launcher3/bb;

    move-result-object v2

    .line 378
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_35

    iget-object v11, v14, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    .line 379
    invoke-virtual {v13, v10, v11}, Lcom/android/launcher3/util/t;->k(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v11

    if-eqz v11, :cond_35

    or-int/lit8 v7, v7, 0x4

    .line 386
    :cond_35
    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_36

    .line 387
    invoke-virtual {v3}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v11

    if-eqz v11, :cond_36

    .line 388
    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v11

    const-string v12, "android.intent.action.MAIN"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_36

    .line 389
    invoke-virtual {v3}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v11

    const-string v12, "android.intent.category.LAUNCHER"

    invoke-interface {v11, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_36

    const/high16 v11, 0x10200000

    .line 390
    invoke-virtual {v3, v11}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_36
    :goto_2d
    if-eqz v2, :cond_3a

    .line 397
    invoke-virtual {v14, v2}, Lcom/android/launcher3/model/g;->l(Lcom/android/launcher3/aa;)V

    .line 399
    iput-object v3, v2, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 400
    invoke-virtual {v14, v9}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v11

    iput v11, v2, Lcom/android/launcher3/bb;->zh:I

    const/4 v11, 0x1

    .line 401
    iput v11, v2, Lcom/android/launcher3/bb;->spanX:I

    .line 402
    iput v11, v2, Lcom/android/launcher3/bb;->spanY:I

    .line 403
    iget v11, v2, Lcom/android/launcher3/bb;->pt:I

    or-int/2addr v7, v11

    iput v7, v2, Lcom/android/launcher3/bb;->pt:I

    if-eqz v28, :cond_37

    .line 404
    invoke-static {v6, v3}, Lcom/android/launcher3/bf;->f(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v3

    if-nez v3, :cond_37

    .line 405
    iget v3, v2, Lcom/android/launcher3/bb;->pt:I

    const/4 v7, 0x1

    or-int/2addr v3, v7

    iput v3, v2, Lcom/android/launcher3/bb;->pt:I

    .line 408
    :cond_37
    iget v3, v14, Lcom/android/launcher3/model/g;->aef:I

    if-eqz v3, :cond_39

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_39

    .line 409
    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_38

    .line 411
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/launcher3/bb;->aw(I)V

    goto :goto_2e

    .line 413
    :cond_38
    iget v3, v2, Lcom/android/launcher3/bb;->status:I

    and-int/lit8 v3, v3, -0x5

    iput v3, v2, Lcom/android/launcher3/bb;->status:I

    .line 417
    :cond_39
    :goto_2e
    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v14, v2, v3}, Lcom/android/launcher3/model/g;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/model/c;)V

    goto :goto_32

    :catch_1d
    move-exception v0

    move-object v2, v0

    move-object/from16 v12, v42

    goto/16 :goto_35

    .line 419
    :cond_3a
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Unexpected null ShortcutInfo"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_3e} :catch_1d
    .catchall {:try_start_3e .. :try_end_3e} :catchall_0

    :catch_1e
    move-exception v0

    move/from16 v40, v6

    :goto_2f
    move-object/from16 v42, v12

    move-object/from16 v6, v22

    move-object/from16 v5, v31

    move-object/from16 v41, v34

    goto/16 :goto_34

    :catch_1f
    move-exception v0

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v42, v12

    move-object/from16 v6, v22

    move/from16 v9, v23

    goto :goto_31

    :catch_20
    move-exception v0

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v42, v12

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    goto :goto_31

    :catch_21
    move-exception v0

    move-object/from16 v37, v2

    move/from16 v38, v4

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v42, v12

    :goto_30
    move-object/from16 v6, v22

    move/from16 v9, v23

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    :goto_31
    move-object/from16 v5, v31

    move-object/from16 v41, v34

    move-object/from16 v15, v35

    goto :goto_34

    :goto_32
    move-object/from16 v12, v42

    :goto_33
    move-object/from16 v24, v4

    move-object/from16 v22, v6

    move-object/from16 v20, v8

    move/from16 v23, v9

    move-object/from16 v27, v13

    move-object v9, v15

    move/from16 v3, v32

    move/from16 v4, v33

    move-object/from16 v2, v37

    move/from16 v8, v38

    move/from16 v6, v40

    move-object/from16 v7, v41

    goto/16 :goto_2b

    :catch_22
    move-exception v0

    move-object/from16 v37, v2

    move/from16 v32, v3

    move/from16 v33, v4

    move/from16 v39, v5

    move/from16 v40, v6

    move-object/from16 v41, v7

    move/from16 v38, v8

    move-object/from16 v42, v12

    move-object v5, v15

    move-object/from16 v8, v20

    move-object/from16 v6, v22

    move-object/from16 v4, v24

    move-object/from16 v13, v27

    move-object v15, v9

    move/from16 v9, v23

    :goto_34
    move-object v2, v0

    :goto_35
    :try_start_3f
    const-string v3, "LoaderTask"

    const-string v7, "Desktop items loading interrupted"

    .line 624
    invoke-static {v3, v7, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3f
    .catchall {:try_start_3f .. :try_end_3f} :catchall_0

    goto :goto_33

    :cond_3b
    move-object v5, v15

    move-object/from16 v6, v22

    move-object/from16 v4, v24

    .line 628
    :try_start_40
    invoke-static {v14}, Lcom/android/launcher3/bf;->b(Ljava/io/Closeable;)V

    .line 632
    iget-boolean v2, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->mStopped:Z

    if-eqz v2, :cond_3c

    .line 633
    iget-object v2, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    invoke-virtual {v2}, Lcom/android/launcher3/model/c;->clear()V

    .line 634
    monitor-exit v16

    return-void

    .line 638
    :cond_3c
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->rs()Z

    move-result v2

    if-eqz v2, :cond_3e

    const-string v2, "delete_empty_folders"

    move-object/from16 v3, v21

    .line 641
    invoke-static {v3, v2}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    const-string v7, "value"

    .line 643
    invoke-virtual {v2, v7}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 644
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_36
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 645
    iget-object v9, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v9, v9, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    iget-object v10, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v10, v10, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v10, v7, v8}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 646
    iget-object v9, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v9, v9, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v9, v7, v8}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 647
    iget-object v9, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v9, v9, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v9, v7, v8}, Lcom/android/launcher3/util/n;->remove(J)V

    goto :goto_36

    :cond_3d
    const-string v2, "remove_ghost_widgets"

    .line 651
    invoke-static {v3, v2}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    .line 657
    :cond_3e
    invoke-static {v6}, Lcom/android/launcher3/InstallShortcutReceiver;->N(Landroid/content/Context;)Ljava/util/HashSet;

    move-result-object v2

    .line 658
    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3f
    :goto_37
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_41

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/shortcuts/f;

    .line 659
    iget-object v7, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v7, v7, Lcom/android/launcher3/model/c;->acY:Ljava/util/Map;

    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/MutableInt;

    if-eqz v7, :cond_40

    .line 660
    iget v7, v7, Landroid/util/MutableInt;->value:I

    if-nez v7, :cond_3f

    .line 661
    :cond_40
    invoke-virtual {v2, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3f

    .line 663
    iget-object v7, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aez:Lcom/android/launcher3/shortcuts/a;

    invoke-virtual {v7, v5}, Lcom/android/launcher3/shortcuts/a;->a(Lcom/android/launcher3/shortcuts/f;)V

    goto :goto_37

    .line 667
    :cond_41
    new-instance v2, Lcom/android/launcher3/folder/c;

    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    .line 668
    invoke-virtual {v3}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/launcher3/folder/c;-><init>(Lcom/android/launcher3/y;)V

    .line 670
    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v3, v3, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v3}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_42
    :goto_38
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_45

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/q;

    .line 671
    iget-object v7, v5, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    sget-object v8, Lcom/android/launcher3/folder/Folder;->YZ:Ljava/util/Comparator;

    invoke-static {v7, v8}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 672
    invoke-virtual {v2, v5}, Lcom/android/launcher3/folder/c;->b(Lcom/android/launcher3/q;)V

    .line 675
    iget-object v5, v5, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v7, 0x0

    :cond_43
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_42

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/launcher3/bb;

    .line 676
    iget-boolean v9, v8, Lcom/android/launcher3/bb;->zj:Z

    if-eqz v9, :cond_44

    iget v9, v8, Lcom/android/launcher3/bb;->ze:I

    if-nez v9, :cond_44

    iget v9, v8, Lcom/android/launcher3/bb;->zh:I

    .line 678
    invoke-virtual {v2, v9}, Lcom/android/launcher3/folder/c;->bi(I)Z

    move-result v9

    if-eqz v9, :cond_44

    .line 679
    iget-object v9, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->pk:Lcom/android/launcher3/t;

    const/4 v10, 0x0

    invoke-virtual {v9, v8, v10}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    add-int/lit8 v7, v7, 0x1

    :cond_44
    const/16 v8, 0x9

    if-lt v7, v8, :cond_43

    goto :goto_38

    .line 689
    :cond_45
    invoke-virtual {v14}, Lcom/android/launcher3/model/g;->ru()V

    if-nez v25, :cond_46

    .line 690
    invoke-virtual {v4}, Lcom/android/launcher3/util/r;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_46

    .line 691
    new-instance v2, Lcom/android/launcher3/model/SdCardAvailableReceiver;

    iget-object v3, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-direct {v2, v3, v4}, Lcom/android/launcher3/model/SdCardAvailableReceiver;-><init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/util/r;)V

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.BOOT_COMPLETED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v4, Landroid/os/Handler;

    .line 695
    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v5, 0x0

    .line 691
    invoke-virtual {v6, v2, v3, v5, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    :cond_46
    const-wide/16 v2, 0x3e8

    .line 700
    invoke-static {v6}, Ldef/bjo;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "key_servant_page_has_created"

    const/4 v7, 0x0

    .line 701
    invoke-interface {v4, v5, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_48

    const-string v4, "LoaderTask"

    const-string v5, "bindScreens add servant screenId"

    .line 702
    invoke-static {v4, v5}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 704
    iget-object v4, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v4, v4, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_47

    .line 705
    iget-object v4, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v4, v4, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 707
    :cond_47
    iget-object v4, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v4, v4, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v4, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 708
    invoke-static {v6}, Ldef/bjo;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "key_servant_page_has_created"

    const/4 v4, 0x1

    .line 709
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 710
    iget-object v2, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v6, v2}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    goto :goto_39

    :cond_48
    const/4 v4, 0x1

    :goto_39
    const-wide/16 v2, 0x3e9

    .line 736
    iget-object v5, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v5, v5, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4b

    .line 738
    iget-object v5, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v5, v5, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v5}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_49
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/aa;

    .line 739
    iget-wide v8, v7, Lcom/android/launcher3/aa;->tG:J

    .line 740
    iget-wide v10, v7, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v12, -0x64

    cmp-long v7, v10, v12

    if-nez v7, :cond_49

    cmp-long v7, v8, v2

    if-nez v7, :cond_49

    const/4 v4, 0x0

    :cond_4a
    if-eqz v4, :cond_4b

    .line 747
    iget-object v4, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v4, v4, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 748
    iget-object v2, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-static {v6, v2}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 753
    :cond_4b
    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "get_empty_db_flag"

    invoke-static {v2, v3}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "value"

    const/4 v4, 0x0

    .line 754
    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 755
    invoke-direct/range {p0 .. p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->alB()Landroid/util/Pair;

    move-result-object v2

    .line 756
    invoke-direct {v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->a(Landroid/util/Pair;)V

    .line 758
    iget-object v2, v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v2}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "clear_empty_db_flag"

    invoke-static {v2, v3}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    .line 762
    :cond_4c
    monitor-exit v16

    return-void

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 628
    invoke-static {v14}, Lcom/android/launcher3/bf;->b(Ljava/io/Closeable;)V

    .line 629
    throw v2

    :catchall_1
    move-exception v0

    move-object/from16 v16, v8

    :goto_3a
    move-object v2, v0

    .line 762
    monitor-exit v16
    :try_end_40
    .catchall {:try_start_40 .. :try_end_40} :catchall_2

    throw v2

    :catchall_2
    move-exception v0

    goto :goto_3a

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_4
        0x1 -> :sswitch_4
        0x2 -> :sswitch_3
        0x4 -> :sswitch_2
        0x5 -> :sswitch_1
        0x6 -> :sswitch_4
        0x2016 -> :sswitch_0
        0x2017 -> :sswitch_0
    .end sparse-switch
.end method

.method protected rF()V
    .locals 10

    .line 940
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->cqX:Lcom/mimikko/mimikkoui/launcher3/customization/model/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->alu()Ljava/util/HashSet;

    move-result-object v0

    .line 942
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v1}, Lcom/android/launcher3/compat/s;->getUserProfiles()Ljava/util/List;

    move-result-object v1

    .line 944
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CN:Lcom/android/launcher3/b;

    invoke-virtual {v2}, Lcom/android/launcher3/b;->clear()V

    .line 945
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 948
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xo:Lcom/android/launcher3/compat/i;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Lcom/android/launcher3/compat/i;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 956
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_3

    .line 959
    :cond_0
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v4, v2}, Lcom/android/launcher3/compat/s;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v4

    .line 960
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v5}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 962
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    .line 963
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/compat/f;

    .line 965
    invoke-virtual {v7}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 966
    invoke-virtual {v7}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_2

    .line 971
    :cond_1
    iget-object v8, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CN:Lcom/android/launcher3/b;

    check-cast v8, Lcom/mimikko/mimikkoui/launcher3/customization/b;

    new-instance v9, Lcom/android/launcher3/e;

    invoke-direct {v9, v7, v2, v4}, Lcom/android/launcher3/e;-><init>(Lcom/android/launcher3/compat/f;Landroid/os/UserHandle;Z)V

    .line 972
    invoke-virtual {v8, v9, v7, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/b;->a(Lcom/android/launcher3/e;Lcom/android/launcher3/compat/f;Ljava/util/HashSet;)V

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 975
    :cond_2
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v4}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3, v2}, Lcom/android/launcher3/util/q;->a(Landroid/content/Context;Ljava/util/List;Landroid/os/UserHandle;)V

    goto :goto_0

    :cond_3
    :goto_3
    return-void

    .line 987
    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/f;->CN:Lcom/android/launcher3/b;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    return-void
.end method
