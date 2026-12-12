.class Ldef/bba$1;
.super Ljava/lang/Object;
.source "SoftKeyBoardListener.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bba;-><init>(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cBX:Ldef/bba;


# direct methods
.method constructor <init>(Ldef/bba;)V
    .locals 0

    .line 22
    iput-object p1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 3

    .line 26
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 27
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    invoke-static {v1}, Ldef/bba;->a(Ldef/bba;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 29
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 30
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    iget v1, v1, Ldef/bba;->cBV:I

    if-nez v1, :cond_0

    .line 31
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    iput v0, v1, Ldef/bba;->cBV:I

    return-void

    .line 36
    :cond_0
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    iget v1, v1, Ldef/bba;->cBV:I

    if-ne v1, v0, :cond_1

    return-void

    .line 41
    :cond_1
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    iget v1, v1, Ldef/bba;->cBV:I

    sub-int/2addr v1, v0

    const/16 v2, 0xc8

    if-le v1, v2, :cond_3

    .line 42
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    invoke-static {v1}, Ldef/bba;->b(Ldef/bba;)Ldef/bba$a;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 43
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    invoke-static {v1}, Ldef/bba;->b(Ldef/bba;)Ldef/bba$a;

    move-result-object v1

    iget-object v2, p0, Ldef/bba$1;->cBX:Ldef/bba;

    iget v2, v2, Ldef/bba;->cBV:I

    sub-int/2addr v2, v0

    invoke-interface {v1, v2}, Ldef/bba$a;->mf(I)V

    .line 45
    :cond_2
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    iput v0, v1, Ldef/bba;->cBV:I

    return-void

    .line 50
    :cond_3
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    iget v1, v1, Ldef/bba;->cBV:I

    sub-int v1, v0, v1

    if-le v1, v2, :cond_5

    .line 51
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    invoke-static {v1}, Ldef/bba;->b(Ldef/bba;)Ldef/bba$a;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 52
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    invoke-static {v1}, Ldef/bba;->b(Ldef/bba;)Ldef/bba$a;

    move-result-object v1

    iget-object v2, p0, Ldef/bba$1;->cBX:Ldef/bba;

    iget v2, v2, Ldef/bba;->cBV:I

    sub-int v2, v0, v2

    invoke-interface {v1, v2}, Ldef/bba$a;->mg(I)V

    .line 54
    :cond_4
    iget-object v1, p0, Ldef/bba$1;->cBX:Ldef/bba;

    iput v0, v1, Ldef/bba;->cBV:I

    return-void

    :cond_5
    return-void
.end method
