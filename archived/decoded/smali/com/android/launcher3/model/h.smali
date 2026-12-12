.class public Lcom/android/launcher3/model/h;
.super Ljava/lang/Object;
.source "LoaderResults.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LoaderResults"

.field private static final aeg:J = -0x1L

.field private static final aeh:I = 0x6


# instance fields
.field private final CG:Lcom/android/launcher3/ad;

.field private final CM:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/launcher3/LauncherModel$b;",
            ">;"
        }
    .end annotation
.end field

.field private final CN:Lcom/android/launcher3/b;

.field private final acL:Ljava/util/concurrent/Executor;

.field private final aei:Lcom/android/launcher3/model/c;

.field private final aej:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;ILjava/lang/ref/WeakReference;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/ad;",
            "Lcom/android/launcher3/model/c;",
            "Lcom/android/launcher3/b;",
            "I",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/launcher3/LauncherModel$b;",
            ">;)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Lcom/android/launcher3/ap;

    invoke-direct {v0}, Lcom/android/launcher3/ap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/h;->acL:Ljava/util/concurrent/Executor;

    .line 70
    iput-object p1, p0, Lcom/android/launcher3/model/h;->CG:Lcom/android/launcher3/ad;

    .line 71
    iput-object p2, p0, Lcom/android/launcher3/model/h;->aei:Lcom/android/launcher3/model/c;

    .line 72
    iput-object p3, p0, Lcom/android/launcher3/model/h;->CN:Lcom/android/launcher3/b;

    .line 73
    iput p4, p0, Lcom/android/launcher3/model/h;->aej:I

    if-nez p5, :cond_0

    .line 74
    new-instance p5, Ljava/lang/ref/WeakReference;

    const/4 p1, 0x0

    invoke-direct {p5, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_0
    iput-object p5, p0, Lcom/android/launcher3/model/h;->CM:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private a(JLjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/android/launcher3/aa;",
            ">(J",
            "Ljava/util/ArrayList<",
            "TT;>;",
            "Ljava/util/ArrayList<",
            "TT;>;",
            "Ljava/util/ArrayList<",
            "TT;>;)V"
        }
    .end annotation

    .line 232
    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 233
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 234
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/aa;

    if-nez v1, :cond_0

    .line 236
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 243
    :cond_1
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 244
    new-instance v1, Lcom/android/launcher3/model/h$10;

    invoke-direct {v1, p0}, Lcom/android/launcher3/model/h$10;-><init>(Lcom/android/launcher3/model/h;)V

    invoke-static {p3, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 250
    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/aa;

    .line 251
    iget-wide v2, v1, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v4, -0x64

    cmp-long v6, v2, v4

    if-nez v6, :cond_3

    .line 252
    iget-wide v2, v1, Lcom/android/launcher3/aa;->tG:J

    cmp-long v4, v2, p1

    if-nez v4, :cond_2

    .line 253
    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 254
    iget-wide v1, v1, Lcom/android/launcher3/aa;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 256
    :cond_2
    invoke-virtual {p5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 258
    :cond_3
    iget-wide v2, v1, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v4, -0x65

    cmp-long v6, v2, v4

    if-nez v6, :cond_4

    .line 259
    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 260
    iget-wide v1, v1, Lcom/android/launcher3/aa;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 262
    :cond_4
    iget-wide v2, v1, Lcom/android/launcher3/aa;->tH:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 263
    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    iget-wide v1, v1, Lcom/android/launcher3/aa;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 266
    :cond_5
    invoke-virtual {p5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    return-void
.end method

.method private a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/concurrent/Executor;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/aa;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/af;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            ")V"
        }
    .end annotation

    .line 316
    invoke-direct {p0, p1, p2, p4}, Lcom/android/launcher3/model/h;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/concurrent/Executor;)V

    .line 318
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    .line 320
    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 321
    new-instance v1, Lcom/android/launcher3/model/h$12;

    invoke-direct {v1, p0, v0}, Lcom/android/launcher3/model/h$12;-><init>(Lcom/android/launcher3/model/h;Lcom/android/launcher3/aa;)V

    .line 330
    invoke-interface {p4, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/concurrent/Executor;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/aa;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/af;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            ")V"
        }
    .end annotation

    .line 339
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    add-int/lit8 v3, v2, 0x6

    if-gt v3, v0, :cond_0

    const/4 v4, 0x6

    goto :goto_1

    :cond_0
    sub-int v4, v0, v2

    .line 343
    :goto_1
    new-instance v5, Lcom/android/launcher3/model/h$13;

    invoke-direct {v5, p0, p1, v2, v4}, Lcom/android/launcher3/model/h$13;-><init>(Lcom/android/launcher3/model/h;Ljava/util/ArrayList;II)V

    .line 352
    invoke-interface {p3, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    move v2, v3

    goto :goto_0

    .line 356
    :cond_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_2
    if-ge v1, p1, :cond_2

    .line 358
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 359
    new-instance v2, Lcom/android/launcher3/model/h$2;

    invoke-direct {v2, p0, v0}, Lcom/android/launcher3/model/h$2;-><init>(Lcom/android/launcher3/model/h;Lcom/android/launcher3/aa;)V

    .line 367
    invoke-interface {p3, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/model/h;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/launcher3/model/h;->CM:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method private n(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/aa;",
            ">;)V"
        }
    .end annotation

    .line 275
    iget-object v0, p0, Lcom/android/launcher3/model/h;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v0

    .line 276
    iget v1, v0, Lcom/android/launcher3/y;->numColumns:I

    .line 277
    iget v2, v0, Lcom/android/launcher3/y;->numColumns:I

    iget v0, v0, Lcom/android/launcher3/y;->numRows:I

    mul-int v2, v2, v0

    .line 278
    new-instance v0, Lcom/android/launcher3/model/h$11;

    invoke-direct {v0, p0, v2, v1}, Lcom/android/launcher3/model/h$11;-><init>(Lcom/android/launcher3/model/h;II)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method public r(Ljava/lang/Object;)Lcom/android/launcher3/util/p;
    .locals 2

    .line 419
    new-instance v0, Lcom/android/launcher3/util/p;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/android/launcher3/util/p;-><init>(Ljava/lang/Object;Landroid/os/Looper;)V

    .line 421
    iget-object p1, p0, Lcom/android/launcher3/model/h;->CM:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    .line 422
    invoke-virtual {v0}, Lcom/android/launcher3/util/p;->queueIdle()Z

    :cond_0
    return-object v0
.end method

.method public rw()V
    .locals 20

    move-object/from16 v7, p0

    .line 83
    iget-object v0, v7, Lcom/android/launcher3/model/h;->CM:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherModel$b;

    if-nez v0, :cond_0

    const-string v0, "LoaderResults"

    const-string v1, "LoaderTask running with no launcher"

    .line 88
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 93
    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 94
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 95
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 96
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 98
    iget-object v1, v7, Lcom/android/launcher3/model/h;->aei:Lcom/android/launcher3/model/c;

    monitor-enter v1

    .line 99
    :try_start_0
    iget-object v2, v7, Lcom/android/launcher3/model/h;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 100
    iget-object v2, v7, Lcom/android/launcher3/model/h;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 101
    iget-object v2, v7, Lcom/android/launcher3/model/h;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->acV:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 102
    iget-object v2, v7, Lcom/android/launcher3/model/h;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 103
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    iget v1, v7, Lcom/android/launcher3/model/h;->aej:I

    const/16 v2, -0x3e9

    if-eq v1, v2, :cond_1

    iget v0, v7, Lcom/android/launcher3/model/h;->aej:I

    goto :goto_0

    .line 108
    :cond_1
    invoke-interface {v0}, Lcom/android/launcher3/LauncherModel$b;->jW()I

    move-result v0

    .line 109
    :goto_0
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_2

    const/16 v0, -0x3e9

    :cond_2
    if-ltz v0, :cond_3

    const/4 v1, 0x1

    const/4 v11, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    const/4 v11, 0x0

    :goto_1
    if-eqz v11, :cond_4

    .line 117
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    :goto_2
    move-wide v12, v1

    goto :goto_3

    :cond_4
    const-wide/16 v1, -0x1

    goto :goto_2

    .line 120
    :goto_3
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 121
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 122
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 123
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 125
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 126
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v1, p0

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-wide v2, v12

    move-object/from16 v18, v5

    move-object v5, v14

    move-object/from16 v19, v6

    move-object v6, v15

    .line 128
    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/model/h;->a(JLjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    move-object v4, v8

    move-object/from16 v5, v19

    move-object/from16 v6, v18

    .line 130
    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/model/h;->a(JLjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    move-object v4, v9

    move-object/from16 v5, v16

    move-object/from16 v6, v17

    .line 132
    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/model/h;->a(JLjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 134
    invoke-direct {v7, v14}, Lcom/android/launcher3/model/h;->n(Ljava/util/ArrayList;)V

    .line 135
    invoke-direct {v7, v15}, Lcom/android/launcher3/model/h;->n(Ljava/util/ArrayList;)V

    .line 139
    new-instance v1, Lcom/android/launcher3/model/h$1;

    invoke-direct {v1, v7}, Lcom/android/launcher3/model/h$1;-><init>(Lcom/android/launcher3/model/h;)V

    .line 148
    iget-object v2, v7, Lcom/android/launcher3/model/h;->acL:Ljava/util/concurrent/Executor;

    invoke-interface {v2, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 151
    iget-object v1, v7, Lcom/android/launcher3/model/h;->acL:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/launcher3/model/h$6;

    invoke-direct {v2, v7, v10}, Lcom/android/launcher3/model/h$6;-><init>(Lcom/android/launcher3/model/h;Ljava/util/ArrayList;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 161
    iget-object v1, v7, Lcom/android/launcher3/model/h;->acL:Ljava/util/concurrent/Executor;

    move-object/from16 v3, v16

    move-object/from16 v2, v19

    .line 163
    invoke-direct {v7, v14, v2, v3, v1}, Lcom/android/launcher3/model/h;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/concurrent/Executor;)V

    if-eqz v11, :cond_5

    .line 174
    new-instance v2, Lcom/android/launcher3/util/ah;

    iget-object v3, v7, Lcom/android/launcher3/model/h;->acL:Ljava/util/concurrent/Executor;

    invoke-direct {v2, v3}, Lcom/android/launcher3/util/ah;-><init>(Ljava/util/concurrent/Executor;)V

    goto :goto_4

    :cond_5
    move-object v2, v1

    .line 177
    :goto_4
    new-instance v3, Lcom/android/launcher3/model/h$7;

    invoke-direct {v3, v7, v11, v2}, Lcom/android/launcher3/model/h$7;-><init>(Lcom/android/launcher3/model/h;ZLjava/util/concurrent/Executor;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    move-object/from16 v3, v17

    move-object/from16 v1, v18

    .line 188
    invoke-direct {v7, v15, v1, v3, v2}, Lcom/android/launcher3/model/h;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/concurrent/Executor;)V

    .line 195
    new-instance v1, Lcom/android/launcher3/model/h$8;

    invoke-direct {v1, v7}, Lcom/android/launcher3/model/h$8;-><init>(Lcom/android/launcher3/model/h;)V

    .line 203
    invoke-interface {v2, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    if-eqz v11, :cond_6

    .line 206
    new-instance v1, Lcom/android/launcher3/model/h$9;

    invoke-direct {v1, v7, v0, v2}, Lcom/android/launcher3/model/h$9;-><init>(Lcom/android/launcher3/model/h;ILjava/util/concurrent/Executor;)V

    .line 220
    iget-object v0, v7, Lcom/android/launcher3/model/h;->acL:Ljava/util/concurrent/Executor;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_6
    return-void

    :catchall_0
    move-exception v0

    .line 103
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public rx()V
    .locals 2

    .line 373
    iget-object v0, p0, Lcom/android/launcher3/model/h;->aei:Lcom/android/launcher3/model/c;

    monitor-enter v0

    .line 374
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/model/h;->aei:Lcom/android/launcher3/model/c;

    iget-object v1, v1, Lcom/android/launcher3/model/c;->ada:Lcom/android/launcher3/util/r;

    invoke-virtual {v1}, Lcom/android/launcher3/util/r;->clone()Lcom/android/launcher3/util/r;

    move-result-object v1

    .line 375
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 376
    new-instance v0, Lcom/android/launcher3/model/h$3;

    invoke-direct {v0, p0, v1}, Lcom/android/launcher3/model/h$3;-><init>(Lcom/android/launcher3/model/h;Lcom/android/launcher3/util/r;)V

    .line 385
    iget-object v1, p0, Lcom/android/launcher3/model/h;->acL:Ljava/util/concurrent/Executor;

    invoke-interface {v1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v1

    .line 375
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public ry()V
    .locals 2

    .line 391
    iget-object v0, p0, Lcom/android/launcher3/model/h;->CN:Lcom/android/launcher3/b;

    iget-object v0, v0, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 393
    new-instance v1, Lcom/android/launcher3/model/h$4;

    invoke-direct {v1, p0, v0}, Lcom/android/launcher3/model/h$4;-><init>(Lcom/android/launcher3/model/h;Ljava/util/ArrayList;)V

    .line 401
    iget-object v0, p0, Lcom/android/launcher3/model/h;->acL:Ljava/util/concurrent/Executor;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public rz()V
    .locals 2

    .line 405
    iget-object v0, p0, Lcom/android/launcher3/model/h;->aei:Lcom/android/launcher3/model/c;

    iget-object v0, v0, Lcom/android/launcher3/model/c;->adb:Lcom/android/launcher3/model/q;

    .line 406
    invoke-virtual {v0}, Lcom/android/launcher3/model/q;->rH()Lcom/android/launcher3/util/r;

    move-result-object v0

    .line 407
    new-instance v1, Lcom/android/launcher3/model/h$5;

    invoke-direct {v1, p0, v0}, Lcom/android/launcher3/model/h$5;-><init>(Lcom/android/launcher3/model/h;Lcom/android/launcher3/util/r;)V

    .line 415
    iget-object v0, p0, Lcom/android/launcher3/model/h;->acL:Ljava/util/concurrent/Executor;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
