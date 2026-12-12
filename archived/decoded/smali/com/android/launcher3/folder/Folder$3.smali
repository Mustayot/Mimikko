.class Lcom/android/launcher3/folder/Folder$3;
.super Ljava/lang/Object;
.source "Folder.java"

# interfaces
.implements Lcom/android/launcher3/aq;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/Folder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Za:Lcom/android/launcher3/folder/Folder;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;)V
    .locals 0

    .line 967
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$3;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/a;)V
    .locals 2

    const-string p1, "Launcher.Folder"

    .line 969
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAlarm....enterSpringLoadedDragMode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/folder/Folder$3;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v1, v1, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jQ()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 970
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$3;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object p1, p1, Lcom/android/launcher3/folder/Folder;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jP()V

    .line 971
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$3;->Za:Lcom/android/launcher3/folder/Folder;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/launcher3/folder/Folder;->c(Lcom/android/launcher3/folder/Folder;Z)Z

    .line 972
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$3;->Za:Lcom/android/launcher3/folder/Folder;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/Folder;->qd()V

    .line 973
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$3;->Za:Lcom/android/launcher3/folder/Folder;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/folder/Folder;->c(Lcom/android/launcher3/folder/Folder;Z)Z

    return-void
.end method
