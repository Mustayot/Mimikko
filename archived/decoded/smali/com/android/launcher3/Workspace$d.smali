.class Lcom/android/launcher3/Workspace$d;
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
    name = "d"
.end annotation


# instance fields
.field final MG:[F

.field final MH:Lcom/android/launcher3/m$a;

.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field final spanX:I

.field final spanY:I

.field final tY:Landroid/view/View;

.field final zf:I

.field final zg:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Workspace;[FIIIILcom/android/launcher3/m$a;Landroid/view/View;)V
    .locals 0

    .line 3351
    iput-object p1, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3352
    iput-object p2, p0, Lcom/android/launcher3/Workspace$d;->MG:[F

    .line 3353
    iput p3, p0, Lcom/android/launcher3/Workspace$d;->zf:I

    .line 3354
    iput p4, p0, Lcom/android/launcher3/Workspace$d;->zg:I

    .line 3355
    iput p5, p0, Lcom/android/launcher3/Workspace$d;->spanX:I

    .line 3356
    iput p6, p0, Lcom/android/launcher3/Workspace$d;->spanY:I

    .line 3357
    iput-object p8, p0, Lcom/android/launcher3/Workspace$d;->tY:Landroid/view/View;

    .line 3358
    iput-object p7, p0, Lcom/android/launcher3/Workspace$d;->MH:Lcom/android/launcher3/m$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/a;)V
    .locals 14

    const/4 p1, 0x2

    .line 3362
    new-array p1, p1, [I

    .line 3363
    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v2, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v2, v2, Lcom/android/launcher3/Workspace;->KO:[F

    const/4 v11, 0x0

    aget v2, v2, v11

    float-to-int v2, v2

    iget-object v3, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v3, v3, Lcom/android/launcher3/Workspace;->KO:[F

    const/4 v12, 0x1

    aget v3, v3, v12

    float-to-int v3, v3

    iget v4, p0, Lcom/android/launcher3/Workspace$d;->zf:I

    iget v5, p0, Lcom/android/launcher3/Workspace$d;->zg:I

    iget-object v6, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v6, v6, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v7, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v7, v7, Lcom/android/launcher3/Workspace;->KC:[I

    invoke-virtual/range {v1 .. v7}, Lcom/android/launcher3/Workspace;->a(IIIILcom/android/launcher3/CellLayout;[I)[I

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/Workspace;->KC:[I

    .line 3366
    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v1, v1, Lcom/android/launcher3/Workspace;->KC:[I

    aget v1, v1, v11

    iput v1, v0, Lcom/android/launcher3/Workspace;->LG:I

    .line 3367
    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v1, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v1, v1, Lcom/android/launcher3/Workspace;->KC:[I

    aget v1, v1, v12

    iput v1, v0, Lcom/android/launcher3/Workspace;->LH:I

    .line 3369
    iget-object v13, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, v0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v1, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v1, v1, Lcom/android/launcher3/Workspace;->KO:[F

    aget v1, v1, v11

    float-to-int v1, v1

    iget-object v2, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v2, v2, Lcom/android/launcher3/Workspace;->KO:[F

    aget v2, v2, v12

    float-to-int v2, v2

    iget v3, p0, Lcom/android/launcher3/Workspace$d;->zf:I

    iget v4, p0, Lcom/android/launcher3/Workspace$d;->zg:I

    iget v5, p0, Lcom/android/launcher3/Workspace$d;->spanX:I

    iget v6, p0, Lcom/android/launcher3/Workspace$d;->spanY:I

    iget-object v7, p0, Lcom/android/launcher3/Workspace$d;->tY:Landroid/view/View;

    iget-object v8, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v8, v8, Lcom/android/launcher3/Workspace;->KC:[I

    const/4 v10, 0x1

    move-object v9, p1

    invoke-virtual/range {v0 .. v10}, Lcom/android/launcher3/CellLayout;->a(IIIIIILandroid/view/View;[I[II)[I

    move-result-object v0

    iput-object v0, v13, Lcom/android/launcher3/Workspace;->KC:[I

    .line 3373
    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, v0, Lcom/android/launcher3/Workspace;->KC:[I

    aget v0, v0, v11

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, v0, Lcom/android/launcher3/Workspace;->KC:[I

    aget v0, v0, v12

    if-gez v0, :cond_0

    goto :goto_0

    .line 3376
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->setDragMode(I)V

    goto :goto_1

    .line 3374
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, v0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->hE()V

    .line 3379
    :goto_1
    aget v0, p1, v11

    iget v1, p0, Lcom/android/launcher3/Workspace$d;->spanX:I

    if-ne v0, v1, :cond_3

    aget v0, p1, v12

    iget v1, p0, Lcom/android/launcher3/Workspace$d;->spanY:I

    if-eq v0, v1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v9, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v9, 0x1

    .line 3380
    :goto_3
    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v2, v0, Lcom/android/launcher3/Workspace;->KJ:Lcom/android/launcher3/CellLayout;

    iget-object v3, p0, Lcom/android/launcher3/Workspace$d;->tY:Landroid/view/View;

    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v4, v0, Lcom/android/launcher3/Workspace;->Lc:Lcom/android/launcher3/graphics/DragPreviewProvider;

    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, v0, Lcom/android/launcher3/Workspace;->KC:[I

    aget v5, v0, v11

    iget-object v0, p0, Lcom/android/launcher3/Workspace$d;->Mc:Lcom/android/launcher3/Workspace;

    iget-object v0, v0, Lcom/android/launcher3/Workspace;->KC:[I

    aget v6, v0, v12

    aget v7, p1, v11

    aget v8, p1, v12

    iget-object v10, p0, Lcom/android/launcher3/Workspace$d;->MH:Lcom/android/launcher3/m$a;

    invoke-virtual/range {v2 .. v10}, Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;Lcom/android/launcher3/graphics/DragPreviewProvider;IIIIZLcom/android/launcher3/m$a;)V

    return-void
.end method
