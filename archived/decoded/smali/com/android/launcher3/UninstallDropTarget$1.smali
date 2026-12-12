.class final Lcom/android/launcher3/UninstallDropTarget$1;
.super Ljava/lang/Object;
.source "UninstallDropTarget.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/UninstallDropTarget;->a(Lcom/android/launcher3/Launcher;ZLandroid/content/ComponentName;Landroid/os/UserHandle;Lcom/android/launcher3/UninstallDropTarget$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic Bo:Landroid/os/UserHandle;

.field final synthetic Jg:Lcom/android/launcher3/Launcher;

.field final synthetic Jh:Landroid/content/ComponentName;

.field final synthetic Ji:Lcom/android/launcher3/UninstallDropTarget$a;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Landroid/content/ComponentName;Landroid/os/UserHandle;Lcom/android/launcher3/UninstallDropTarget$a;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/android/launcher3/UninstallDropTarget$1;->Jg:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/UninstallDropTarget$1;->Jh:Landroid/content/ComponentName;

    iput-object p3, p0, Lcom/android/launcher3/UninstallDropTarget$1;->Bo:Landroid/os/UserHandle;

    iput-object p4, p0, Lcom/android/launcher3/UninstallDropTarget$1;->Ji:Lcom/android/launcher3/UninstallDropTarget$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 158
    iget-object v0, p0, Lcom/android/launcher3/UninstallDropTarget$1;->Jg:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/UninstallDropTarget$1;->Jh:Landroid/content/ComponentName;

    .line 159
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/UninstallDropTarget$1;->Bo:Landroid/os/UserHandle;

    const/16 v3, 0x2000

    invoke-virtual {v0, v1, v3, v2}, Lcom/android/launcher3/compat/i;->getApplicationInfo(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 161
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/UninstallDropTarget$1;->Ji:Lcom/android/launcher3/UninstallDropTarget$a;

    invoke-interface {v1, v0}, Lcom/android/launcher3/UninstallDropTarget$a;->au(Z)V

    return-void
.end method
