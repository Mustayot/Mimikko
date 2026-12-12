.class Lcom/android/launcher3/ButtonDropTarget$2;
.super Ljava/lang/Object;
.source "ButtonDropTarget.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/ButtonDropTarget;->e(Lcom/android/launcher3/m$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic sf:Lcom/android/launcher3/ButtonDropTarget;

.field final synthetic sg:Lcom/android/launcher3/m$a;


# direct methods
.method constructor <init>(Lcom/android/launcher3/ButtonDropTarget;Lcom/android/launcher3/m$a;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lcom/android/launcher3/ButtonDropTarget$2;->sf:Lcom/android/launcher3/ButtonDropTarget;

    iput-object p2, p0, Lcom/android/launcher3/ButtonDropTarget$2;->sg:Lcom/android/launcher3/m$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 251
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget$2;->sf:Lcom/android/launcher3/ButtonDropTarget;

    iget-object v1, p0, Lcom/android/launcher3/ButtonDropTarget$2;->sg:Lcom/android/launcher3/m$a;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ButtonDropTarget;->f(Lcom/android/launcher3/m$a;)V

    .line 252
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget$2;->sf:Lcom/android/launcher3/ButtonDropTarget;

    iget-object v0, v0, Lcom/android/launcher3/ButtonDropTarget;->rU:Lcom/android/launcher3/DropTargetBar;

    invoke-virtual {v0}, Lcom/android/launcher3/DropTargetBar;->hk()V

    .line 253
    iget-object v0, p0, Lcom/android/launcher3/ButtonDropTarget$2;->sf:Lcom/android/launcher3/ButtonDropTarget;

    iget-object v0, v0, Lcom/android/launcher3/ButtonDropTarget;->pD:Lcom/android/launcher3/Launcher;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/Launcher;->a(ZILjava/lang/Runnable;)V

    return-void
.end method
