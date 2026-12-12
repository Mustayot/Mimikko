.class Lcom/android/launcher3/Launcher$8;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->onNewIntent(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic AR:Ljava/lang/String;

.field final synthetic AU:Z


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Ljava/lang/String;Z)V
    .locals 0

    .line 1954
    iput-object p1, p0, Lcom/android/launcher3/Launcher$8;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$8;->AR:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/android/launcher3/Launcher$8;->AU:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1957
    iget-object v0, p0, Lcom/android/launcher3/Launcher$8;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    if-eqz v0, :cond_2

    .line 1958
    iget-object v0, p0, Lcom/android/launcher3/Launcher$8;->AR:Ljava/lang/String;

    const-string v1, "home_page"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1959
    iget-object v0, p0, Lcom/android/launcher3/Launcher$8;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-boolean v1, p0, Lcom/android/launcher3/Launcher$8;->AU:Z

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->az(Z)V

    goto :goto_0

    .line 1960
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Launcher$8;->AR:Ljava/lang/String;

    const-string v1, "service_page"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1961
    iget-object v0, p0, Lcom/android/launcher3/Launcher$8;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-boolean v1, p0, Lcom/android/launcher3/Launcher$8;->AU:Z

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->aA(Z)V

    goto :goto_0

    .line 1962
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/Launcher$8;->AR:Ljava/lang/String;

    const-string v1, "servant_page"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1963
    iget-object v0, p0, Lcom/android/launcher3/Launcher$8;->AK:Lcom/android/launcher3/Launcher;

    iget-object v0, v0, Lcom/android/launcher3/Launcher;->zQ:Lcom/android/launcher3/Workspace;

    iget-boolean v1, p0, Lcom/android/launcher3/Launcher$8;->AU:Z

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->aB(Z)V

    :cond_2
    :goto_0
    return-void
.end method
