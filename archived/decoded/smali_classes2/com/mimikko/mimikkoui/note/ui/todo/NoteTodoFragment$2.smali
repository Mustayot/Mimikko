.class Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;
.super Ljava/lang/Object;
.source "NoteTodoFragment.java"

# interfaces
.implements Ldef/bba$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->apz()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cAm:I

.field final synthetic cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;I)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cAm:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public mf(I)V
    .locals 4

    .line 185
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBG:Landroid/view/View;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBG:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBG:Landroid/view/View;

    .line 186
    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object v2, v2, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBG:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    const/4 v3, 0x0

    .line 185
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public mg(I)V
    .locals 4

    .line 191
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBG:Landroid/view/View;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBG:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBG:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object v2, v2, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBG:Landroid/view/View;

    .line 192
    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    iget v3, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;->cAm:I

    .line 191
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method
