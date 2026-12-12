.class Lcom/android/launcher3/model/h$7;
.super Ljava/lang/Object;
.source "LoaderResults.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/h;->rw()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aek:Lcom/android/launcher3/model/h;

.field final synthetic aeo:Z

.field final synthetic aep:Ljava/util/concurrent/Executor;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/h;ZLjava/util/concurrent/Executor;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/android/launcher3/model/h$7;->aek:Lcom/android/launcher3/model/h;

    iput-boolean p2, p0, Lcom/android/launcher3/model/h$7;->aeo:Z

    iput-object p3, p0, Lcom/android/launcher3/model/h$7;->aep:Ljava/util/concurrent/Executor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/android/launcher3/model/h$7;->aek:Lcom/android/launcher3/model/h;

    invoke-static {v0}, Lcom/android/launcher3/model/h;->b(Lcom/android/launcher3/model/h;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherModel$b;

    if-eqz v0, :cond_1

    .line 182
    iget-boolean v1, p0, Lcom/android/launcher3/model/h$7;->aeo:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/model/h$7;->aep:Ljava/util/concurrent/Executor;

    check-cast v1, Lcom/android/launcher3/util/ah;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0, v1}, Lcom/android/launcher3/LauncherModel$b;->c(Lcom/android/launcher3/util/ah;)V

    :cond_1
    return-void
.end method
