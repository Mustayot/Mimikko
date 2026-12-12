.class Lcom/android/launcher3/model/h$9;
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

.field final synthetic aep:Ljava/util/concurrent/Executor;

.field final synthetic aeq:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/h;ILjava/util/concurrent/Executor;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/android/launcher3/model/h$9;->aek:Lcom/android/launcher3/model/h;

    iput p2, p0, Lcom/android/launcher3/model/h$9;->aeq:I

    iput-object p3, p0, Lcom/android/launcher3/model/h$9;->aep:Ljava/util/concurrent/Executor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 208
    iget-object v0, p0, Lcom/android/launcher3/model/h$9;->aek:Lcom/android/launcher3/model/h;

    invoke-static {v0}, Lcom/android/launcher3/model/h;->b(Lcom/android/launcher3/model/h;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherModel$b;

    if-eqz v0, :cond_1

    .line 213
    iget v1, p0, Lcom/android/launcher3/model/h$9;->aeq:I

    const/16 v2, -0x3e9

    if-eq v1, v2, :cond_0

    .line 214
    iget v1, p0, Lcom/android/launcher3/model/h$9;->aeq:I

    invoke-interface {v0, v1}, Lcom/android/launcher3/LauncherModel$b;->aa(I)V

    .line 216
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/model/h$9;->aep:Ljava/util/concurrent/Executor;

    check-cast v1, Lcom/android/launcher3/util/ah;

    invoke-interface {v0, v1}, Lcom/android/launcher3/LauncherModel$b;->a(Lcom/android/launcher3/util/ah;)V

    :cond_1
    return-void
.end method
