.class Lcom/android/launcher3/model/b$2;
.super Ljava/lang/Object;
.source "BaseModelUpdateTask.java"

# interfaces
.implements Lcom/android/launcher3/LauncherModel$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/b;->b(Ljava/util/ArrayList;Landroid/os/UserHandle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Bo:Landroid/os/UserHandle;

.field final synthetic acO:Lcom/android/launcher3/model/b;

.field final synthetic acP:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/b;Ljava/util/ArrayList;Landroid/os/UserHandle;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/android/launcher3/model/b$2;->acO:Lcom/android/launcher3/model/b;

    iput-object p2, p0, Lcom/android/launcher3/model/b$2;->acP:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/android/launcher3/model/b$2;->Bo:Landroid/os/UserHandle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lcom/android/launcher3/LauncherModel$b;)V
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/android/launcher3/model/b$2;->acP:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/launcher3/model/b$2;->Bo:Landroid/os/UserHandle;

    invoke-interface {p1, v0, v1}, Lcom/android/launcher3/LauncherModel$b;->a(Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    return-void
.end method
