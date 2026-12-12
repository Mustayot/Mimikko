.class Ldef/hg$b;
.super Ljava/lang/Object;
.source "ImportDataTask.java"

# interfaces
.implements Lcom/android/launcher3/f$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field private final aiG:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final aiH:Lcom/android/launcher3/util/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/n<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final aiI:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentProviderOperation;",
            ">;"
        }
    .end annotation
.end field

.field private final aiJ:I

.field private aiK:I


# direct methods
.method constructor <init>(Ljava/util/HashSet;Lcom/android/launcher3/util/n;Ljava/util/ArrayList;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/android/launcher3/util/n<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentProviderOperation;",
            ">;II)V"
        }
    .end annotation

    .line 419
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 420
    iput-object p1, p0, Ldef/hg$b;->aiG:Ljava/util/HashSet;

    .line 421
    iput-object p2, p0, Ldef/hg$b;->aiH:Lcom/android/launcher3/util/n;

    .line 422
    iput-object p3, p0, Ldef/hg$b;->aiI:Ljava/util/ArrayList;

    .line 423
    iput p5, p0, Ldef/hg$b;->aiJ:I

    .line 424
    iput p4, p0, Ldef/hg$b;->aiK:I

    return-void
.end method


# virtual methods
.method public a(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)J
    .locals 7

    .line 434
    iget-object p1, p0, Ldef/hg$b;->aiH:Lcom/android/launcher3/util/n;

    invoke-virtual {p1}, Lcom/android/launcher3/util/n;->size()I

    move-result p1

    iget v0, p0, Ldef/hg$b;->aiJ:I

    const-wide/16 v1, 0x0

    if-lt p1, v0, :cond_0

    return-wide v1

    :cond_0
    :try_start_0
    const-string p1, "intent"

    .line 440
    invoke-virtual {p2, p1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 444
    invoke-static {p1}, Ldef/hg;->h(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 445
    iget-object v3, p0, Ldef/hg$b;->aiG:Ljava/util/HashSet;

    invoke-virtual {v3, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 449
    :cond_1
    iget-object v3, p0, Ldef/hg$b;->aiG:Ljava/util/HashSet;

    invoke-virtual {v3, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-wide v3, v1

    .line 453
    :goto_0
    iget-object v0, p0, Ldef/hg$b;->aiH:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, v3, v4}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    goto :goto_0

    .line 456
    :cond_2
    iget-object v0, p0, Ldef/hg$b;->aiH:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, v3, v4, p1}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    const-string p1, "screen"

    .line 457
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 458
    iget-object p1, p0, Ldef/hg$b;->aiI:Ljava/util/ArrayList;

    sget-object v0, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/ContentProviderOperation$Builder;->withValues(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-wide v1

    :cond_3
    :goto_1
    return-wide v1

    :catch_0
    return-wide v1
.end method

.method public gS()J
    .locals 2

    .line 429
    iget v0, p0, Ldef/hg$b;->aiK:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ldef/hg$b;->aiK:I

    int-to-long v0, v0

    return-wide v0
.end method
