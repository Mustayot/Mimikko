.class Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;
.super Ljava/lang/Object;
.source "NoteListFragment.java"

# interfaces
.implements Ldef/bba$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->acf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

.field final synthetic cAm:I


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;I)V
    .locals 0

    .line 168
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAm:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public mf(I)V
    .locals 4

    .line 171
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    .line 172
    invoke-static {v1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v2

    const/4 v3, 0x0

    .line 171
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    return-void
.end method

.method public mg(I)V
    .locals 4

    .line 177
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAD:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    .line 178
    invoke-static {v2}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getPaddingRight()I

    move-result v2

    iget v3, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;->cAm:I

    .line 177
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    return-void
.end method
