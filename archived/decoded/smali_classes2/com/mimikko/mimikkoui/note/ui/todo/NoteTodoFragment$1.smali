.class Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$1;
.super Ljava/lang/Object;
.source "NoteTodoFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->acf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$1;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 132
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$1;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$1;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBI:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Ldef/bau;->title:Ljava/lang/String;

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
