.class public Lcom/android/launcher3/testing/LauncherExtension$a;
.super Ljava/lang/Object;
.source "LauncherExtension.java"

# interfaces
.implements Lcom/android/launcher3/ag;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/testing/LauncherExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field KF:Lcom/android/launcher3/Launcher$a;

.field final synthetic ajx:Lcom/android/launcher3/testing/LauncherExtension;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/testing/LauncherExtension;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/android/launcher3/testing/LauncherExtension$a;->ajx:Lcom/android/launcher3/testing/LauncherExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    new-instance p1, Lcom/android/launcher3/testing/LauncherExtension$a$1;

    invoke-direct {p1, p0}, Lcom/android/launcher3/testing/LauncherExtension$a$1;-><init>(Lcom/android/launcher3/testing/LauncherExtension$a;)V

    iput-object p1, p0, Lcom/android/launcher3/testing/LauncherExtension$a;->KF:Lcom/android/launcher3/Launcher$a;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;ZLandroid/os/Bundle;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public aj(Z)V
    .locals 0

    return-void
.end method

.method public d(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/e;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public jH()V
    .locals 0

    return-void
.end method

.method public jJ()V
    .locals 0

    return-void
.end method

.method public jK()V
    .locals 0

    return-void
.end method

.method public jb()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public jc()V
    .locals 4

    .line 175
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/android/launcher3/testing/LauncherExtension$a;->ajx:Lcom/android/launcher3/testing/LauncherExtension;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v1, -0x777778

    .line 176
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 177
    iget-object v1, p0, Lcom/android/launcher3/testing/LauncherExtension$a;->ajx:Lcom/android/launcher3/testing/LauncherExtension;

    iget-object v2, p0, Lcom/android/launcher3/testing/LauncherExtension$a;->KF:Lcom/android/launcher3/Launcher$a;

    const-string v3, ""

    invoke-virtual {v1, v0, v2, v3}, Lcom/android/launcher3/testing/LauncherExtension;->a(Landroid/view/View;Lcom/android/launcher3/Launcher$a;Ljava/lang/String;)V

    return-void
.end method

.method public jh()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public kO()V
    .locals 0

    return-void
.end method

.method public kP()V
    .locals 0

    return-void
.end method

.method public kQ()V
    .locals 0

    return-void
.end method

.method public kR()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public kS()V
    .locals 0

    return-void
.end method

.method public kT()Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public kU()Landroid/os/Bundle;
    .locals 1

    .line 187
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    return-object v0
.end method

.method public kV()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public kW()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/launcher3/util/c<",
            "Lcom/android/launcher3/e;",
            ">;>;"
        }
    .end annotation

    .line 203
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public kd()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 0

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 0

    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onPause()V
    .locals 0

    return-void
.end method

.method public onPostCreate(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 0

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public onStop()V
    .locals 0

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 0

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    return-void
.end method
