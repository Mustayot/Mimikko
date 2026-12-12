.class public Lcom/android/launcher3/ExtendedEditText;
.super Landroid/widget/EditText;
.source "ExtendedEditText.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/ExtendedEditText$a;
    }
.end annotation


# instance fields
.field private wA:Z

.field private wB:Z

.field private wC:Z

.field private wD:Lcom/android/launcher3/ExtendedEditText$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 33
    iput-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wB:Z

    .line 34
    iput-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wC:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 33
    iput-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wB:Z

    .line 34
    iput-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wC:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 33
    iput-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wB:Z

    .line 34
    iput-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wC:Z

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/ExtendedEditText;)Z
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/android/launcher3/ExtendedEditText;->it()Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/android/launcher3/ExtendedEditText;Z)Z
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wA:Z

    return p1
.end method

.method private it()Z
    .locals 3

    .line 105
    invoke-virtual {p0}, Lcom/android/launcher3/ExtendedEditText;->requestFocus()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {p0}, Lcom/android/launcher3/ExtendedEditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 107
    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method


# virtual methods
.method public X(Z)V
    .locals 0

    .line 123
    iput-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wB:Z

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 135
    iget-boolean v0, p0, Lcom/android/launcher3/ExtendedEditText;->wC:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 139
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/EditText;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public is()V
    .locals 1

    .line 101
    invoke-direct {p0}, Lcom/android/launcher3/ExtendedEditText;->it()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/android/launcher3/ExtendedEditText;->wA:Z

    return-void
.end method

.method public isSuggestionsEnabled()Z
    .locals 1

    .line 128
    iget-boolean v0, p0, Lcom/android/launcher3/ExtendedEditText;->wB:Z

    if-nez v0, :cond_0

    invoke-super {p0}, Landroid/widget/EditText;->isSuggestionsEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iu()V
    .locals 3

    .line 111
    invoke-virtual {p0}, Lcom/android/launcher3/ExtendedEditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 112
    invoke-virtual {p0}, Lcom/android/launcher3/ExtendedEditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 113
    iget-object v0, p0, Lcom/android/launcher3/ExtendedEditText;->wD:Lcom/android/launcher3/ExtendedEditText$a;

    if-eqz v0, :cond_0

    .line 114
    iget-object v0, p0, Lcom/android/launcher3/ExtendedEditText;->wD:Lcom/android/launcher3/ExtendedEditText$a;

    invoke-interface {v0}, Lcom/android/launcher3/ExtendedEditText$a;->iv()Z

    :cond_0
    return-void
.end method

.method public onDragEvent(Landroid/view/DragEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 70
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 71
    iget-object p1, p0, Lcom/android/launcher3/ExtendedEditText;->wD:Lcom/android/launcher3/ExtendedEditText$a;

    if-eqz p1, :cond_0

    .line 72
    iget-object p1, p0, Lcom/android/launcher3/ExtendedEditText;->wD:Lcom/android/launcher3/ExtendedEditText$a;

    invoke-interface {p1}, Lcom/android/launcher3/ExtendedEditText$a;->iv()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 76
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 87
    invoke-super/range {p0 .. p5}, Landroid/widget/EditText;->onLayout(ZIIII)V

    .line 88
    iget-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wA:Z

    if-eqz p1, :cond_0

    .line 90
    new-instance p1, Lcom/android/launcher3/ExtendedEditText$1;

    invoke-direct {p1, p0}, Lcom/android/launcher3/ExtendedEditText$1;-><init>(Lcom/android/launcher3/ExtendedEditText;)V

    invoke-virtual {p0, p1}, Lcom/android/launcher3/ExtendedEditText;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public setNeedBlockTouchEvent(Z)V
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/android/launcher3/ExtendedEditText;->wC:Z

    return-void
.end method

.method public setOnBackKeyListener(Lcom/android/launcher3/ExtendedEditText$a;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/android/launcher3/ExtendedEditText;->wD:Lcom/android/launcher3/ExtendedEditText$a;

    return-void
.end method
