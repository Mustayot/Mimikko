.class public Lcom/android/launcher3/model/j;
.super Ljava/lang/Object;
.source "ModelWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/model/j$a;,
        Lcom/android/launcher3/model/j$c;,
        Lcom/android/launcher3/model/j$b;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ModelWriter"


# instance fields
.field protected final aeE:Ljava/util/concurrent/Executor;

.field protected final aei:Lcom/android/launcher3/model/c;

.field protected final mContext:Landroid/content/Context;

.field private final wZ:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/model/c;Z)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    .line 60
    iput-object p2, p0, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    .line 61
    new-instance p1, Lcom/android/launcher3/util/o;

    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/android/launcher3/util/o;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/launcher3/model/j;->aeE:Ljava/util/concurrent/Executor;

    .line 62
    iput-boolean p3, p0, Lcom/android/launcher3/model/j;->wZ:Z

    return-void
.end method

.method private a(JLcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V
    .locals 6

    .line 101
    iget-object v0, p0, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object v0, v0, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/aa;

    if-eqz p1, :cond_4

    if-eq p3, p1, :cond_4

    .line 104
    instance-of p2, p1, Lcom/android/launcher3/bb;

    if-eqz p2, :cond_0

    instance-of p2, p3, Lcom/android/launcher3/bb;

    if-eqz p2, :cond_0

    .line 105
    move-object p2, p1

    check-cast p2, Lcom/android/launcher3/bb;

    .line 106
    move-object v0, p3

    check-cast v0, Lcom/android/launcher3/bb;

    .line 107
    iget-object v1, p2, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p2, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    iget-object v2, v0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 108
    invoke-virtual {v1, v2}, Landroid/content/Intent;->filterEquals(Landroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-wide v1, p2, Lcom/android/launcher3/bb;->id:J

    iget-wide v3, v0, Lcom/android/launcher3/bb;->id:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    iget v1, p2, Lcom/android/launcher3/bb;->ze:I

    iget v2, v0, Lcom/android/launcher3/bb;->ze:I

    if-ne v1, v2, :cond_0

    iget-wide v1, p2, Lcom/android/launcher3/bb;->tH:J

    iget-wide v3, v0, Lcom/android/launcher3/bb;->tH:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    iget-wide v1, p2, Lcom/android/launcher3/bb;->tG:J

    iget-wide v3, v0, Lcom/android/launcher3/bb;->tG:J

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    iget v1, p2, Lcom/android/launcher3/bb;->tN:I

    iget v2, v0, Lcom/android/launcher3/bb;->tN:I

    if-ne v1, v2, :cond_0

    iget v1, p2, Lcom/android/launcher3/bb;->tO:I

    iget v2, v0, Lcom/android/launcher3/bb;->tO:I

    if-ne v1, v2, :cond_0

    iget v1, p2, Lcom/android/launcher3/bb;->spanX:I

    iget v2, v0, Lcom/android/launcher3/bb;->spanX:I

    if-ne v1, v2, :cond_0

    iget p2, p2, Lcom/android/launcher3/bb;->spanY:I

    iget v0, v0, Lcom/android/launcher3/bb;->spanY:I

    if-ne p2, v0, :cond_0

    return-void

    .line 125
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "item: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Lcom/android/launcher3/aa;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_1
    const-string p3, "null"

    :goto_0
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "modelItem: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2

    .line 127
    invoke-virtual {p1}, Lcom/android/launcher3/aa;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    const-string p1, "null"

    :goto_1
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "Error: ItemInfo passed to checkItemInfo doesn\'t match original"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 129
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    if-eqz p4, :cond_3

    .line 131
    invoke-virtual {p2, p4}, Ljava/lang/RuntimeException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 134
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    iget-object p2, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/android/launcher3/ba$q;->db_update_error:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method private a(Lcom/android/launcher3/aa;JJII)V
    .locals 3

    .line 67
    iput-wide p2, p1, Lcom/android/launcher3/aa;->tH:J

    .line 68
    iput p6, p1, Lcom/android/launcher3/aa;->tN:I

    .line 69
    iput p7, p1, Lcom/android/launcher3/aa;->tO:I

    const-wide/16 v0, -0x65

    cmp-long v2, p2, v0

    if-nez v2, :cond_1

    .line 73
    iget-boolean p2, p0, Lcom/android/launcher3/model/j;->wZ:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    .line 74
    invoke-static {p2}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object p2

    iget p2, p2, Lcom/android/launcher3/y;->numHotseatIcons:I

    sub-int/2addr p2, p7

    add-int/lit8 p2, p2, -0x1

    int-to-long p2, p2

    goto :goto_0

    :cond_0
    int-to-long p2, p6

    :goto_0
    iput-wide p2, p1, Lcom/android/launcher3/aa;->tG:J

    goto :goto_1

    .line 76
    :cond_1
    iput-wide p4, p1, Lcom/android/launcher3/aa;->tG:J

    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/model/j;JLcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/launcher3/model/j;->a(JLcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aa;JJIIII)V
    .locals 0

    .line 208
    invoke-direct/range {p0 .. p7}, Lcom/android/launcher3/model/j;->a(Lcom/android/launcher3/aa;JJII)V

    .line 209
    iput p8, p1, Lcom/android/launcher3/aa;->spanX:I

    .line 210
    iput p9, p1, Lcom/android/launcher3/aa;->spanY:I

    .line 212
    new-instance p2, Lcom/android/launcher3/util/d;

    iget-object p3, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-direct {p2, p3}, Lcom/android/launcher3/util/d;-><init>(Landroid/content/Context;)V

    const-string p3, "container"

    iget-wide p4, p1, Lcom/android/launcher3/aa;->tH:J

    .line 213
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Long;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "cellX"

    iget p4, p1, Lcom/android/launcher3/aa;->tN:I

    .line 214
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "cellY"

    iget p4, p1, Lcom/android/launcher3/aa;->tO:I

    .line 215
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "rank"

    iget p4, p1, Lcom/android/launcher3/aa;->zh:I

    .line 216
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "spanX"

    iget p4, p1, Lcom/android/launcher3/aa;->spanX:I

    .line 217
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "spanY"

    iget p4, p1, Lcom/android/launcher3/aa;->spanY:I

    .line 218
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "screen"

    iget-wide p4, p1, Lcom/android/launcher3/aa;->tG:J

    .line 219
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Long;)Lcom/android/launcher3/util/d;

    move-result-object p2

    .line 221
    iget-object p3, p0, Lcom/android/launcher3/model/j;->aeE:Ljava/util/concurrent/Executor;

    new-instance p4, Lcom/android/launcher3/model/j$b;

    invoke-direct {p4, p0, p1, p2}, Lcom/android/launcher3/model/j$b;-><init>(Lcom/android/launcher3/model/j;Lcom/android/launcher3/aa;Lcom/android/launcher3/util/d;)V

    invoke-interface {p3, p4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/Iterable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/launcher3/aa;",
            ">;)V"
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lcom/android/launcher3/model/j;->aeE:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/launcher3/model/j$2;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/model/j$2;-><init>(Lcom/android/launcher3/model/j;Ljava/lang/Iterable;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/util/ArrayList;JI)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/aa;",
            ">;JI)V"
        }
    .end annotation

    move-object v8, p0

    move-object/from16 v9, p1

    .line 161
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 162
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v0, 0x0

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v11, :cond_0

    .line 165
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/android/launcher3/aa;

    move/from16 v14, p4

    int-to-long v4, v14

    .line 166
    iget v6, v13, Lcom/android/launcher3/aa;->tN:I

    iget v7, v13, Lcom/android/launcher3/aa;->tO:I

    move-object v0, p0

    move-object v1, v13

    move-wide/from16 v2, p2

    invoke-direct/range {v0 .. v7}, Lcom/android/launcher3/model/j;->a(Lcom/android/launcher3/aa;JJII)V

    .line 168
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "container"

    .line 169
    iget-wide v2, v13, Lcom/android/launcher3/aa;->tH:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v1, "cellX"

    .line 170
    iget v2, v13, Lcom/android/launcher3/aa;->tN:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "cellY"

    .line 171
    iget v2, v13, Lcom/android/launcher3/aa;->tO:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "rank"

    .line 172
    iget v2, v13, Lcom/android/launcher3/aa;->zh:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "screen"

    .line 173
    iget-wide v2, v13, Lcom/android/launcher3/aa;->tG:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 175
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 177
    :cond_0
    iget-object v0, v8, Lcom/android/launcher3/model/j;->aeE:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/launcher3/model/j$c;

    invoke-direct {v1, p0, v9, v10}, Lcom/android/launcher3/model/j$c;-><init>(Lcom/android/launcher3/model/j;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Lcom/android/launcher3/aa;JJII)V
    .locals 5

    .line 87
    :try_start_0
    iget-wide v0, p1, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 89
    invoke-virtual/range {p0 .. p7}, Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual/range {p0 .. p7}, Lcom/android/launcher3/model/j;->c(Lcom/android/launcher3/aa;JJII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 95
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 96
    iget-object p1, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    iget-object p2, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/android/launcher3/ba$q;->db_update_error:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public c(Lcom/android/launcher3/aa;JJII)V
    .locals 0

    .line 144
    invoke-direct/range {p0 .. p7}, Lcom/android/launcher3/model/j;->a(Lcom/android/launcher3/aa;JJII)V

    .line 146
    new-instance p2, Lcom/android/launcher3/util/d;

    iget-object p3, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-direct {p2, p3}, Lcom/android/launcher3/util/d;-><init>(Landroid/content/Context;)V

    const-string p3, "container"

    iget-wide p4, p1, Lcom/android/launcher3/aa;->tH:J

    .line 147
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Long;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "cellX"

    iget p4, p1, Lcom/android/launcher3/aa;->tN:I

    .line 148
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "cellY"

    iget p4, p1, Lcom/android/launcher3/aa;->tO:I

    .line 149
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "rank"

    iget p4, p1, Lcom/android/launcher3/aa;->zh:I

    .line 150
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p2

    const-string p3, "screen"

    iget-wide p4, p1, Lcom/android/launcher3/aa;->tG:J

    .line 151
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Long;)Lcom/android/launcher3/util/d;

    move-result-object p2

    .line 153
    iget-object p3, p0, Lcom/android/launcher3/model/j;->aeE:Ljava/util/concurrent/Executor;

    new-instance p4, Lcom/android/launcher3/model/j$b;

    invoke-direct {p4, p0, p1, p2}, Lcom/android/launcher3/model/j$b;-><init>(Lcom/android/launcher3/model/j;Lcom/android/launcher3/aa;Lcom/android/launcher3/util/d;)V

    invoke-interface {p3, p4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public c(Lcom/android/launcher3/q;)V
    .locals 2

    .line 295
    iget-object v0, p0, Lcom/android/launcher3/model/j;->aeE:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/launcher3/model/j$3;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/model/j$3;-><init>(Lcom/android/launcher3/model/j;Lcom/android/launcher3/q;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public d(Lcom/android/launcher3/aa;JJII)V
    .locals 2

    .line 239
    invoke-direct/range {p0 .. p7}, Lcom/android/launcher3/model/j;->a(Lcom/android/launcher3/aa;JJII)V

    .line 241
    new-instance p5, Lcom/android/launcher3/util/d;

    iget-object p2, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-direct {p5, p2}, Lcom/android/launcher3/util/d;-><init>(Landroid/content/Context;)V

    .line 242
    iget-object p2, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p4

    .line 243
    invoke-virtual {p1, p5}, Lcom/android/launcher3/aa;->a(Lcom/android/launcher3/util/d;)V

    const-string p2, "generate_new_item_id"

    .line 245
    invoke-static {p4, p2}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "value"

    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide p2

    iput-wide p2, p1, Lcom/android/launcher3/aa;->id:J

    const-string p2, "_id"

    .line 246
    iget-wide p6, p1, Lcom/android/launcher3/aa;->id:J

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p5, p2, p3}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Long;)Lcom/android/launcher3/util/d;

    .line 248
    new-instance p2, Ljava/lang/Throwable;

    invoke-direct {p2}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p7

    .line 249
    iget-object v0, p0, Lcom/android/launcher3/model/j;->aeE:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/launcher3/model/j$1;

    move-object p2, v1

    move-object p3, p0

    move-object p6, p1

    invoke-direct/range {p2 .. p7}, Lcom/android/launcher3/model/j$1;-><init>(Lcom/android/launcher3/model/j;Landroid/content/ContentResolver;Lcom/android/launcher3/util/d;Lcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public e(Lcom/android/launcher3/util/k;)V
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object v0, v0, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/util/k;->b(Ljava/lang/Iterable;)Ljava/util/HashSet;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/j;->a(Ljava/lang/Iterable;)V

    return-void
.end method

.method public m(Lcom/android/launcher3/aa;)V
    .locals 3

    .line 228
    new-instance v0, Lcom/android/launcher3/util/d;

    iget-object v1, p0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/launcher3/util/d;-><init>(Landroid/content/Context;)V

    .line 229
    invoke-virtual {p1, v0}, Lcom/android/launcher3/aa;->a(Lcom/android/launcher3/util/d;)V

    .line 230
    iget-object v1, p0, Lcom/android/launcher3/model/j;->aeE:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/launcher3/model/j$b;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/launcher3/model/j$b;-><init>(Lcom/android/launcher3/model/j;Lcom/android/launcher3/aa;Lcom/android/launcher3/util/d;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public n(Lcom/android/launcher3/aa;)V
    .locals 2

    const/4 v0, 0x1

    .line 265
    new-array v0, v0, [Lcom/android/launcher3/aa;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/j;->a(Ljava/lang/Iterable;)V

    return-void
.end method

.method public o(Ljava/util/ArrayList;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/aa;",
            ">;)V"
        }
    .end annotation

    .line 185
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 186
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 189
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/aa;

    .line 191
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const-string v5, "container"

    .line 192
    iget-wide v6, v3, Lcom/android/launcher3/aa;->tH:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v5, "cellX"

    .line 193
    iget v6, v3, Lcom/android/launcher3/aa;->tN:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "cellY"

    .line 194
    iget v6, v3, Lcom/android/launcher3/aa;->tO:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "rank"

    .line 195
    iget v6, v3, Lcom/android/launcher3/aa;->zh:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "screen"

    .line 196
    iget-wide v6, v3, Lcom/android/launcher3/aa;->tG:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 198
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 200
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/model/j;->aeE:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/launcher3/model/j$c;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/launcher3/model/j$c;-><init>(Lcom/android/launcher3/model/j;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
