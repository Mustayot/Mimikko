.class Lcom/android/launcher3/model/j$3;
.super Ljava/lang/Object;
.source "ModelWriter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/j;->c(Lcom/android/launcher3/q;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aeG:Lcom/android/launcher3/model/j;

.field final synthetic aeI:Lcom/android/launcher3/q;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/j;Lcom/android/launcher3/q;)V
    .locals 0

    .line 295
    iput-object p1, p0, Lcom/android/launcher3/model/j$3;->aeG:Lcom/android/launcher3/model/j;

    iput-object p2, p0, Lcom/android/launcher3/model/j$3;->aeI:Lcom/android/launcher3/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 297
    iget-object v0, p0, Lcom/android/launcher3/model/j$3;->aeG:Lcom/android/launcher3/model/j;

    iget-object v0, v0, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 298
    sget-object v1, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "container="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/launcher3/model/j$3;->aeI:Lcom/android/launcher3/q;

    iget-wide v3, v3, Lcom/android/launcher3/q;->id:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 300
    iget-object v1, p0, Lcom/android/launcher3/model/j$3;->aeG:Lcom/android/launcher3/model/j;

    iget-object v1, v1, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, p0, Lcom/android/launcher3/model/j$3;->aeG:Lcom/android/launcher3/model/j;

    iget-object v2, v2, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/launcher3/model/j$3;->aeI:Lcom/android/launcher3/q;

    iget-object v4, v4, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v1, v2, v4}, Lcom/android/launcher3/model/c;->a(Landroid/content/Context;Ljava/lang/Iterable;)V

    .line 301
    iget-object v1, p0, Lcom/android/launcher3/model/j$3;->aeI:Lcom/android/launcher3/q;

    iget-object v1, v1, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 303
    iget-object v1, p0, Lcom/android/launcher3/model/j$3;->aeI:Lcom/android/launcher3/q;

    iget-wide v1, v1, Lcom/android/launcher3/q;->id:J

    invoke-static {v1, v2}, Lcom/android/launcher3/al$d;->r(J)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1, v3, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 304
    iget-object v0, p0, Lcom/android/launcher3/model/j$3;->aeG:Lcom/android/launcher3/model/j;

    iget-object v0, v0, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object v1, p0, Lcom/android/launcher3/model/j$3;->aeG:Lcom/android/launcher3/model/j;

    iget-object v1, v1, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    const/4 v2, 0x1

    new-array v2, v2, [Lcom/android/launcher3/aa;

    iget-object v3, p0, Lcom/android/launcher3/model/j$3;->aeI:Lcom/android/launcher3/q;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/model/c;->a(Landroid/content/Context;[Lcom/android/launcher3/aa;)V

    return-void
.end method
