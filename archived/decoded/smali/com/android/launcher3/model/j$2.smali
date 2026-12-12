.class Lcom/android/launcher3/model/j$2;
.super Ljava/lang/Object;
.source "ModelWriter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/j;->a(Ljava/lang/Iterable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aeG:Lcom/android/launcher3/model/j;

.field final synthetic aeH:Ljava/lang/Iterable;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/j;Ljava/lang/Iterable;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lcom/android/launcher3/model/j$2;->aeG:Lcom/android/launcher3/model/j;

    iput-object p2, p0, Lcom/android/launcher3/model/j$2;->aeH:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 281
    iget-object v0, p0, Lcom/android/launcher3/model/j$2;->aeH:Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/aa;

    .line 282
    iget-wide v2, v1, Lcom/android/launcher3/aa;->id:J

    invoke-static {v2, v3}, Lcom/android/launcher3/al$d;->r(J)Landroid/net/Uri;

    move-result-object v2

    .line 283
    iget-object v3, p0, Lcom/android/launcher3/model/j$2;->aeG:Lcom/android/launcher3/model/j;

    iget-object v3, v3, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 285
    iget-object v2, p0, Lcom/android/launcher3/model/j$2;->aeG:Lcom/android/launcher3/model/j;

    iget-object v2, v2, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object v3, p0, Lcom/android/launcher3/model/j$2;->aeG:Lcom/android/launcher3/model/j;

    iget-object v3, v3, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    const/4 v4, 0x1

    new-array v4, v4, [Lcom/android/launcher3/aa;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    invoke-virtual {v2, v3, v4}, Lcom/android/launcher3/model/c;->a(Landroid/content/Context;[Lcom/android/launcher3/aa;)V

    goto :goto_0

    :cond_0
    return-void
.end method
