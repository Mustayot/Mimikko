.class Lcom/android/launcher3/Workspace$19;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Mt:Z

.field final synthetic Mu:Ljava/lang/Runnable;

.field final synthetic Mv:Z


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;ZLjava/lang/Runnable;Z)V
    .locals 0

    .line 945
    iput-object p1, p0, Lcom/android/launcher3/Workspace$19;->Mc:Lcom/android/launcher3/Workspace;

    iput-boolean p2, p0, Lcom/android/launcher3/Workspace$19;->Mt:Z

    iput-object p3, p0, Lcom/android/launcher3/Workspace$19;->Mu:Ljava/lang/Runnable;

    iput-boolean p4, p0, Lcom/android/launcher3/Workspace$19;->Mv:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 948
    iget-object v0, p0, Lcom/android/launcher3/Workspace$19;->Mc:Lcom/android/launcher3/Workspace;

    iget-boolean v1, p0, Lcom/android/launcher3/Workspace$19;->Mt:Z

    iget-object v2, p0, Lcom/android/launcher3/Workspace$19;->Mu:Ljava/lang/Runnable;

    iget-boolean v3, p0, Lcom/android/launcher3/Workspace$19;->Mv:Z

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v4, v3}, Lcom/android/launcher3/Workspace;->a(ZLjava/lang/Runnable;IZ)V

    return-void
.end method
