.class Ldef/hg$a;
.super Lcom/android/launcher3/j;
.source "ImportDataTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/f$d;)V
    .locals 6

    .line 393
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-static {p1}, Ldef/hg;->aJ(Landroid/content/Context;)I

    move-result v5

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/j;-><init>(Landroid/content/Context;Landroid/appwidget/AppWidgetHost;Lcom/android/launcher3/f$d;Landroid/content/res/Resources;I)V

    return-void
.end method


# virtual methods
.method protected gR()Landroid/util/ArrayMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/launcher3/f$g;",
            ">;"
        }
    .end annotation

    .line 399
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    const-string v1, "favorite"

    .line 400
    new-instance v2, Lcom/android/launcher3/j$a;

    invoke-direct {v2, p0}, Lcom/android/launcher3/j$a;-><init>(Lcom/android/launcher3/j;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "shortcut"

    .line 401
    new-instance v2, Lcom/android/launcher3/j$f;

    iget-object v3, p0, Ldef/hg$a;->mSourceRes:Landroid/content/res/Resources;

    invoke-direct {v2, p0, v3}, Lcom/android/launcher3/j$f;-><init>(Lcom/android/launcher3/j;Landroid/content/res/Resources;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "resolve"

    .line 402
    new-instance v2, Lcom/android/launcher3/j$e;

    invoke-direct {v2, p0}, Lcom/android/launcher3/j$e;-><init>(Lcom/android/launcher3/j;)V

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
