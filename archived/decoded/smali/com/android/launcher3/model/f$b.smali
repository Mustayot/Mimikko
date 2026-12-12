.class public Lcom/android/launcher3/model/f$b;
.super Ljava/lang/Object;
.source "GridSizeMigrationTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/model/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "b"
.end annotation


# instance fields
.field private final adx:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Ljava/util/HashSet;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 1008
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1009
    iput-object p1, p0, Lcom/android/launcher3/model/f$b;->adx:Ljava/util/HashSet;

    .line 1010
    iput-object p2, p0, Lcom/android/launcher3/model/f$b;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Point;Landroid/graphics/Point;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1015
    invoke-virtual {p2, p1}, Landroid/graphics/Point;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_5

    .line 1016
    iget v0, p1, Landroid/graphics/Point;->x:I

    iget v2, p2, Landroid/graphics/Point;->x:I

    if-ge v0, v2, :cond_0

    .line 1018
    iget v0, p2, Landroid/graphics/Point;->x:I

    iput v0, p1, Landroid/graphics/Point;->x:I

    .line 1020
    :cond_0
    iget v0, p1, Landroid/graphics/Point;->y:I

    iget v2, p2, Landroid/graphics/Point;->y:I

    if-ge v0, v2, :cond_1

    .line 1022
    iget v0, p2, Landroid/graphics/Point;->y:I

    iput v0, p1, Landroid/graphics/Point;->y:I

    .line 1027
    :cond_1
    :goto_0
    invoke-virtual {p2, p1}, Landroid/graphics/Point;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1029
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, p1}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    .line 1030
    iget v2, p2, Landroid/graphics/Point;->x:I

    iget v3, v0, Landroid/graphics/Point;->x:I

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    .line 1031
    iget v2, v0, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v4

    iput v2, v0, Landroid/graphics/Point;->x:I

    .line 1033
    :cond_2
    iget v2, p2, Landroid/graphics/Point;->y:I

    iget v3, v0, Landroid/graphics/Point;->y:I

    if-ge v2, v3, :cond_3

    .line 1034
    iget v2, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v2, v4

    iput v2, v0, Landroid/graphics/Point;->y:I

    .line 1036
    :cond_3
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/model/f$b;->b(Landroid/graphics/Point;Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v1, 0x1

    .line 1039
    :cond_4
    iget v2, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Point;->set(II)V

    goto :goto_0

    :cond_5
    return v1
.end method

.method protected b(Landroid/graphics/Point;Landroid/graphics/Point;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1046
    new-instance v6, Lcom/android/launcher3/model/f;

    iget-object v1, p0, Lcom/android/launcher3/model/f$b;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/android/launcher3/model/f$b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v2

    iget-object v3, p0, Lcom/android/launcher3/model/f$b;->adx:Ljava/util/HashSet;

    move-object v0, v6

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/model/f;-><init>(Landroid/content/Context;Lcom/android/launcher3/y;Ljava/util/HashSet;Landroid/graphics/Point;Landroid/graphics/Point;)V

    .line 1047
    invoke-virtual {v6}, Lcom/android/launcher3/model/f;->rl()Z

    move-result p1

    return p1
.end method
