.class public Lcom/android/launcher3/allapps/search/a;
.super Ljava/lang/Object;
.source "AllAppsSearchBarController.java"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Lcom/android/launcher3/ExtendedEditText$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/allapps/search/a$a;
    }
.end annotation


# instance fields
.field protected QA:Lcom/android/launcher3/ExtendedEditText;

.field protected QB:Lcom/android/launcher3/allapps/search/d;

.field protected QC:Landroid/view/inputmethod/InputMethodManager;

.field protected Qz:Lcom/android/launcher3/allapps/search/a$a;

.field protected mQuery:Ljava/lang/String;

.field protected pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/android/launcher3/allapps/search/d;Lcom/android/launcher3/ExtendedEditText;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/allapps/search/a$a;)V
    .locals 0

    .line 64
    iput-object p4, p0, Lcom/android/launcher3/allapps/search/a;->Qz:Lcom/android/launcher3/allapps/search/a$a;

    .line 65
    iput-object p3, p0, Lcom/android/launcher3/allapps/search/a;->pD:Lcom/android/launcher3/Launcher;

    .line 67
    iput-object p2, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    .line 68
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {p2, p0}, Lcom/android/launcher3/ExtendedEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 69
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {p2, p0}, Lcom/android/launcher3/ExtendedEditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 70
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {p2, p0}, Lcom/android/launcher3/ExtendedEditText;->setOnBackKeyListener(Lcom/android/launcher3/ExtendedEditText$a;)V

    .line 72
    iget-object p2, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    .line 73
    invoke-virtual {p2}, Lcom/android/launcher3/ExtendedEditText;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "input_method"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/inputmethod/InputMethodManager;

    iput-object p2, p0, Lcom/android/launcher3/allapps/search/a;->QC:Landroid/view/inputmethod/InputMethodManager;

    .line 75
    iput-object p1, p0, Lcom/android/launcher3/allapps/search/a;->QB:Lcom/android/launcher3/allapps/search/d;

    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 90
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/search/a;->mQuery:Ljava/lang/String;

    .line 91
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/a;->mQuery:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 92
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/a;->QB:Lcom/android/launcher3/allapps/search/d;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/android/launcher3/allapps/search/d;->aG(Z)V

    .line 93
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/a;->Qz:Lcom/android/launcher3/allapps/search/a$a;

    invoke-interface {p1}, Lcom/android/launcher3/allapps/search/a$a;->oy()V

    goto :goto_0

    .line 95
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/a;->QB:Lcom/android/launcher3/allapps/search/d;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/android/launcher3/allapps/search/d;->aG(Z)V

    .line 96
    iget-object p1, p0, Lcom/android/launcher3/allapps/search/a;->QB:Lcom/android/launcher3/allapps/search/d;

    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->mQuery:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/launcher3/allapps/search/a;->Qz:Lcom/android/launcher3/allapps/search/a$a;

    invoke-interface {p1, v0, v1}, Lcom/android/launcher3/allapps/search/d;->a(Ljava/lang/String;Lcom/android/launcher3/allapps/search/a$a;)V

    :goto_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public iv()Z
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/search/a;->reset()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 p3, 0x0

    const/4 v0, 0x3

    if-eq p2, v0, :cond_0

    return p3

    .line 117
    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    .line 118
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return p3

    .line 121
    :cond_1
    iget-object p3, p0, Lcom/android/launcher3/allapps/search/a;->pD:Lcom/android/launcher3/Launcher;

    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->pD:Lcom/android/launcher3/Launcher;

    .line 122
    invoke-static {v0, p2}, Lcom/android/launcher3/util/t;->q(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const/4 v0, 0x0

    .line 121
    invoke-virtual {p3, p1, p2, v0}, Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Landroid/content/Intent;Lcom/android/launcher3/aa;)Z

    move-result p1

    return p1
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public ot()V
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->mQuery:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->QB:Lcom/android/launcher3/allapps/search/d;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/launcher3/allapps/search/d;->aG(Z)V

    .line 106
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->QB:Lcom/android/launcher3/allapps/search/d;

    iget-object v1, p0, Lcom/android/launcher3/allapps/search/a;->mQuery:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/launcher3/allapps/search/a;->Qz:Lcom/android/launcher3/allapps/search/a$a;

    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/allapps/search/d;->a(Ljava/lang/String;Lcom/android/launcher3/allapps/search/a$a;)V

    return-void
.end method

.method protected ou()V
    .locals 3

    .line 148
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->QC:Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v1}, Lcom/android/launcher3/ExtendedEditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method protected ov()V
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->focusSearch(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 154
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method public ow()V
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->is()V

    return-void
.end method

.method public ox()Z
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0}, Lcom/android/launcher3/ExtendedEditText;->isFocused()Z

    move-result v0

    return v0
.end method

.method public reset()V
    .locals 2

    .line 140
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/search/a;->ov()V

    .line 141
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->Qz:Lcom/android/launcher3/allapps/search/a$a;

    invoke-interface {v0}, Lcom/android/launcher3/allapps/search/a$a;->oy()V

    .line 142
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 143
    iput-object v0, p0, Lcom/android/launcher3/allapps/search/a;->mQuery:Ljava/lang/String;

    .line 144
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/search/a;->ou()V

    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/a;->QA:Lcom/android/launcher3/ExtendedEditText;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/ExtendedEditText;->setVisibility(I)V

    return-void
.end method
