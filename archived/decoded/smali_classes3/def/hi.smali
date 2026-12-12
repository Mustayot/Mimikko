.class public Ldef/hi;
.super Lcom/android/launcher3/model/f;
.source "LossyScreenMigrationTask.java"


# instance fields
.field private final aiL:Lcom/android/launcher3/util/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/n<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation
.end field

.field private final aiM:Lcom/android/launcher3/util/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/n<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation
.end field

.field private final rd:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Lcom/android/launcher3/y;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 6

    .line 48
    invoke-static {p1}, Ldef/hi;->aD(Landroid/content/Context;)Ljava/util/HashSet;

    move-result-object v3

    new-instance v4, Landroid/graphics/Point;

    iget v0, p2, Lcom/android/launcher3/y;->numColumns:I

    iget v1, p2, Lcom/android/launcher3/y;->numRows:I

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v4, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    new-instance v5, Landroid/graphics/Point;

    iget v0, p2, Lcom/android/launcher3/y;->numColumns:I

    iget v1, p2, Lcom/android/launcher3/y;->numRows:I

    invoke-direct {v5, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/model/f;-><init>(Landroid/content/Context;Lcom/android/launcher3/y;Ljava/util/HashSet;Landroid/graphics/Point;Landroid/graphics/Point;)V

    .line 52
    iput-object p3, p0, Ldef/hi;->rd:Landroid/database/sqlite/SQLiteDatabase;

    .line 53
    new-instance p1, Lcom/android/launcher3/util/n;

    invoke-direct {p1}, Lcom/android/launcher3/util/n;-><init>()V

    iput-object p1, p0, Ldef/hi;->aiL:Lcom/android/launcher3/util/n;

    .line 54
    new-instance p1, Lcom/android/launcher3/util/n;

    invoke-direct {p1}, Lcom/android/launcher3/util/n;-><init>()V

    iput-object p1, p0, Ldef/hi;->aiM:Lcom/android/launcher3/util/n;

    return-void
.end method


# virtual methods
.method protected B(J)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation

    .line 69
    invoke-super {p0, p1, p2}, Lcom/android/launcher3/model/f;->B(J)Ljava/util/ArrayList;

    move-result-object p1

    .line 70
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/model/f$a;

    .line 71
    iget-object v1, p0, Ldef/hi;->aiL:Lcom/android/launcher3/util/n;

    iget-wide v2, v0, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v0}, Lcom/android/launcher3/model/f$a;->rn()Lcom/android/launcher3/model/f$a;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 74
    iget v1, v0, Lcom/android/launcher3/model/f$a;->tO:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/android/launcher3/model/f$a;->tO:I

    .line 75
    iget-object v1, p0, Ldef/hi;->aiM:Lcom/android/launcher3/util/n;

    iget-wide v2, v0, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v0}, Lcom/android/launcher3/model/f$a;->rn()Lcom/android/launcher3/model/f$a;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method protected a([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 8

    .line 59
    iget-object v0, p0, Ldef/hi;->rd:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "favorites"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method protected a(Lcom/android/launcher3/model/f$a;)V
    .locals 3

    .line 64
    iget-object v0, p0, Ldef/hi;->aiM:Lcom/android/launcher3/util/n;

    iget-wide v1, p1, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {p1}, Lcom/android/launcher3/model/f$a;->rn()Lcom/android/launcher3/model/f$a;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    return-void
.end method

.method public sl()V
    .locals 10

    const-wide/16 v0, 0x0

    .line 82
    invoke-virtual {p0, v0, v1}, Ldef/hi;->A(J)V

    .line 84
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 85
    iget-object v1, p0, Ldef/hi;->aiM:Lcom/android/launcher3/util/n;

    invoke-virtual {v1}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/model/f$a;

    .line 86
    iget-object v3, p0, Ldef/hi;->aiL:Lcom/android/launcher3/util/n;

    iget-wide v4, v2, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v3, v4, v5}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/model/f$a;

    .line 88
    iget v4, v3, Lcom/android/launcher3/model/f$a;->tN:I

    iget v5, v2, Lcom/android/launcher3/model/f$a;->tN:I

    if-ne v4, v5, :cond_1

    iget v4, v3, Lcom/android/launcher3/model/f$a;->tO:I

    iget v5, v2, Lcom/android/launcher3/model/f$a;->tO:I

    if-ne v4, v5, :cond_1

    iget v4, v3, Lcom/android/launcher3/model/f$a;->spanX:I

    iget v5, v2, Lcom/android/launcher3/model/f$a;->spanX:I

    if-ne v4, v5, :cond_1

    iget v3, v3, Lcom/android/launcher3/model/f$a;->spanY:I

    iget v4, v2, Lcom/android/launcher3/model/f$a;->spanY:I

    if-eq v3, v4, :cond_0

    .line 90
    :cond_1
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 91
    invoke-virtual {v2, v0}, Lcom/android/launcher3/model/f$a;->d(Landroid/content/ContentValues;)V

    .line 92
    iget-object v3, p0, Ldef/hi;->rd:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "favorites"

    const-string v5, "_id = ?"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    iget-wide v8, v2, Lcom/android/launcher3/model/f$a;->id:J

    .line 93
    invoke-static {v8, v9}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v6, v7

    .line 92
    invoke-virtual {v3, v4, v0, v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 98
    :cond_2
    iget-object v0, p0, Ldef/hi;->adw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/model/f$a;

    .line 99
    iget-object v2, p0, Ldef/hi;->adu:Ljava/util/ArrayList;

    iget-wide v3, v1, Lcom/android/launcher3/model/f$a;->id:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 102
    :cond_3
    iget-object v0, p0, Ldef/hi;->adu:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 103
    iget-object v0, p0, Ldef/hi;->rd:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "favorites"

    const-string v2, "_id"

    iget-object v3, p0, Ldef/hi;->adu:Ljava/util/ArrayList;

    .line 104
    invoke-static {v2, v3}, Lcom/android/launcher3/bf;->a(Ljava/lang/String;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 103
    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_4
    return-void
.end method
