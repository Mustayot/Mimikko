.class public Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;
.super Lcom/mimikko/mimikkoui/note/base/BaseFragment;
.source "NoteTodoFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NoteTodoFragment"

.field private static final czU:Ljava/lang/String; = "android"


# instance fields
.field private cAk:Z

.field cBF:Landroid/view/View;

.field cBG:Landroid/view/View;

.field cBH:Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;

.field cBI:Landroid/widget/EditText;

.field cBJ:Ldef/bau;

.field cBK:Ldef/bau;

.field private czW:Ldef/bbc;

.field czX:Ldef/bat;

.field mWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cAk:Z

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;)Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cAk:Z

    return p0
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 0

    .line 115
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method private apy()V
    .locals 4

    .line 173
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bay;->eQ(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 174
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czX:Ldef/bat;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ldef/bat;->H(Landroid/content/Context;Ljava/lang/String;)Ldef/bav;

    move-result-object v0

    .line 175
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v0, v0, Ldef/bav;->czw:Landroid/net/Uri;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBF:Landroid/view/View;

    const/16 v3, 0xa

    invoke-static {v1, v0, v2, v3}, Ldef/bbb;->a(Landroid/content/Context;Landroid/net/Uri;Landroid/view/View;I)V

    return-void
.end method

.method private apz()V
    .locals 3

    .line 180
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bbe$g;->note_editor_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 181
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$2;-><init>(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;I)V

    invoke-static {v1, v2}, Ldef/bba;->a(Landroid/app/Activity;Ldef/bba$a;)V

    return-void
.end method

.method private static synthetic hc(Ljava/lang/String;)V
    .locals 3

    const-string v0, "NoteTodoFragment"

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestContent onReceiveValue="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic hd(Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x1

    .line 101
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cAk:Z

    return-void
.end method

.method public static synthetic lambda$NP4pUC0zckQJtHm2jbnLwnVQeVI(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$cDX2dbAXRm9-BJvFn3RnSi1J0D0(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->hc(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$e31RSngqdpVy8eiJKqm5FgEs8Co(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->hd(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected aca()V
    .locals 7

    .line 70
    invoke-static {}, Ldef/bat;->aof()Ldef/bat;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czX:Ldef/bat;

    .line 71
    new-instance v0, Ldef/bbc;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    const-string v2, "file:///android_asset/note_todo_edit/index.html"

    invoke-direct {v0, v1, v2}, Ldef/bbc;-><init>(Landroid/webkit/WebView;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czW:Ldef/bbc;

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czW:Ldef/bbc;

    const-string v1, "todo"

    invoke-virtual {v0, v1}, Ldef/bbc;->hl(Ljava/lang/String;)V

    .line 74
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->apy()V

    .line 76
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "key_note_id"

    const-wide/16 v2, -0x1

    .line 77
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    const-string v3, "key_note_parent_id"

    const-wide/16 v4, -0x65

    .line 78
    invoke-virtual {v0, v3, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    const-string v0, "NoteTodoFragment"

    .line 79
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onInitData... id = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ", parentId = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v5, 0x0

    cmp-long v0, v1, v5

    if-ltz v0, :cond_0

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czX:Ldef/bat;

    invoke-virtual {v0, v1, v2}, Ldef/bat;->ck(J)Ldef/bau;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czX:Ldef/bat;

    invoke-virtual {v0, v3, v4}, Ldef/bat;->cn(J)Ldef/bau;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    if-nez v0, :cond_1

    const-string v0, "NoteTodoFragment"

    .line 83
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onInitData mTodoData is null, id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void

    .line 88
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBH:Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->getToolbarTitleView()Landroid/widget/TextView;

    move-result-object v0

    cmp-long v3, v1, v5

    if-ltz v3, :cond_2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    iget-object v3, v3, Ldef/bau;->title:Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget v3, Ldef/bbe$o;->text_note_todo_title:I

    .line 89
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    cmp-long v3, v1, v5

    if-ltz v3, :cond_3

    .line 92
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBF:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 93
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBF:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    goto :goto_2

    .line 95
    :cond_3
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czW:Ldef/bbc;

    invoke-virtual {v1}, Ldef/bbc;->apE()V

    .line 98
    :goto_2
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBI:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    iget-object v2, v2, Ldef/bau;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    iget-object v1, v1, Ldef/bau;->content:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czW:Ldef/bbc;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    iget-object v1, v1, Ldef/bau;->content:Ljava/lang/String;

    new-instance v2, Lcom/mimikko/mimikkoui/note/ui/todo/-$$Lambda$NoteTodoFragment$e31RSngqdpVy8eiJKqm5FgEs8Co;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/note/ui/todo/-$$Lambda$NoteTodoFragment$e31RSngqdpVy8eiJKqm5FgEs8Co;-><init>(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;)V

    invoke-virtual {v0, v1, v2}, Ldef/bbc;->a(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_3

    .line 104
    :cond_4
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cAk:Z

    .line 107
    :goto_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    invoke-virtual {v0}, Ldef/bau;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bau;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBK:Ldef/bau;

    const-string v0, "NoteTodoFragment"

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onInitData... contents = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    iget-object v2, v2, Ldef/bau;->content:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", title = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    iget-object v2, v2, Ldef/bau;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected acf()V
    .locals 4

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBH:Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->getToolbarBackView()Landroid/widget/ImageView;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/todo/-$$Lambda$NoteTodoFragment$NP4pUC0zckQJtHm2jbnLwnVQeVI;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/todo/-$$Lambda$NoteTodoFragment$NP4pUC0zckQJtHm2jbnLwnVQeVI;-><init>(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->apz()V

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBK:Ldef/bau;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBJ:Ldef/bau;

    invoke-direct {v1, p0, p0, v2, v3}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;-><init>(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;Ldef/bau;Ldef/bau;)V

    const-string v2, "android"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBI:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$1;-><init>(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method protected bG(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 61
    sget v0, Ldef/bbe$i;->layout_note_todo_toolbar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBH:Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;

    .line 62
    sget v0, Ldef/bbe$i;->et_note_todo_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBI:Landroid/widget/EditText;

    .line 63
    sget v0, Ldef/bbe$i;->webview_todo_editor:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    .line 64
    sget v0, Ldef/bbe$i;->layout_note_todo_parent:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBF:Landroid/view/View;

    .line 65
    sget v0, Ldef/bbe$i;->layout_note_todo_parent_wrap:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->cBG:Landroid/view/View;

    return-void
.end method

.method public gR(Ljava/lang/String;)V
    .locals 3

    .line 199
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteTodoFragment"

    .line 200
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTextChanged contents = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 56
    sget v0, Ldef/bbe$l;->fragment_note_todo:I

    return v0
.end method

.method public onDestroy()V
    .locals 2

    .line 153
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteTodoFragment"

    const-string v1, " onDestroy"

    .line 154
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_1

    return-void

    .line 159
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearFormData()V

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearMatches()V

    .line 162
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearSslPreferences()V

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearDisappearingChildren()V

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearAnimation()V

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->freeMemory()V

    const/4 v0, 0x0

    .line 168
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->mWebView:Landroid/webkit/WebView;

    .line 169
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 3

    .line 139
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;->onPause()V

    .line 140
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteTodoFragment"

    const-string v1, " - onPause"

    .line 141
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czW:Ldef/bbc;

    if-nez v0, :cond_1

    return-void

    .line 147
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czW:Ldef/bbc;

    const-string v1, "requestContent();"

    sget-object v2, Lcom/mimikko/mimikkoui/note/ui/todo/-$$Lambda$NoteTodoFragment$cDX2dbAXRm9-BJvFn3RnSi1J0D0;->INSTANCE:Lcom/mimikko/mimikkoui/note/ui/todo/-$$Lambda$NoteTodoFragment$cDX2dbAXRm9-BJvFn3RnSi1J0D0;

    invoke-virtual {v0, v1, v2}, Ldef/bbc;->c(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
