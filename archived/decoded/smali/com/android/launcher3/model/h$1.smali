.class Lcom/android/launcher3/model/h$1;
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


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/h;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/android/launcher3/model/h$1;->aek:Lcom/android/launcher3/model/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/android/launcher3/model/h$1;->aek:Lcom/android/launcher3/model/h;

    invoke-static {v0}, Lcom/android/launcher3/model/h;->b(Lcom/android/launcher3/model/h;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/LauncherModel$b;

    if-eqz v0, :cond_0

    .line 143
    invoke-interface {v0}, Lcom/android/launcher3/LauncherModel$b;->jX()V

    .line 144
    invoke-interface {v0}, Lcom/android/launcher3/LauncherModel$b;->jY()V

    :cond_0
    return-void
.end method
