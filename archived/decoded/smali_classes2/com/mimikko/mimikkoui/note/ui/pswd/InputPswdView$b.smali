.class Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$b;
.super Landroid/view/inputmethod/BaseInputConnection;
.source "InputPswdView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic cBE:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;Landroid/view/View;)V
    .locals 0

    .line 327
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$b;->cBE:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    const/4 p1, 0x1

    .line 328
    invoke-direct {p0, p2, p1}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    return-void
.end method


# virtual methods
.method public commitText(Ljava/lang/CharSequence;I)Z
    .locals 2

    const-string p2, "InputPswdView"

    .line 353
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "### commitText::"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    .line 354
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ne v0, p2, :cond_0

    const/4 v0, 0x0

    .line 355
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    const/16 v0, 0x30

    if-lt p1, v0, :cond_0

    const/16 v1, 0x39

    if-gt p1, v1, :cond_0

    .line 357
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$b;->cBE:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    sub-int/2addr p1, v0

    invoke-static {v1, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->a(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;I)V

    :cond_0
    return p2
.end method

.method public deleteSurroundingText(II)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    if-nez p2, :cond_1

    const-string p1, "InputPswdView"

    const-string p2, "### deleteSurroundingText::"

    .line 343
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    new-instance p1, Landroid/view/KeyEvent;

    const/16 p2, 0x43

    invoke-direct {p1, v0, p2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$b;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Landroid/view/KeyEvent;

    invoke-direct {p1, v1, p2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 346
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$b;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :cond_1
    return v0
.end method

.method public sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 333
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "InputPswdView"

    .line 334
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendKeyEvent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$b;->cBE:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mm(I)Z

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
