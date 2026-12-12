.class Lcom/android/launcher3/model/h$13;
.super Ljava/lang/Object;
.source "LoaderResults.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/h;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/concurrent/Executor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aek:Lcom/android/launcher3/model/h;

.field final synthetic aeu:Ljava/util/ArrayList;

.field final synthetic aev:I

.field final synthetic aew:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/h;Ljava/util/ArrayList;II)V
    .locals 0

    .line 343
    iput-object p1, p0, Lcom/android/launcher3/model/h$13;->aek:Lcom/android/launcher3/model/h;

    iput-object p2, p0, Lcom/android/launcher3/model/h$13;->aeu:Ljava/util/ArrayList;

    iput p3, p0, Lcom/android/launcher3/model/h$13;->aev:I

    iput p4, p0, Lcom/android/launcher3/model/h$13;->aew:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 346
    iget-object v0, p0, Lcom/android/launcher3/model/h$13;->aek:Lcom/android/launcher3/model/h;

    invoke-static {v0}, Lcom/android/launcher3/model/h;->b(Lcom/android/launcher3/model/h;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherModel$b;

    if-eqz v0, :cond_0

    .line 348
    iget-object v1, p0, Lcom/android/launcher3/model/h$13;->aeu:Ljava/util/ArrayList;

    iget v2, p0, Lcom/android/launcher3/model/h$13;->aev:I

    iget v3, p0, Lcom/android/launcher3/model/h$13;->aev:I

    iget v4, p0, Lcom/android/launcher3/model/h$13;->aew:I

    add-int/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/LauncherModel$b;->a(Ljava/util/List;Z)V

    :cond_0
    return-void
.end method
