.class Lcom/android/launcher3/Workspace$23;
.super Lcom/android/launcher3/accessibility/a;
.source "Workspace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/CellLayout$a;Lcom/android/launcher3/dragndrop/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mc:Lcom/android/launcher3/Workspace;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Landroid/view/ViewGroup;I)V
    .locals 0

    .line 2350
    iput-object p1, p0, Lcom/android/launcher3/Workspace$23;->Mc:Lcom/android/launcher3/Workspace;

    invoke-direct {p0, p2, p3}, Lcom/android/launcher3/accessibility/a;-><init>(Landroid/view/ViewGroup;I)V

    return-void
.end method


# virtual methods
.method protected aC(Z)V
    .locals 1

    .line 2353
    invoke-super {p0, p1}, Lcom/android/launcher3/accessibility/a;->aC(Z)V

    .line 2354
    iget-object v0, p0, Lcom/android/launcher3/Workspace$23;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, v0, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->ju()Lcom/android/launcher3/Hotseat;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Hotseat;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/Workspace$23;->c(Lcom/android/launcher3/CellLayout;Z)V

    .line 2358
    iget-object v0, p0, Lcom/android/launcher3/Workspace$23;->Mc:Lcom/android/launcher3/Workspace;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/Workspace$23;->Mc:Lcom/android/launcher3/Workspace;

    iget-object p1, p1, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    :goto_0
    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
