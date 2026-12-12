.class Lcom/android/launcher3/LauncherModel$1;
.super Ljava/lang/Object;
.source "LauncherModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/LauncherModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic CQ:Lcom/android/launcher3/LauncherModel;


# direct methods
.method constructor <init>(Lcom/android/launcher3/LauncherModel;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/android/launcher3/LauncherModel$1;->CQ:Lcom/android/launcher3/LauncherModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$1;->CQ:Lcom/android/launcher3/LauncherModel;

    invoke-static {v0}, Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/LauncherModel;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 143
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$1;->CQ:Lcom/android/launcher3/LauncherModel;

    iget-object v0, v0, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    .line 144
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/shortcuts/a;->so()Z

    move-result v0

    .line 145
    sget-object v1, Lcom/android/launcher3/LauncherModel;->CO:Lcom/android/launcher3/model/c;

    iget-boolean v1, v1, Lcom/android/launcher3/model/c;->acZ:Z

    if-eq v0, v1, :cond_0

    .line 146
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$1;->CQ:Lcom/android/launcher3/LauncherModel;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherModel;->la()V

    :cond_0
    return-void
.end method
