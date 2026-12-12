.class Lcom/android/launcher3/Workspace$b;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/aq;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/Workspace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final ME:Lcom/android/launcher3/CellLayout;

.field final MF:Lcom/android/launcher3/folder/f;

.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final tN:I

.field final tO:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/CellLayout;II)V
    .locals 1

    .line 3324
    iput-object p1, p0, Lcom/android/launcher3/Workspace$b;->Mc:Lcom/android/launcher3/Workspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3322
    new-instance v0, Lcom/android/launcher3/folder/f;

    invoke-direct {v0}, Lcom/android/launcher3/folder/f;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/Workspace$b;->MF:Lcom/android/launcher3/folder/f;

    .line 3325
    iput-object p2, p0, Lcom/android/launcher3/Workspace$b;->ME:Lcom/android/launcher3/CellLayout;

    .line 3326
    iput p3, p0, Lcom/android/launcher3/Workspace$b;->tN:I

    .line 3327
    iput p4, p0, Lcom/android/launcher3/Workspace$b;->tO:I

    .line 3329
    invoke-virtual {p2, p3, p4}, Lcom/android/launcher3/CellLayout;->i(II)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/BubbleTextView;

    .line 3330
    iget-object p3, p0, Lcom/android/launcher3/Workspace$b;->MF:Lcom/android/launcher3/folder/f;

    iget-object p1, p1, Lcom/android/launcher3/Workspace;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/BubbleTextView;->getMeasuredWidth()I

    move-result p4

    invoke-virtual {p2}, Lcom/android/launcher3/BubbleTextView;->getPaddingTop()I

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p3, p1, v0, p4, p2}, Lcom/android/launcher3/folder/f;->a(Lcom/android/launcher3/Launcher;Landroid/view/View;II)V

    .line 3333
    iget-object p1, p0, Lcom/android/launcher3/Workspace$b;->MF:Lcom/android/launcher3/folder/f;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/android/launcher3/folder/f;->aaO:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/a;)V
    .locals 3

    .line 3337
    iget-object p1, p0, Lcom/android/launcher3/Workspace$b;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, p0, Lcom/android/launcher3/Workspace$b;->MF:Lcom/android/launcher3/folder/f;

    invoke-static {p1, v0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/Workspace;Lcom/android/launcher3/folder/f;)Lcom/android/launcher3/folder/f;

    .line 3338
    iget-object p1, p0, Lcom/android/launcher3/Workspace$b;->Mc:Lcom/android/launcher3/Workspace;

    invoke-static {p1}, Lcom/android/launcher3/Workspace;->b(Lcom/android/launcher3/Workspace;)Lcom/android/launcher3/folder/f;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/Workspace$b;->ME:Lcom/android/launcher3/CellLayout;

    iget v1, p0, Lcom/android/launcher3/Workspace$b;->tN:I

    iget v2, p0, Lcom/android/launcher3/Workspace$b;->tO:I

    invoke-virtual {p1, v0, v1, v2}, Lcom/android/launcher3/folder/f;->b(Lcom/android/launcher3/CellLayout;II)V

    .line 3339
    iget-object p1, p0, Lcom/android/launcher3/Workspace$b;->ME:Lcom/android/launcher3/CellLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->hA()V

    .line 3340
    iget-object p1, p0, Lcom/android/launcher3/Workspace$b;->Mc:Lcom/android/launcher3/Workspace;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Workspace;->setDragMode(I)V

    return-void
.end method
