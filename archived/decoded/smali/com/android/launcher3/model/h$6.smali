.class Lcom/android/launcher3/model/h$6;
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

.field final synthetic aen:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/h;Ljava/util/ArrayList;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/android/launcher3/model/h$6;->aek:Lcom/android/launcher3/model/h;

    iput-object p2, p0, Lcom/android/launcher3/model/h$6;->aen:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/android/launcher3/model/h$6;->aek:Lcom/android/launcher3/model/h;

    invoke-static {v0}, Lcom/android/launcher3/model/h;->b(Lcom/android/launcher3/model/h;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherModel$b;

    if-eqz v0, :cond_0

    .line 156
    iget-object v1, p0, Lcom/android/launcher3/model/h$6;->aen:Ljava/util/ArrayList;

    invoke-interface {v0, v1}, Lcom/android/launcher3/LauncherModel$b;->b(Ljava/util/ArrayList;)V

    :cond_0
    return-void
.end method
