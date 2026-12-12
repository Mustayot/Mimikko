.class public final synthetic Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$uKK_cY-B-1dlMOGt72H6OLCGXQY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

.field private final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$uKK_cY-B-1dlMOGt72H6OLCGXQY;->f$0:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$uKK_cY-B-1dlMOGt72H6OLCGXQY;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$uKK_cY-B-1dlMOGt72H6OLCGXQY;->f$0:Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$uKK_cY-B-1dlMOGt72H6OLCGXQY;->f$1:Landroid/widget/EditText;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->lambda$uKK_cY-B-1dlMOGt72H6OLCGXQY(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
