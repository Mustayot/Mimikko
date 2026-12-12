.class Lcom/android/launcher3/t$1;
.super Ljava/lang/Object;
.source "IconCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/t;->a(Lcom/android/launcher3/t$e;Lcom/android/launcher3/ab;)Lcom/android/launcher3/t$d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic xw:Lcom/android/launcher3/ab;

.field final synthetic xx:Lcom/android/launcher3/t$e;

.field final synthetic xy:Lcom/android/launcher3/t;


# direct methods
.method constructor <init>(Lcom/android/launcher3/t;Lcom/android/launcher3/ab;Lcom/android/launcher3/t$e;)V
    .locals 0

    .line 420
    iput-object p1, p0, Lcom/android/launcher3/t$1;->xy:Lcom/android/launcher3/t;

    iput-object p2, p0, Lcom/android/launcher3/t$1;->xw:Lcom/android/launcher3/ab;

    iput-object p3, p0, Lcom/android/launcher3/t$1;->xx:Lcom/android/launcher3/t$e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 424
    iget-object v0, p0, Lcom/android/launcher3/t$1;->xw:Lcom/android/launcher3/ab;

    instance-of v0, v0, Lcom/android/launcher3/e;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/t$1;->xw:Lcom/android/launcher3/ab;

    instance-of v0, v0, Lcom/android/launcher3/bb;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 426
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/t$1;->xw:Lcom/android/launcher3/ab;

    instance-of v0, v0, Lcom/android/launcher3/model/l;

    if-eqz v0, :cond_2

    .line 427
    iget-object v0, p0, Lcom/android/launcher3/t$1;->xy:Lcom/android/launcher3/t;

    iget-object v2, p0, Lcom/android/launcher3/t$1;->xw:Lcom/android/launcher3/ab;

    check-cast v2, Lcom/android/launcher3/model/l;

    invoke-virtual {v0, v2, v1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/model/l;Z)V

    goto :goto_1

    .line 425
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/t$1;->xy:Lcom/android/launcher3/t;

    iget-object v2, p0, Lcom/android/launcher3/t$1;->xw:Lcom/android/launcher3/ab;

    invoke-virtual {v0, v2, v1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    .line 429
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/android/launcher3/t$1;->xy:Lcom/android/launcher3/t;

    iget-object v0, v0, Lcom/android/launcher3/t;->xl:Lcom/android/launcher3/ap;

    new-instance v1, Lcom/android/launcher3/t$1$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/t$1$1;-><init>(Lcom/android/launcher3/t$1;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ap;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
