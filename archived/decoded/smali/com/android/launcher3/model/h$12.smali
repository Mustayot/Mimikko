.class Lcom/android/launcher3/model/h$12;
.super Ljava/lang/Object;
.source "LoaderResults.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/h;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/concurrent/Executor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aek:Lcom/android/launcher3/model/h;

.field final synthetic aet:Lcom/android/launcher3/aa;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/h;Lcom/android/launcher3/aa;)V
    .locals 0

    .line 321
    iput-object p1, p0, Lcom/android/launcher3/model/h$12;->aek:Lcom/android/launcher3/model/h;

    iput-object p2, p0, Lcom/android/launcher3/model/h$12;->aet:Lcom/android/launcher3/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 324
    iget-object v0, p0, Lcom/android/launcher3/model/h$12;->aek:Lcom/android/launcher3/model/h;

    invoke-static {v0}, Lcom/android/launcher3/model/h;->b(Lcom/android/launcher3/model/h;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherModel$b;

    if-eqz v0, :cond_0

    .line 326
    iget-object v1, p0, Lcom/android/launcher3/model/h$12;->aet:Lcom/android/launcher3/aa;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/LauncherModel$b;->a(Ljava/util/List;Z)V

    :cond_0
    return-void
.end method
