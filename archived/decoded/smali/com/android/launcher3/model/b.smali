.class public abstract Lcom/android/launcher3/model/b;
.super Ljava/lang/Object;
.source "BaseModelUpdateTask.java"

# interfaces
.implements Lcom/android/launcher3/LauncherModel$d;


# static fields
.field private static final TAG:Ljava/lang/String; = "BaseModelUpdateTask"

.field private static final acI:Z = false


# instance fields
.field private Al:Lcom/android/launcher3/LauncherModel;

.field private CG:Lcom/android/launcher3/ad;

.field private acJ:Lcom/android/launcher3/model/c;

.field private acK:Lcom/android/launcher3/b;

.field protected acL:Ljava/util/concurrent/Executor;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/model/b;)Lcom/android/launcher3/LauncherModel;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/android/launcher3/model/b;->Al:Lcom/android/launcher3/LauncherModel;

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/android/launcher3/LauncherModel$a;)V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/android/launcher3/model/b;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel;->le()Lcom/android/launcher3/LauncherModel$b;

    move-result-object v0

    .line 81
    iget-object v1, p0, Lcom/android/launcher3/model/b;->acL:Ljava/util/concurrent/Executor;

    new-instance v2, Lcom/android/launcher3/model/b$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/launcher3/model/b$1;-><init>(Lcom/android/launcher3/model/b;Lcom/android/launcher3/LauncherModel$b;Lcom/android/launcher3/LauncherModel$a;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;Ljava/util/concurrent/Executor;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/android/launcher3/model/b;->CG:Lcom/android/launcher3/ad;

    .line 52
    iput-object p2, p0, Lcom/android/launcher3/model/b;->Al:Lcom/android/launcher3/LauncherModel;

    .line 53
    iput-object p3, p0, Lcom/android/launcher3/model/b;->acJ:Lcom/android/launcher3/model/c;

    .line 54
    iput-object p4, p0, Lcom/android/launcher3/model/b;->acK:Lcom/android/launcher3/b;

    .line 55
    iput-object p5, p0, Lcom/android/launcher3/model/b;->acL:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public abstract a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
.end method

.method public a(Lcom/android/launcher3/model/c;)V
    .locals 1

    .line 110
    iget-object p1, p1, Lcom/android/launcher3/model/c;->ada:Lcom/android/launcher3/util/r;

    invoke-virtual {p1}, Lcom/android/launcher3/util/r;->clone()Lcom/android/launcher3/util/r;

    move-result-object p1

    .line 111
    new-instance v0, Lcom/android/launcher3/model/b$3;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/model/b$3;-><init>(Lcom/android/launcher3/model/b;Lcom/android/launcher3/util/r;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/b;->a(Lcom/android/launcher3/LauncherModel$a;)V

    return-void
.end method

.method public b(Lcom/android/launcher3/model/c;)V
    .locals 1

    .line 120
    iget-object p1, p1, Lcom/android/launcher3/model/c;->adb:Lcom/android/launcher3/model/q;

    .line 121
    invoke-virtual {p1}, Lcom/android/launcher3/model/q;->rH()Lcom/android/launcher3/util/r;

    move-result-object p1

    .line 122
    new-instance v0, Lcom/android/launcher3/model/b$4;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/model/b$4;-><init>(Lcom/android/launcher3/model/b;Lcom/android/launcher3/util/r;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/b;->a(Lcom/android/launcher3/LauncherModel$a;)V

    return-void
.end method

.method public b(Ljava/util/ArrayList;Landroid/os/UserHandle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/bb;",
            ">;",
            "Landroid/os/UserHandle;",
            ")V"
        }
    .end annotation

    .line 99
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 100
    new-instance v0, Lcom/android/launcher3/model/b$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/launcher3/model/b$2;-><init>(Lcom/android/launcher3/model/b;Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/b;->a(Lcom/android/launcher3/LauncherModel$a;)V

    :cond_0
    return-void
.end method

.method public d(Lcom/android/launcher3/util/k;)V
    .locals 1

    .line 131
    invoke-virtual {p0}, Lcom/android/launcher3/model/b;->jz()Lcom/android/launcher3/model/j;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/model/j;->e(Lcom/android/launcher3/util/k;)V

    .line 134
    new-instance v0, Lcom/android/launcher3/model/b$5;

    invoke-direct {v0, p0, p1}, Lcom/android/launcher3/model/b$5;-><init>(Lcom/android/launcher3/model/b;Lcom/android/launcher3/util/k;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/b;->a(Lcom/android/launcher3/LauncherModel$a;)V

    return-void
.end method

.method public jz()Lcom/android/launcher3/model/j;
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/android/launcher3/model/b;->Al:Lcom/android/launcher3/LauncherModel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/LauncherModel;->ak(Z)Lcom/android/launcher3/model/j;

    move-result-object v0

    return-object v0
.end method

.method public final run()V
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/android/launcher3/model/b;->Al:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel;->kX()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 67
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/model/b;->CG:Lcom/android/launcher3/ad;

    iget-object v1, p0, Lcom/android/launcher3/model/b;->acJ:Lcom/android/launcher3/model/c;

    iget-object v2, p0, Lcom/android/launcher3/model/b;->acK:Lcom/android/launcher3/b;

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/launcher3/model/b;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V

    return-void
.end method
