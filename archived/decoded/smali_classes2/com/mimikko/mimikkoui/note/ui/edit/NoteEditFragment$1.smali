.class Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;
.super Ljava/lang/Object;
.source "NoteEditFragment.java"

# interfaces
.implements Ldef/bba$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->acf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cAm:I

.field final synthetic cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;I)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAm:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public mf(I)V
    .locals 4

    .line 177
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    .line 178
    invoke-static {v1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v2

    const/4 v3, 0x0

    .line 177
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    return-void
.end method

.method public mg(I)V
    .locals 4

    .line 183
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    .line 184
    invoke-static {v2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v2

    iget v3, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$1;->cAm:I

    .line 183
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    return-void
.end method
