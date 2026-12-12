.class Lcom/android/launcher3/Workspace$15;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/Workspace$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->c(Ljava/util/Set;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final synthetic Mq:Ljava/util/HashSet;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Ljava/util/HashSet;)V
    .locals 0

    .line 4185
    iput-object p1, p0, Lcom/android/launcher3/Workspace$15;->Mc:Lcom/android/launcher3/Workspace;

    iput-object p2, p0, Lcom/android/launcher3/Workspace$15;->Mq:Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(Lcom/android/launcher3/aa;Landroid/view/View;)Z
    .locals 3

    .line 4188
    instance-of v0, p1, Lcom/android/launcher3/q;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Workspace$15;->Mq:Ljava/util/HashSet;

    iget-wide v1, p1, Lcom/android/launcher3/aa;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    instance-of v0, p2, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v0, :cond_1

    .line 4190
    new-instance v0, Ldef/gu;

    invoke-direct {v0}, Ldef/gu;-><init>()V

    .line 4191
    check-cast p1, Lcom/android/launcher3/q;

    iget-object p1, p1, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/bb;

    .line 4192
    iget-object v2, p0, Lcom/android/launcher3/Workspace$15;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v2, v2, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jf()Lcom/android/launcher3/popup/a;

    move-result-object v2

    .line 4193
    invoke-virtual {v2, v1}, Lcom/android/launcher3/popup/a;->p(Lcom/android/launcher3/aa;)Ldef/gs;

    move-result-object v1

    .line 4192
    invoke-virtual {v0, v1}, Ldef/gu;->b(Ldef/gs;)V

    goto :goto_0

    .line 4195
    :cond_0
    check-cast p2, Lcom/android/launcher3/folder/FolderIcon;

    invoke-virtual {p2, v0}, Lcom/android/launcher3/folder/FolderIcon;->setBadgeInfo(Ldef/gu;)V

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
