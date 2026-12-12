.class public Lcom/android/launcher3/model/f;
.super Ljava/lang/Object;
.source "GridSizeMigrationTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/model/f$b;,
        Lcom/android/launcher3/model/f$a;,
        Lcom/android/launcher3/model/f$c;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = true

.field private static final TAG:Ljava/lang/String; = "GridSizeMigrationTask"

.field public static aci:Z = false

.field private static final adm:Ljava/lang/String; = "migration_src_workspace_size"

.field private static final adn:Ljava/lang/String; = "migration_src_hotseat_count"

.field private static final ado:F = 1.0f

.field private static final adp:F = 0.8f

.field private static final adq:F = 2.0f

.field private static final adr:F = 0.6f

.field private static final ads:F = 0.5f


# instance fields
.field private final adA:I

.field private final adB:I

.field private final adC:Z

.field private final adD:Z

.field private final adE:I

.field private final adF:I

.field private final adt:Landroid/content/ContentValues;

.field protected final adu:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final adv:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentProviderOperation;",
            ">;"
        }
    .end annotation
.end field

.field protected final adw:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation
.end field

.field private final adx:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final ady:I

.field private final adz:I

.field private final mContext:Landroid/content/Context;

.field private final qX:Lcom/android/launcher3/y;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Lcom/android/launcher3/y;Ljava/util/HashSet;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/launcher3/y;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/f;->adt:Landroid/content/ContentValues;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/f;->adv:Ljava/util/ArrayList;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    .line 99
    iput-object p1, p0, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    .line 100
    iput-object p2, p0, Lcom/android/launcher3/model/f;->qX:Lcom/android/launcher3/y;

    .line 101
    iput-object p3, p0, Lcom/android/launcher3/model/f;->adx:Ljava/util/HashSet;

    .line 103
    iput p4, p0, Lcom/android/launcher3/model/f;->adE:I

    .line 105
    iput p5, p0, Lcom/android/launcher3/model/f;->adF:I

    const/4 p1, -0x1

    .line 108
    iput p1, p0, Lcom/android/launcher3/model/f;->adB:I

    iput p1, p0, Lcom/android/launcher3/model/f;->adA:I

    iput p1, p0, Lcom/android/launcher3/model/f;->adz:I

    iput p1, p0, Lcom/android/launcher3/model/f;->ady:I

    const/4 p1, 0x0

    .line 109
    iput-boolean p1, p0, Lcom/android/launcher3/model/f;->adD:Z

    iput-boolean p1, p0, Lcom/android/launcher3/model/f;->adC:Z

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Lcom/android/launcher3/y;Ljava/util/HashSet;Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/launcher3/y;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/graphics/Point;",
            "Landroid/graphics/Point;",
            ")V"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/f;->adt:Landroid/content/ContentValues;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/f;->adv:Ljava/util/ArrayList;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    .line 79
    iput-object p1, p0, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    .line 80
    iput-object p3, p0, Lcom/android/launcher3/model/f;->adx:Ljava/util/HashSet;

    .line 81
    iput-object p2, p0, Lcom/android/launcher3/model/f;->qX:Lcom/android/launcher3/y;

    .line 83
    iget p1, p4, Landroid/graphics/Point;->x:I

    iput p1, p0, Lcom/android/launcher3/model/f;->ady:I

    .line 84
    iget p1, p4, Landroid/graphics/Point;->y:I

    iput p1, p0, Lcom/android/launcher3/model/f;->adz:I

    .line 86
    iget p1, p5, Landroid/graphics/Point;->x:I

    iput p1, p0, Lcom/android/launcher3/model/f;->adA:I

    .line 87
    iget p1, p5, Landroid/graphics/Point;->y:I

    iput p1, p0, Lcom/android/launcher3/model/f;->adB:I

    .line 89
    iget p1, p0, Lcom/android/launcher3/model/f;->adA:I

    iget p2, p0, Lcom/android/launcher3/model/f;->ady:I

    const/4 p3, 0x0

    const/4 p4, 0x1

    if-ge p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/android/launcher3/model/f;->adC:Z

    .line 90
    iget p1, p0, Lcom/android/launcher3/model/f;->adB:I

    iget p2, p0, Lcom/android/launcher3/model/f;->adz:I

    if-ge p1, p2, :cond_1

    const/4 p3, 0x1

    :cond_1
    iput-boolean p3, p0, Lcom/android/launcher3/model/f;->adD:Z

    const/4 p1, -0x1

    .line 93
    iput p1, p0, Lcom/android/launcher3/model/f;->adF:I

    iput p1, p0, Lcom/android/launcher3/model/f;->adE:I

    return-void
.end method

