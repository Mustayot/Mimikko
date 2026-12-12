.class Lcom/android/launcher3/util/q$a$1;
.super Ljava/lang/Object;
.source "ManagedProfileHeuristic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/util/q$a;->a(Lcom/android/launcher3/model/j;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic amT:Lcom/android/launcher3/util/q$a;


# direct methods
.method constructor <init>(Lcom/android/launcher3/util/q$a;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/android/launcher3/util/q$a$1;->amT:Lcom/android/launcher3/util/q$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 197
    iget-object v0, p0, Lcom/android/launcher3/util/q$a$1;->amT:Lcom/android/launcher3/util/q$a;

    iget-object v0, v0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    invoke-virtual {v0}, Lcom/android/launcher3/q;->iw()V

    .line 198
    iget-object v0, p0, Lcom/android/launcher3/util/q$a$1;->amT:Lcom/android/launcher3/util/q$a;

    iget-object v0, v0, Lcom/android/launcher3/util/q$a;->amL:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/bb;

    .line 199
    iget-object v2, p0, Lcom/android/launcher3/util/q$a$1;->amT:Lcom/android/launcher3/util/q$a;

    iget-object v2, v2, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/bb;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method
