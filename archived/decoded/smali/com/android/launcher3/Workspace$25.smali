.class Lcom/android/launcher3/Workspace$25;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->e(Lcom/android/launcher3/m$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;)V
    .locals 0

    .line 2835
    iput-object p1, p0, Lcom/android/launcher3/Workspace$25;->Mc:Lcom/android/launcher3/Workspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2838
    iget-object v0, p0, Lcom/android/launcher3/Workspace$25;->Mc:Lcom/android/launcher3/Workspace;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/launcher3/Workspace;->KZ:Z

    .line 2839
    iget-object v0, p0, Lcom/android/launcher3/Workspace$25;->Mc:Lcom/android/launcher3/Workspace;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->av(Z)V

    return-void
.end method