.method private C(J)I
    .locals 4

    const-string v0, "_id"

    const-string v1, "intent"

    .line 780
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "container = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/model/f;->a([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x0

    .line 785
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 787
    :try_start_0
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/launcher3/model/f;->aJ(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 790
    :catch_0
    iget-object v1, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 793
    :cond_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return v0
.end method

.method private static R(II)Ljava/lang/String;
    .locals 4

    .line 887
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v1, "%d,%d"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 p1, 0x1

    aput-object p0, v2, p1

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/android/launcher3/model/f;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/android/launcher3/model/f;->adB:I

    return p0
.end method

.method private a(IIILjava/util/ArrayList;[F)Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;[F)",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation

    .line 377
    new-instance v6, Lcom/android/launcher3/util/h;

    iget v0, p0, Lcom/android/launcher3/model/f;->adA:I

    iget v1, p0, Lcom/android/launcher3/model/f;->adB:I

    invoke-direct {v6, v0, v1}, Lcom/android/launcher3/util/h;-><init>(II)V

    .line 378
    iget v3, p0, Lcom/android/launcher3/model/f;->adA:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x1

    move-object v0, v6

    move v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    .line 380
    iget-boolean v0, p0, Lcom/android/launcher3/model/f;->adC:Z

    const v1, 0x7fffffff

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const p1, 0x7fffffff

    .line 381
    :goto_0
    iget-boolean v0, p0, Lcom/android/launcher3/model/f;->adD:Z

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const p2, 0x7fffffff

    .line 383
    :goto_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 384
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 386
    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_2
    :goto_2
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_9

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/model/f$a;

    .line 387
    iget v4, v2, Lcom/android/launcher3/model/f$a;->tN:I

    if-gt v4, p1, :cond_3

    iget v4, v2, Lcom/android/launcher3/model/f$a;->spanX:I

    iget v5, v2, Lcom/android/launcher3/model/f$a;->tN:I

    add-int/2addr v4, v5

    if-gt v4, p1, :cond_4

    :cond_3
    iget v4, v2, Lcom/android/launcher3/model/f$a;->tO:I

    if-gt v4, p2, :cond_6

    iget v4, v2, Lcom/android/launcher3/model/f$a;->spanY:I

    iget v5, v2, Lcom/android/launcher3/model/f$a;->tO:I

    add-int/2addr v4, v5

    if-le v4, p2, :cond_6

    .line 389
    :cond_4
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 390
    iget v4, v2, Lcom/android/launcher3/model/f$a;->tN:I

    if-lt v4, p1, :cond_5

    iget v4, v2, Lcom/android/launcher3/model/f$a;->tN:I

    sub-int/2addr v4, v3

    iput v4, v2, Lcom/android/launcher3/model/f$a;->tN:I

    .line 391
    :cond_5
    iget v4, v2, Lcom/android/launcher3/model/f$a;->tO:I

    if-lt v4, p2, :cond_2

    iget v4, v2, Lcom/android/launcher3/model/f$a;->tO:I

    sub-int/2addr v4, v3

    iput v4, v2, Lcom/android/launcher3/model/f$a;->tO:I

    goto :goto_2

    .line 393
    :cond_6
    iget v4, v2, Lcom/android/launcher3/model/f$a;->tN:I

    if-le v4, p1, :cond_7

    iget v4, v2, Lcom/android/launcher3/model/f$a;->tN:I

    sub-int/2addr v4, v3

    iput v4, v2, Lcom/android/launcher3/model/f$a;->tN:I

    .line 394
    :cond_7
    iget v4, v2, Lcom/android/launcher3/model/f$a;->tO:I

    if-le v4, p2, :cond_8

    iget v4, v2, Lcom/android/launcher3/model/f$a;->tO:I

    sub-int/2addr v4, v3

    iput v4, v2, Lcom/android/launcher3/model/f$a;->tO:I

    .line 395
    :cond_8
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 396
    invoke-virtual {v6, v2, v3}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    goto :goto_2

    .line 400
    :cond_9
    new-instance p1, Lcom/android/launcher3/model/f$c;

    invoke-direct {p1, p0, v6, v1, p3}, Lcom/android/launcher3/model/f$c;-><init>(Lcom/android/launcher3/model/f;Lcom/android/launcher3/util/h;Ljava/util/ArrayList;I)V

    .line 402
    invoke-virtual {p1}, Lcom/android/launcher3/model/f$c;->ro()V

    .line 403
    iget-object p2, p1, Lcom/android/launcher3/model/f$c;->adL:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 p2, 0x0

    .line 404
    iget p3, p1, Lcom/android/launcher3/model/f$c;->adJ:F

    aput p3, p5, p2

    .line 405
    iget p1, p1, Lcom/android/launcher3/model/f$c;->adK:F

    aput p1, p5, v3

    return-object v0
.end method

.method public static aC(Landroid/content/Context;)Z
    .locals 15

    .line 903
    invoke-static {p0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 904
    invoke-static {p0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v1

    .line 906
    iget v2, v1, Lcom/android/launcher3/y;->numColumns:I

    iget v3, v1, Lcom/android/launcher3/y;->numRows:I

    invoke-static {v2, v3}, Lcom/android/launcher3/model/f;->R(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "migration_src_workspace_size"

    const-string v4, ""

    .line 908
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    iget v3, v1, Lcom/android/launcher3/y;->numHotseatIcons:I

    const-string v5, "migration_src_hotseat_count"

    iget v6, v1, Lcom/android/launcher3/y;->numHotseatIcons:I

    .line 909
    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-ne v3, v5, :cond_0

    return v4

    .line 914
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v3, 0x0

    .line 918
    :try_start_0
    invoke-static {p0}, Lcom/android/launcher3/model/f;->aD(Landroid/content/Context;)Ljava/util/HashSet;

    move-result-object v13

    const-string v7, "migration_src_hotseat_count"

    .line 920
    iget v8, v1, Lcom/android/launcher3/y;->numHotseatIcons:I

    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 921
    iget v7, v1, Lcom/android/launcher3/y;->numHotseatIcons:I

    if-eq v11, v7, :cond_1

    .line 924
    new-instance v14, Lcom/android/launcher3/model/f;

    invoke-static {p0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v9

    iget v12, v1, Lcom/android/launcher3/y;->numHotseatIcons:I

    move-object v7, v14

    move-object v8, p0

    move-object v10, v13

    invoke-direct/range {v7 .. v12}, Lcom/android/launcher3/model/f;-><init>(Landroid/content/Context;Lcom/android/launcher3/y;Ljava/util/HashSet;II)V

    .line 925
    invoke-virtual {v14}, Lcom/android/launcher3/model/f;->rk()Z

    move-result v7

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    .line 929
    :goto_0
    new-instance v8, Landroid/graphics/Point;

    iget v9, v1, Lcom/android/launcher3/y;->numColumns:I

    iget v10, v1, Lcom/android/launcher3/y;->numRows:I

    invoke-direct {v8, v9, v10}, Landroid/graphics/Point;-><init>(II)V

    const-string v9, "migration_src_workspace_size"

    .line 930
    invoke-interface {v0, v9, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/android/launcher3/model/f;->aL(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v9

    .line 933
    new-instance v10, Lcom/android/launcher3/model/f$b;

    invoke-direct {v10, v13, p0}, Lcom/android/launcher3/model/f$b;-><init>(Ljava/util/HashSet;Landroid/content/Context;)V

    invoke-virtual {v10, v9, v8}, Lcom/android/launcher3/model/f$b;->a(Landroid/graphics/Point;Landroid/graphics/Point;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/4 v7, 0x1

    :cond_2
    if-eqz v7, :cond_4

    .line 939
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    sget-object v9, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-virtual/range {v8 .. v13}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 941
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    .line 942
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    if-eqz v7, :cond_3

    goto :goto_1

    .line 944
    :cond_3
    new-instance p0, Ljava/lang/Exception;

    const-string v4, "Removed every thing during grid resize"

    invoke-direct {p0, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_1
    const-string p0, "GridSizeMigrationTask"

    .line 954
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Workspace migration completed in "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 955
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 954
    invoke-static {p0, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 958
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "migration_src_workspace_size"

    .line 959
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "migration_src_hotseat_count"

    iget v1, v1, Lcom/android/launcher3/y;->numHotseatIcons:I

    .line 960
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 961
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v4

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    :try_start_1
    const-string v4, "GridSizeMigrationTask"

    const-string v7, "Error during grid migration"

    .line 950
    invoke-static {v4, v7, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string p0, "GridSizeMigrationTask"

    .line 954
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Workspace migration completed in "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 955
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 954
    invoke-static {p0, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 958
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "migration_src_workspace_size"

    .line 959
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "migration_src_hotseat_count"

    iget v1, v1, Lcom/android/launcher3/y;->numHotseatIcons:I

    .line 960
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 961
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v3

    .line 954
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Workspace migration completed in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 955
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "GridSizeMigrationTask"

    .line 954
    invoke-static {v4, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 958
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "migration_src_workspace_size"

    .line 959
    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget v1, v1, Lcom/android/launcher3/y;->numHotseatIcons:I

    const-string v2, "migration_src_hotseat_count"

    .line 960
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 961
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 962
    throw p0
.end method

.method protected static aD(Landroid/content/Context;)Ljava/util/HashSet;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 971
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 972
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/16 v2, 0x2000

    .line 973
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v1

    .line 972
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInfo;

    .line 974
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 976
    :cond_0
    invoke-static {p0}, Lcom/android/launcher3/compat/m;->ao(Landroid/content/Context;)Lcom/android/launcher3/compat/m;

    move-result-object p0

    .line 977
    invoke-virtual {p0}, Lcom/android/launcher3/compat/m;->oP()Ljava/util/HashMap;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    .line 976
    invoke-virtual {v0, p0}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public static aE(Landroid/content/Context;)Lcom/android/launcher3/util/n;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Lcom/android/launcher3/util/n<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 986
    new-instance v6, Lcom/android/launcher3/model/f;

    .line 987
    invoke-static {p0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v2

    invoke-static {p0}, Lcom/android/launcher3/model/f;->aD(Landroid/content/Context;)Ljava/util/HashSet;

    move-result-object v3

    const v4, 0x7fffffff

    const v5, 0x7fffffff

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/model/f;-><init>(Landroid/content/Context;Lcom/android/launcher3/y;Ljava/util/HashSet;II)V

    .line 991
    invoke-direct {v6}, Lcom/android/launcher3/model/f;->rm()Ljava/util/ArrayList;

    move-result-object p0

    .line 993
    invoke-direct {v6}, Lcom/android/launcher3/model/f;->rj()Z

    .line 994
    new-instance v0, Lcom/android/launcher3/util/n;

    invoke-direct {v0}, Lcom/android/launcher3/util/n;-><init>()V

    .line 995
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/model/f$a;

    .line 996
    iget-wide v2, v1, Lcom/android/launcher3/model/f$a;->tG:J

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private aJ(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 806
    invoke-static {p1, v0}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 807
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 808
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/model/f;->aK(Ljava/lang/String;)V

    goto :goto_0

    .line 809
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 811
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/launcher3/model/f;->aK(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private aK(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 819
    iget-object v0, p0, Lcom/android/launcher3/model/f;->adx:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 820
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Package not available"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static aL(Ljava/lang/String;)Landroid/graphics/Point;
    .locals 3

    const-string v0, ","

    .line 882
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 883
    new-instance v0, Landroid/graphics/Point;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method static synthetic b(Lcom/android/launcher3/model/f;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/android/launcher3/model/f;->adA:I

    return p0
.end method

.method public static b(Landroid/content/Context;III)V
    .locals 1

    .line 892
    invoke-static {p0}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "migration_src_workspace_size"

    .line 893
    invoke-static {p1, p2}, Lcom/android/launcher3/model/f;->R(II)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "migration_src_hotseat_count"

    .line 894
    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 895
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static l(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation

    .line 874
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 875
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/model/f$a;

    .line 876
    invoke-virtual {v1}, Lcom/android/launcher3/model/f$a;->rn()Lcom/android/launcher3/model/f$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method static synthetic m(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 0

    .line 40
    invoke-static {p0}, Lcom/android/launcher3/model/f;->l(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method private rj()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/android/launcher3/model/f;->adv:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 119
    iget-object v0, p0, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/android/launcher3/LauncherProvider;->AUTHORITY:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/launcher3/model/f;->adv:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "GridSizeMigrationTask"

    .line 124
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Removing items: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    iget-object v3, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    iget-object v0, p0, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "_id"

    iget-object v3, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    .line 127
    invoke-static {v2, v3}, Lcom/android/launcher3/bf;->a(Ljava/lang/String;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 126
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 131
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/model/f;->adv:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private rm()Ljava/util/ArrayList;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation

    .line 609
    iget-object v0, p0, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    const-string v0, "_id"

    const-string v3, "itemType"

    const-string v4, "intent"

    const-string v5, "screen"

    filled-new-array {v0, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "container = -101"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    const-string v1, "_id"

    .line 617
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    const-string v2, "itemType"

    .line 618
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    const-string v3, "intent"

    .line 619
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    const-string v4, "screen"

    .line 620
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 622
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 623
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 624
    new-instance v6, Lcom/android/launcher3/model/f$a;

    invoke-direct {v6}, Lcom/android/launcher3/model/f$a;-><init>()V

    .line 625
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/android/launcher3/model/f$a;->id:J

    .line 626
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    iput v7, v6, Lcom/android/launcher3/model/f$a;->ze:I

    .line 627
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    iput-wide v7, v6, Lcom/android/launcher3/model/f$a;->tG:J

    .line 629
    iget-wide v7, v6, Lcom/android/launcher3/model/f$a;->tG:J

    iget v9, p0, Lcom/android/launcher3/model/f;->adE:I

    int-to-long v9, v9

    cmp-long v11, v7, v9

    if-ltz v11, :cond_0

    .line 630
    iget-object v7, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    iget-wide v8, v6, Lcom/android/launcher3/model/f$a;->id:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 636
    :cond_0
    :try_start_0
    iget v7, v6, Lcom/android/launcher3/model/f$a;->ze:I

    const/4 v8, 0x6

    if-eq v7, v8, :cond_2

    packed-switch v7, :pswitch_data_0

    .line 654
    new-instance v7, Ljava/lang/Exception;

    const-string v8, "Invalid item type"

    invoke-direct {v7, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v7

    .line 646
    :pswitch_0
    iget-wide v7, v6, Lcom/android/launcher3/model/f$a;->id:J

    invoke-direct {p0, v7, v8}, Lcom/android/launcher3/model/f;->C(J)I

    move-result v7

    if-eqz v7, :cond_1

    const/high16 v8, 0x3f000000    # 0.5f

    int-to-float v7, v7

    mul-float v7, v7, v8

    .line 650
    iput v7, v6, Lcom/android/launcher3/model/f$a;->weight:F

    goto :goto_2

    .line 648
    :cond_1
    new-instance v7, Ljava/lang/Exception;

    const-string v8, "Folder is empty"

    invoke-direct {v7, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v7

    .line 640
    :cond_2
    :pswitch_1
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/android/launcher3/model/f;->aJ(Ljava/lang/String;)V

    .line 641
    iget v7, v6, Lcom/android/launcher3/model/f$a;->ze:I

    if-nez v7, :cond_3

    const v7, 0x3f4ccccd    # 0.8f

    goto :goto_1

    :cond_3
    const/high16 v7, 0x3f800000    # 1.0f

    :goto_1
    iput v7, v6, Lcom/android/launcher3/model/f$a;->weight:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 663
    :goto_2
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catch_0
    move-exception v7

    const-string v8, "GridSizeMigrationTask"

    .line 658
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Removing item "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v10, v6, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 660
    iget-object v7, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    iget-wide v8, v6, Lcom/android/launcher3/model/f$a;->id:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 665
    :cond_4
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-object v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method protected A(J)V
    .locals 19

    move-object/from16 v6, p0

    .line 266
    invoke-virtual/range {p0 .. p2}, Lcom/android/launcher3/model/f;->B(J)Ljava/util/ArrayList;

    move-result-object v7

    const/4 v8, 0x2

    .line 278
    new-array v9, v8, [F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    const v1, 0x7fffffff

    const/4 v10, 0x0

    const/4 v2, 0x0

    const v0, 0x7fffffff

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v11, 0x0

    .line 282
    :goto_0
    iget v5, v6, Lcom/android/launcher3/model/f;->ady:I

    const/4 v12, 0x1

    if-ge v11, v5, :cond_7

    .line 285
    iget v5, v6, Lcom/android/launcher3/model/f;->adz:I

    sub-int/2addr v5, v12

    move/from16 v17, v0

    move/from16 v16, v1

    move-object/from16 v18, v2

    move v14, v3

    move v15, v4

    move v13, v5

    :goto_1
    if-ltz v13, :cond_5

    .line 288
    invoke-static {v7}, Lcom/android/launcher3/model/f;->l(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v4

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move v1, v11

    move v2, v13

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/model/f;->a(IIILjava/util/ArrayList;[F)Ljava/util/ArrayList;

    move-result-object v0

    .line 290
    aget v1, v9, v10

    cmpg-float v1, v1, v14

    if-ltz v1, :cond_0

    aget v1, v9, v10

    cmpl-float v1, v1, v14

    if-nez v1, :cond_3

    aget v1, v9, v12

    cmpg-float v1, v1, v15

    if-gez v1, :cond_3

    .line 291
    :cond_0
    aget v1, v9, v10

    .line 292
    aget v2, v9, v12

    .line 293
    iget-boolean v3, v6, Lcom/android/launcher3/model/f;->adC:Z

    if-eqz v3, :cond_1

    move/from16 v16, v11

    .line 294
    :cond_1
    iget-boolean v3, v6, Lcom/android/launcher3/model/f;->adD:Z

    if-eqz v3, :cond_2

    move/from16 v17, v13

    :cond_2
    move-object/from16 v18, v0

    move v14, v1

    move v15, v2

    .line 299
    :cond_3
    iget-boolean v0, v6, Lcom/android/launcher3/model/f;->adD:Z

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v13, v13, -0x1

    goto :goto_1

    :cond_5
    :goto_2
    move v3, v14

    move v4, v15

    move/from16 v1, v16

    move/from16 v0, v17

    move-object/from16 v2, v18

    .line 304
    iget-boolean v5, v6, Lcom/android/launcher3/model/f;->adC:Z

    if-nez v5, :cond_6

    goto :goto_3

    :cond_6
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_7
    :goto_3
    const-string v4, "GridSizeMigrationTask"

    const-string v5, "Removing row %d, column %d on screen %d"

    const/4 v9, 0x3

    .line 310
    new-array v9, v9, [Ljava/lang/Object;

    .line 311
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v9, v10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v9, v12

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v9, v8

    .line 310
    invoke-static {v5, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    new-instance v0, Lcom/android/launcher3/util/n;

    invoke-direct {v0}, Lcom/android/launcher3/util/n;-><init>()V

    .line 315
    invoke-static {v7}, Lcom/android/launcher3/model/f;->l(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/model/f$a;

    .line 316
    iget-wide v7, v4, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v0, v7, v8, v4}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    goto :goto_4

    .line 319
    :cond_8
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/model/f$a;

    .line 320
    iget-wide v7, v4, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v0, v7, v8}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/model/f$a;

    .line 321
    iget-wide v7, v4, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v0, v7, v8}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 324
    invoke-virtual {v4, v5}, Lcom/android/launcher3/model/f$a;->c(Lcom/android/launcher3/model/f$a;)Z

    move-result v5

    if-nez v5, :cond_9

    .line 325
    invoke-virtual {v6, v4}, Lcom/android/launcher3/model/f;->a(Lcom/android/launcher3/model/f$a;)V

    goto :goto_5

    .line 330
    :cond_a
    invoke-virtual {v0}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/model/f$a;

    .line 331
    iget-object v4, v6, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 334
    :cond_b
    iget-object v0, v6, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v7, 0x0

    cmpl-float v0, v3, v7

    if-nez v0, :cond_e

    .line 336
    new-instance v3, Lcom/android/launcher3/util/h;

    iget v0, v6, Lcom/android/launcher3/model/f;->adA:I

    iget v1, v6, Lcom/android/launcher3/model/f;->adB:I

    invoke-direct {v3, v0, v1}, Lcom/android/launcher3/util/h;-><init>(II)V

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 337
    iget v0, v6, Lcom/android/launcher3/model/f;->adA:I

    const/16 v18, 0x1

    const/16 v17, 0x0

    move-object v13, v3

    move/from16 v16, v0

    invoke-virtual/range {v13 .. v18}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    .line 338
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/model/f$a;

    .line 339
    invoke-virtual {v3, v1, v12}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    goto :goto_7

    .line 342
    :cond_c
    new-instance v8, Lcom/android/launcher3/model/f$c;

    iget-object v0, v6, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    .line 343
    invoke-static {v0}, Lcom/android/launcher3/model/f;->l(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v9, 0x0

    move-object v0, v8

    move-object/from16 v1, p0

    move-object v2, v3

    move-object v3, v4

    move v4, v9

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/model/f$c;-><init>(Lcom/android/launcher3/model/f;Lcom/android/launcher3/util/h;Ljava/util/ArrayList;IZ)V

    .line 344
    invoke-virtual {v8}, Lcom/android/launcher3/model/f$c;->ro()V

    .line 345
    iget v0, v8, Lcom/android/launcher3/model/f$c;->adJ:F

    cmpl-float v0, v0, v7

    if-nez v0, :cond_e

    .line 348
    iget-object v0, v8, Lcom/android/launcher3/model/f$c;->adL:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/model/f$a;

    move-wide/from16 v2, p1

    .line 349
    iput-wide v2, v1, Lcom/android/launcher3/model/f$a;->tG:J

    .line 350
    invoke-virtual {v6, v1}, Lcom/android/launcher3/model/f;->a(Lcom/android/launcher3/model/f$a;)V

    goto :goto_8

    .line 353
    :cond_d
    iget-object v0, v6, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_e
    return-void
.end method

.method protected B(J)Ljava/util/ArrayList;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    const-string v4, "_id"

    const-string v5, "itemType"

    const-string v6, "cellX"

    const-string v7, "cellY"

    const-string v8, "spanX"

    const-string v9, "spanY"

    const-string v10, "intent"

    const-string v11, "appWidgetProvider"

    const-string v12, "appWidgetId"

    .line 674
    filled-new-array/range {v4 .. v12}, [Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "container = -100 AND screen = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Lcom/android/launcher3/model/f;->a([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    const-string v0, "_id"

    .line 688
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v0, "itemType"

    .line 689
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    const-string v0, "cellX"

    .line 690
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    const-string v0, "cellY"

    .line 691
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    const-string v0, "spanX"

    .line 692
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    const-string v0, "spanY"

    .line 693
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    const-string v0, "intent"

    .line 694
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    const-string v0, "appWidgetProvider"

    .line 695
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    const-string v0, "appWidgetId"

    .line 696
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v13

    .line 698
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 699
    :goto_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 700
    new-instance v15, Lcom/android/launcher3/model/f$a;

    invoke-direct {v15}, Lcom/android/launcher3/model/f$a;-><init>()V

    move/from16 v16, v13

    move-object/from16 v17, v14

    .line 701
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    iput-wide v13, v15, Lcom/android/launcher3/model/f$a;->id:J

    .line 702
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v15, Lcom/android/launcher3/model/f$a;->ze:I

    .line 703
    invoke-interface {v4, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v15, Lcom/android/launcher3/model/f$a;->tN:I

    .line 704
    invoke-interface {v4, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v15, Lcom/android/launcher3/model/f$a;->tO:I

    .line 705
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v15, Lcom/android/launcher3/model/f$a;->spanX:I

    .line 706
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, v15, Lcom/android/launcher3/model/f$a;->spanY:I

    .line 707
    iput-wide v2, v15, Lcom/android/launcher3/model/f$a;->tG:J

    .line 711
    :try_start_0
    iget v0, v15, Lcom/android/launcher3/model/f$a;->ze:I

    const/4 v13, 0x4

    const/high16 v14, 0x40000000    # 2.0f

    if-eq v0, v13, :cond_3

    const/4 v13, 0x6

    if-eq v0, v13, :cond_1

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    .line 761
    new-instance v0, Ljava/lang/Exception;

    const-string v13, "Invalid item type"

    invoke-direct {v0, v13}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 757
    :pswitch_0
    iget v0, v15, Lcom/android/launcher3/model/f$a;->spanX:I

    int-to-float v0, v0

    const v13, 0x3f19999a    # 0.6f

    mul-float v0, v0, v13

    iget v13, v15, Lcom/android/launcher3/model/f$a;->spanY:I

    int-to-float v13, v13

    mul-float v0, v0, v13

    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v15, Lcom/android/launcher3/model/f$a;->weight:F

    goto :goto_1

    .line 748
    :pswitch_1
    iget-wide v13, v15, Lcom/android/launcher3/model/f$a;->id:J

    invoke-direct {v1, v13, v14}, Lcom/android/launcher3/model/f;->C(J)I

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v13, 0x3f000000    # 0.5f

    int-to-float v0, v0

    mul-float v0, v0, v13

    .line 752
    iput v0, v15, Lcom/android/launcher3/model/f$a;->weight:F

    :goto_1
    move/from16 v13, v16

    goto/16 :goto_6

    .line 750
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v13, "Folder is empty"

    invoke-direct {v0, v13}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 715
    :cond_1
    :pswitch_2
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/launcher3/model/f;->aJ(Ljava/lang/String;)V

    .line 716
    iget v0, v15, Lcom/android/launcher3/model/f$a;->ze:I

    if-nez v0, :cond_2

    const v0, 0x3f4ccccd    # 0.8f

    goto :goto_2

    :cond_2
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_2
    iput v0, v15, Lcom/android/launcher3/model/f$a;->weight:F

    goto :goto_1

    .line 721
    :cond_3
    invoke-interface {v4, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 722
    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 723
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/launcher3/model/f;->aK(Ljava/lang/String;)V

    .line 724
    iget v0, v15, Lcom/android/launcher3/model/f$a;->spanX:I

    int-to-float v0, v0

    const v13, 0x3f19999a    # 0.6f

    mul-float v0, v0, v13

    iget v13, v15, Lcom/android/launcher3/model/f$a;->spanY:I

    int-to-float v13, v13

    mul-float v0, v0, v13

    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v15, Lcom/android/launcher3/model/f$a;->weight:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move/from16 v13, v16

    .line 727
    :try_start_1
    invoke-interface {v4, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 728
    iget-object v14, v1, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    invoke-static {v14}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object v14

    .line 729
    invoke-virtual {v14, v0}, Lcom/android/launcher3/compat/b;->aU(I)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v0

    const/4 v14, 0x0

    if-eqz v0, :cond_4

    .line 732
    iget-object v14, v1, Lcom/android/launcher3/model/f;->qX:Lcom/android/launcher3/y;

    iget-object v2, v1, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v14, v2}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Lcom/android/launcher3/y;Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v14

    :cond_4
    if-eqz v14, :cond_7

    .line 735
    iget v0, v14, Landroid/graphics/Point;->x:I

    if-lez v0, :cond_5

    iget v0, v14, Landroid/graphics/Point;->x:I

    goto :goto_3

    :cond_5
    iget v0, v15, Lcom/android/launcher3/model/f$a;->spanX:I

    :goto_3
    iput v0, v15, Lcom/android/launcher3/model/f$a;->zf:I

    .line 736
    iget v0, v14, Landroid/graphics/Point;->y:I

    if-lez v0, :cond_6

    iget v0, v14, Landroid/graphics/Point;->y:I

    goto :goto_4

    :cond_6
    iget v0, v15, Lcom/android/launcher3/model/f$a;->spanY:I

    :goto_4
    iput v0, v15, Lcom/android/launcher3/model/f$a;->zg:I

    goto :goto_5

    :cond_7
    const/4 v0, 0x2

    .line 739
    iput v0, v15, Lcom/android/launcher3/model/f$a;->zg:I

    iput v0, v15, Lcom/android/launcher3/model/f$a;->zf:I

    .line 742
    :goto_5
    iget v0, v15, Lcom/android/launcher3/model/f$a;->zf:I

    iget v2, v1, Lcom/android/launcher3/model/f;->adA:I

    if-gt v0, v2, :cond_8

    iget v0, v15, Lcom/android/launcher3/model/f$a;->zg:I

    iget v2, v1, Lcom/android/launcher3/model/f;->adB:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-gt v0, v2, :cond_8

    :goto_6
    move-object/from16 v2, v17

    .line 770
    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v14, v2

    goto :goto_9

    :cond_8
    move-object/from16 v2, v17

    .line 743
    :try_start_2
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "Widget can\'t be resized down to fit the grid"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    goto :goto_8

    :catch_1
    move-exception v0

    goto :goto_7

    :catch_2
    move-exception v0

    move/from16 v13, v16

    :goto_7
    move-object/from16 v2, v17

    :goto_8
    const-string v3, "GridSizeMigrationTask"

    .line 765
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v5

    const-string v5, "Removing item "

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v19, v6

    iget-wide v5, v15, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v14, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 767
    iget-object v0, v1, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    iget-wide v5, v15, Lcom/android/launcher3/model/f$a;->id:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v14, v2

    move/from16 v5, v18

    move/from16 v6, v19

    :goto_9
    move-wide/from16 v2, p1

    goto/16 :goto_0

    :cond_9
    move-object v2, v14

    .line 772
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x2016
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected a([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 8

    .line 798
    iget-object v0, p0, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p1

    move-object v4, p2

    invoke-virtual/range {v1 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method protected a(Lcom/android/launcher3/model/f$a;)V
    .locals 3

    .line 362
    iget-object v0, p0, Lcom/android/launcher3/model/f;->adt:Landroid/content/ContentValues;

    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 363
    iget-object v0, p0, Lcom/android/launcher3/model/f;->adt:Landroid/content/ContentValues;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/model/f$a;->d(Landroid/content/ContentValues;)V

    .line 364
    iget-object v0, p0, Lcom/android/launcher3/model/f;->adv:Ljava/util/ArrayList;

    iget-wide v1, p1, Lcom/android/launcher3/model/f$a;->id:J

    .line 365
    invoke-static {v1, v2}, Lcom/android/launcher3/al$d;->r(J)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p1}, Landroid/content/ContentProviderOperation;->newUpdate(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/android/launcher3/model/f;->adt:Landroid/content/ContentValues;

    .line 366
    invoke-virtual {p1, v1}, Landroid/content/ContentProviderOperation$Builder;->withValues(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object p1

    .line 364
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected rk()Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 143
    invoke-direct {p0}, Lcom/android/launcher3/model/f;->rm()Ljava/util/ArrayList;

    move-result-object v0

    .line 145
    iget v1, p0, Lcom/android/launcher3/model/f;->adF:I

    add-int/lit8 v1, v1, -0x1

    .line 147
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v1, :cond_2

    .line 149
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/model/f$a;

    .line 152
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/model/f$a;

    .line 153
    iget v5, v4, Lcom/android/launcher3/model/f$a;->weight:F

    iget v6, v2, Lcom/android/launcher3/model/f$a;->weight:F

    cmpg-float v5, v5, v6

    if-gez v5, :cond_0

    move-object v2, v4

    goto :goto_1

    .line 158
    :cond_1
    iget-object v3, p0, Lcom/android/launcher3/model/f;->adu:Ljava/util/ArrayList;

    iget-wide v4, v2, Lcom/android/launcher3/model/f$a;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 164
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_3
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/model/f$a;

    .line 165
    iget-wide v4, v3, Lcom/android/launcher3/model/f$a;->tG:J

    int-to-long v6, v2

    cmp-long v8, v4, v6

    if-eqz v8, :cond_4

    .line 166
    iput-wide v6, v3, Lcom/android/launcher3/model/f$a;->tG:J

    .line 170
    iput v2, v3, Lcom/android/launcher3/model/f$a;->tN:I

    .line 171
    iput v1, v3, Lcom/android/launcher3/model/f$a;->tO:I

    .line 173
    invoke-virtual {p0, v3}, Lcom/android/launcher3/model/f;->a(Lcom/android/launcher3/model/f$a;)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    .line 177
    iget-object v3, p0, Lcom/android/launcher3/model/f;->qX:Lcom/android/launcher3/y;

    invoke-virtual {v3, v2}, Lcom/android/launcher3/y;->Z(I)Z

    move-result v3

    if-eqz v3, :cond_3

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 182
    :cond_5
    invoke-direct {p0}, Lcom/android/launcher3/model/f;->rj()Z

    move-result v0

    return v0
.end method

.method protected rl()Z
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/LauncherModel;->Y(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 190
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 194
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-string v4, "GridSizeMigrationTask"

    .line 196
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Migrating "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    invoke-virtual {p0, v2, v3}, Lcom/android/launcher3/model/f;->A(J)V

    goto :goto_0

    .line 201
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 202
    new-instance v1, Lcom/android/launcher3/util/n;

    invoke-direct {v1}, Lcom/android/launcher3/util/n;-><init>()V

    .line 203
    iget-object v2, p0, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/model/f$a;

    .line 204
    iget-wide v4, v3, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v1, v4, v5, v3}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    goto :goto_1

    .line 213
    :cond_1
    new-instance v2, Lcom/android/launcher3/model/f$c;

    new-instance v8, Lcom/android/launcher3/util/h;

    iget v3, p0, Lcom/android/launcher3/model/f;->adA:I

    iget v4, p0, Lcom/android/launcher3/model/f;->adB:I

    invoke-direct {v8, v3, v4}, Lcom/android/launcher3/util/h;-><init>(II)V

    iget-object v3, p0, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    .line 214
    invoke-static {v3}, Lcom/android/launcher3/model/f;->l(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x1

    move-object v6, v2

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lcom/android/launcher3/model/f$c;-><init>(Lcom/android/launcher3/model/f;Lcom/android/launcher3/util/h;Ljava/util/ArrayList;IZ)V

    .line 215
    invoke-virtual {v2}, Lcom/android/launcher3/model/f$c;->ro()V

    .line 216
    iget-object v3, v2, Lcom/android/launcher3/model/f$c;->adL:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_4

    .line 217
    iget-object v3, p0, Lcom/android/launcher3/model/f;->mContext:Landroid/content/Context;

    .line 218
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "generate_new_screen_id"

    .line 217
    invoke-static {v3, v4}, Lcom/android/launcher3/al$e;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "value"

    .line 220
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 222
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    iget-object v2, v2, Lcom/android/launcher3/model/f$c;->adL:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/model/f$a;

    .line 224
    iget-object v6, p0, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    iget-wide v7, v5, Lcom/android/launcher3/model/f$a;->id:J

    invoke-virtual {v1, v7, v8}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 227
    iput-wide v3, v5, Lcom/android/launcher3/model/f$a;->tG:J

    .line 228
    invoke-virtual {p0, v5}, Lcom/android/launcher3/model/f;->a(Lcom/android/launcher3/model/f$a;)V

    goto :goto_2

    .line 225
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Unable to find matching items"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 234
    :cond_3
    iget-object v2, p0, Lcom/android/launcher3/model/f;->adw:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 237
    sget-object v1, Lcom/android/launcher3/al$f;->CONTENT_URI:Landroid/net/Uri;

    .line 238
    iget-object v2, p0, Lcom/android/launcher3/model/f;->adv:Ljava/util/ArrayList;

    invoke-static {v1}, Landroid/content/ContentProviderOperation;->newDelete(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 239
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v2, :cond_5

    .line 241
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 242
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const-string v7, "_id"

    .line 243
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v7, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v5, "screenRank"

    .line 244
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 245
    iget-object v5, p0, Lcom/android/launcher3/model/f;->adv:Ljava/util/ArrayList;

    invoke-static {v1}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/ContentProviderOperation$Builder;->withValues(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 231
    :cond_4
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "None of the items can be placed on an empty screen"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 248
    :cond_5
    invoke-direct {p0}, Lcom/android/launcher3/model/f;->rj()Z

    move-result v0

    return v0

    .line 191
    :cond_6
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Unable to get workspace screens"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method
