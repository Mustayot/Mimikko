.class Lcom/android/launcher3/Workspace$a$1;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic MC:Lcom/android/launcher3/Workspace$a;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace$a;)V
    .locals 0

    .line 4423
    iput-object p1, p0, Lcom/android/launcher3/Workspace$a$1;->MC:Lcom/android/launcher3/Workspace$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 2

    .line 4426
    instance-of v0, p2, Lcom/android/launcher3/PendingAppWidgetHostView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/Workspace$a$1;->MC:Lcom/android/launcher3/Workspace$a;

    invoke-static {v0}, Lcom/android/launcher3/Workspace$a;->a(Lcom/android/launcher3/Workspace$a;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4427
    iget-object v0, p0, Lcom/android/launcher3/Workspace$a$1;->MC:Lcom/android/launcher3/Workspace$a;

    iget-object v0, v0, Lcom/android/launcher3/Workspace$a;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, v0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, p2, p1, v1}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Lcom/android/launcher3/aa;Z)Z

    .line 4428
    iget-object p2, p0, Lcom/android/launcher3/Workspace$a$1;->MC:Lcom/android/launcher3/Workspace$a;

    iget-object p2, p2, Lcom/android/launcher3/Workspace$a;->Mc:Lcom/android/launcher3/Workspace;

    iget-object p2, p2, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    check-cast p1, Lcom/android/launcher3/af;

    invoke-virtual {p2, p1}, Lcom/android/launcher3/Launcher;->b(Lcom/android/launcher3/af;)V

    :cond_0
    return v1
.end method
