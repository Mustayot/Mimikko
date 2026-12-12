.class public Lcom/android/launcher3/f$c;
.super Ljava/lang/Object;
.source "AutoInstallsLayout.java"

# interfaces
.implements Lcom/android/launcher3/f$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "c"
.end annotation


# instance fields
.field final synthetic re:Lcom/android/launcher3/f;

.field private final rf:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/launcher3/f;)V
    .locals 1

    .line 531
    invoke-virtual {p1}, Lcom/android/launcher3/f;->gQ()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/f$c;-><init>(Lcom/android/launcher3/f;Landroid/util/ArrayMap;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/f;Landroid/util/ArrayMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;)V"
        }
    .end annotation

    .line 534
    iput-object p1, p0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 535
    iput-object p2, p0, Lcom/android/launcher3/f$c;->rf:Landroid/util/ArrayMap;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/res/XmlResourceParser;)J
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "title"

    const/4 v3, 0x0

    .line 542
    invoke-static {v1, v2, v3}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_0

    .line 544
    iget-object v4, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v4, v4, Lcom/android/launcher3/f;->mSourceRes:Landroid/content/res/Resources;

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 546
    :cond_0
    iget-object v2, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/android/launcher3/ba$q;->folder_name:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 549
    :goto_0
    iget-object v4, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v4, v4, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v5, "title"

    invoke-virtual {v4, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    iget-object v2, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v4, "itemType"

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 551
    iget-object v2, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v4, "spanX"

    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v4, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 552
    iget-object v2, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v4, "spanY"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v4, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 553
    iget-object v2, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v4, "_id"

    iget-object v7, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v7, v7, Lcom/android/launcher3/f;->qV:Lcom/android/launcher3/f$d;

    invoke-interface {v7}, Lcom/android/launcher3/f$d;->gS()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v2, v4, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 554
    iget-object v2, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v2, v2, Lcom/android/launcher3/f;->qV:Lcom/android/launcher3/f$d;

    iget-object v4, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v4, v4, Lcom/android/launcher3/f;->rd:Landroid/database/sqlite/SQLiteDatabase;

    iget-object v7, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v7, v7, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    invoke-interface {v2, v4, v7}, Lcom/android/launcher3/f$d;->a(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)J

    move-result-wide v7

    const-wide/16 v9, -0x1

    const-wide/16 v11, 0x0

    cmp-long v2, v7, v11

    if-gez v2, :cond_1

    return-wide v9

    .line 560
    :cond_1
    new-instance v2, Landroid/content/ContentValues;

    iget-object v4, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v4, v4, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    invoke-direct {v2, v4}, Landroid/content/ContentValues;-><init>(Landroid/content/ContentValues;)V

    .line 561
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 564
    invoke-interface/range {p1 .. p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v13

    const/4 v14, 0x0

    .line 566
    :goto_1
    invoke-interface/range {p1 .. p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v15

    const/4 v9, 0x3

    if-ne v15, v9, :cond_5

    .line 567
    invoke-interface/range {p1 .. p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v9

    if-le v9, v13, :cond_2

    goto :goto_3

    .line 592
    :cond_2
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v1, v5, :cond_4

    .line 594
    invoke-static {v7, v8}, Lcom/android/launcher3/al$d;->r(J)Landroid/net/Uri;

    move-result-object v1

    .line 595
    new-instance v5, Lcom/android/launcher3/LauncherProvider$c;

    const/4 v7, 0x0

    invoke-direct {v5, v1, v7, v7}, Lcom/android/launcher3/LauncherProvider$c;-><init>(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)V

    .line 596
    iget-object v1, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v1, v1, Lcom/android/launcher3/f;->rd:Landroid/database/sqlite/SQLiteDatabase;

    iget-object v8, v5, Lcom/android/launcher3/LauncherProvider$c;->Dx:Ljava/lang/String;

    iget-object v9, v5, Lcom/android/launcher3/LauncherProvider$c;->Dy:Ljava/lang/String;

    iget-object v5, v5, Lcom/android/launcher3/LauncherProvider$c;->Dz:[Ljava/lang/String;

    invoke-virtual {v1, v8, v9, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 601
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v6, :cond_3

    .line 602
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v5, "container"

    .line 603
    invoke-static {v2, v1, v5}, Lcom/android/launcher3/f;->a(Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;)V

    const-string v5, "screen"

    .line 604
    invoke-static {v2, v1, v5}, Lcom/android/launcher3/f;->a(Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;)V

    const-string v5, "cellX"

    .line 605
    invoke-static {v2, v1, v5}, Lcom/android/launcher3/f;->a(Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;)V

    const-string v5, "cellY"

    .line 606
    invoke-static {v2, v1, v5}, Lcom/android/launcher3/f;->a(Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;)V

    .line 608
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 609
    iget-object v4, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v4, v4, Lcom/android/launcher3/f;->rd:Landroid/database/sqlite/SQLiteDatabase;

    const-string v5, "favorites"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "_id="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v1, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-wide/from16 v16, v2

    goto :goto_2

    :cond_3
    const-wide/16 v16, -0x1

    goto :goto_2

    :cond_4
    move-wide/from16 v16, v7

    :goto_2
    return-wide v16

    :cond_5
    :goto_3
    if-eq v15, v5, :cond_7

    :cond_6
    :goto_4
    const-wide/16 v9, -0x1

    goto :goto_1

    .line 571
    :cond_7
    iget-object v9, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v9, v9, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    invoke-virtual {v9}, Landroid/content/ContentValues;->clear()V

    .line 572
    iget-object v9, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v9, v9, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v10, "container"

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v9, v10, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 573
    iget-object v9, v0, Lcom/android/launcher3/f$c;->re:Lcom/android/launcher3/f;

    iget-object v9, v9, Lcom/android/launcher3/f;->rb:Landroid/content/ContentValues;

    const-string v10, "rank"

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v9, v10, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 575
    iget-object v9, v0, Lcom/android/launcher3/f$c;->rf:Landroid/util/ArrayMap;

    invoke-interface/range {p1 .. p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/launcher3/f$g;

    if-eqz v9, :cond_8

    .line 577
    invoke-interface {v9, v1}, Lcom/android/launcher3/f$g;->a(Landroid/content/res/XmlResourceParser;)J

    move-result-wide v9

    cmp-long v15, v9, v11

    if-ltz v15, :cond_6

    .line 579
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 583
    :cond_8
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid folder item "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
