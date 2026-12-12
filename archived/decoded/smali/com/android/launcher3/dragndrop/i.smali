.class public Lcom/android/launcher3/dragndrop/i;
.super Ljava/lang/Object;
.source "SpringLoadedDragController.java"

# interfaces
.implements Lcom/android/launcher3/aq;


# instance fields
.field final WT:J

.field final WU:J

.field WV:Lcom/android/launcher3/a;

.field private WW:Lcom/android/launcher3/CellLayout;

.field private pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 27
    iput-wide v0, p0, Lcom/android/launcher3/dragndrop/i;->WT:J

    const-wide/16 v0, 0x3b6

    .line 28
    iput-wide v0, p0, Lcom/android/launcher3/dragndrop/i;->WU:J

    .line 37
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/i;->pD:Lcom/android/launcher3/Launcher;

    .line 38
    new-instance p1, Lcom/android/launcher3/a;

    invoke-direct {p1}, Lcom/android/launcher3/a;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/i;->WV:Lcom/android/launcher3/a;

    .line 39
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/i;->WV:Lcom/android/launcher3/a;

    invoke-virtual {p1, p0}, Lcom/android/launcher3/a;->a(Lcom/android/launcher3/aq;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/a;)V
    .locals 2

    .line 56
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/i;->WW:Lcom/android/launcher3/CellLayout;

    if-eqz p1, :cond_0

    .line 58
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/i;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p1

    .line 59
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/i;->WW:Lcom/android/launcher3/CellLayout;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Workspace;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 60
    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->getCurrentPage()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 61
    invoke-virtual {p1, v0}, Lcom/android/launcher3/Workspace;->ar(I)V

    goto :goto_0

    .line 64
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/i;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/b;->pk()V

    :cond_1
    :goto_0
    return-void
.end method

.method public cancel()V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/i;->WV:Lcom/android/launcher3/a;

    invoke-virtual {v0}, Lcom/android/launcher3/a;->gF()V

    return-void
.end method

.method public f(Lcom/android/launcher3/CellLayout;)V
    .locals 3

    .line 48
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/i;->WV:Lcom/android/launcher3/a;

    invoke-virtual {v0}, Lcom/android/launcher3/a;->gF()V

    .line 49
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/i;->WV:Lcom/android/launcher3/a;

    if-nez p1, :cond_0

    const-wide/16 v1, 0x3b6

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x1f4

    :goto_0
    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/a;->o(J)V

    .line 51
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/i;->WW:Lcom/android/launcher3/CellLayout;

    return-void
.end method
