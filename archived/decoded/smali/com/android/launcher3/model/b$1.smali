.class Lcom/android/launcher3/model/b$1;
.super Ljava/lang/Object;
.source "BaseModelUpdateTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/b;->a(Lcom/android/launcher3/LauncherModel$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic acM:Lcom/android/launcher3/LauncherModel$b;

.field final synthetic acN:Lcom/android/launcher3/LauncherModel$a;

.field final synthetic acO:Lcom/android/launcher3/model/b;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/b;Lcom/android/launcher3/LauncherModel$b;Lcom/android/launcher3/LauncherModel$a;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/android/launcher3/model/b$1;->acO:Lcom/android/launcher3/model/b;

    iput-object p2, p0, Lcom/android/launcher3/model/b$1;->acM:Lcom/android/launcher3/LauncherModel$b;

    iput-object p3, p0, Lcom/android/launcher3/model/b$1;->acN:Lcom/android/launcher3/LauncherModel$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/android/launcher3/model/b$1;->acO:Lcom/android/launcher3/model/b;

    invoke-static {v0}, Lcom/android/launcher3/model/b;->a(Lcom/android/launcher3/model/b;)Lcom/android/launcher3/LauncherModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel;->le()Lcom/android/launcher3/LauncherModel$b;

    move-result-object v0

    .line 84
    iget-object v1, p0, Lcom/android/launcher3/model/b$1;->acM:Lcom/android/launcher3/LauncherModel$b;

    if-ne v1, v0, :cond_0

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/android/launcher3/model/b$1;->acN:Lcom/android/launcher3/LauncherModel$a;

    iget-object v1, p0, Lcom/android/launcher3/model/b$1;->acM:Lcom/android/launcher3/LauncherModel$b;

    invoke-interface {v0, v1}, Lcom/android/launcher3/LauncherModel$a;->execute(Lcom/android/launcher3/LauncherModel$b;)V

    :cond_0
    return-void
.end method
