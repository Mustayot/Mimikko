.class public Ldef/bbc;
.super Ljava/lang/Object;
.source "WebViewController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bbc$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WebViewController"

.field private static final cCc:Ljava/lang/String; = "file:///android_asset/note_edit/index.html"

.field private static final cCd:Ljava/lang/String; = "file:///android_asset/note_edit/index_test.html"

.field private static final cCe:Ljava/lang/String;

.field public static final cCf:Ljava/lang/String; = "file:///android_asset/note_todo_edit/index.html"


# instance fields
.field private cCg:Ljava/lang/String;

.field protected cCh:Z

.field private cCi:Ljava/lang/String;

.field protected initialized:Z

.field protected mWebView:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    sget-boolean v0, Ldef/bas;->cyL:Z

    if-eqz v0, :cond_0

    const-string v0, "file:///android_asset/note_edit/index_test.html"

    goto :goto_0

    :cond_0
    const-string v0, "file:///android_asset/note_edit/index.html"

    :goto_0
    sput-object v0, Ldef/bbc;->cCe:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Ldef/bbc;->initialized:Z

    .line 31
    iput-boolean v0, p0, Ldef/bbc;->cCh:Z

    const-string v0, "javascript:editor."

    .line 32
    iput-object v0, p0, Ldef/bbc;->cCi:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/webkit/WebView;)V
    .locals 1

    .line 38
    sget-object v0, Ldef/bbc;->cCe:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ldef/bbc;-><init>(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1
    .param p1    # Landroid/webkit/WebView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Ldef/bbc;->initialized:Z

    .line 31
    iput-boolean v0, p0, Ldef/bbc;->cCh:Z

    const-string v0, "javascript:editor."

    .line 32
    iput-object v0, p0, Ldef/bbc;->cCi:Ljava/lang/String;

    .line 42
    iput-object p1, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    .line 43
    iput-object p2, p0, Ldef/bbc;->cCg:Ljava/lang/String;

    .line 44
    invoke-virtual {p0}, Ldef/bbc;->reload()V

    return-void
.end method

.method static synthetic a(Ldef/bbc;)Ljava/lang/String;
    .locals 0

    .line 19
    iget-object p0, p0, Ldef/bbc;->cCg:Ljava/lang/String;

    return-object p0
.end method

.method private apB()Landroid/webkit/WebViewClient;
    .locals 1

    .line 79
    new-instance v0, Ldef/bbc$a;

    invoke-direct {v0, p0}, Ldef/bbc$a;-><init>(Ldef/bbc;)V

    return-object v0
.end method

.method private b(Landroid/webkit/WebView;)V
    .locals 2

    .line 57
    iget-boolean v0, p0, Ldef/bbc;->initialized:Z

    if-nez v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 60
    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 61
    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 62
    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    .line 63
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 64
    new-instance v0, Landroid/webkit/WebChromeClient;

    invoke-direct {v0}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 65
    invoke-direct {p0}, Ldef/bbc;->apB()Landroid/webkit/WebViewClient;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 66
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDefaultTextEncodingName(Ljava/lang/String;)V

    .line 67
    sget-boolean p1, Ldef/bas;->cyi:Z

    if-eqz p1, :cond_1

    .line 68
    invoke-static {v1}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V

    .line 70
    :cond_1
    iput-boolean v1, p0, Ldef/bbc;->initialized:Z

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method private synthetic d(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 0

    .line 191
    invoke-virtual {p0, p1, p2}, Ldef/bbc;->b(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private synthetic hn(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 180
    invoke-virtual {p0, p1, v0}, Ldef/bbc;->b(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public static synthetic lambda$5Y1wsgpOpHA9tG5m3rgWihzNbxI(Ldef/bbc;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/bbc;->hn(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$xtJjtBjcYKDQJobbLbiIcp01-MY(Ldef/bbc;Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/bbc;->d(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private mq(I)Ljava/lang/String;
    .locals 3

    const-string v0, "#%06X"

    const/4 v1, 0x1

    .line 221
    new-array v1, v1, [Ljava/lang/Object;

    const v2, 0xffffff

    and-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    const-string p1, ""

    .line 91
    :cond_0
    invoke-static {p1}, Ldef/bbb;->hj(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fillContent(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\');"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ldef/bbc;->b(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public apC()V
    .locals 1

    const-string v0, "getContent()"

    .line 96
    invoke-virtual {p0, v0}, Ldef/bbc;->hm(Ljava/lang/String;)V

    return-void
.end method

.method public apD()V
    .locals 1

    const-string v0, "toggleTodo();"

    .line 156
    invoke-virtual {p0, v0}, Ldef/bbc;->hm(Ljava/lang/String;)V

    return-void
.end method

.method public apE()V
    .locals 1

    const-string v0, "initialFocus();"

    .line 161
    invoke-virtual {p0, v0}, Ldef/bbc;->hm(Ljava/lang/String;)V

    return-void
.end method

.method public apF()V
    .locals 1

    const-string v0, "disableEditing();"

    .line 165
    invoke-virtual {p0, v0}, Ldef/bbc;->hm(Ljava/lang/String;)V

    return-void
.end method

.method protected b(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 185
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    .line 188
    :cond_0
    iget-boolean v0, p0, Ldef/bbc;->cCh:Z

    if-eqz v0, :cond_1

    .line 189
    invoke-virtual {p0, p1, p2}, Ldef/bbc;->c(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0

    .line 191
    :cond_1
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Ldef/-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY;

    invoke-direct {v1, p0, p1, p2}, Ldef/-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY;-><init>(Ldef/bbc;Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    const-wide/16 p1, 0x64

    invoke-virtual {v0, v1, p1, p2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method

.method public c(Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;)V
    .locals 2

    const-string v0, ""

    .line 126
    sget-object v1, Ldef/bbc$1;->cAo:[I

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->ordinal()I

    move-result p1

    aget p1, v1, p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "justifyRight();"

    goto :goto_0

    :pswitch_1
    const-string v0, "justifyCentre();"

    goto :goto_0

    :pswitch_2
    const-string v0, "justifyLeft();"

    goto :goto_0

    :pswitch_3
    const-string v0, "setUnderline();"

    goto :goto_0

    :pswitch_4
    const-string v0, "setStrikeThrough();"

    goto :goto_0

    :pswitch_5
    const-string v0, "setItalic();"

    goto :goto_0

    :pswitch_6
    const-string v0, "setBold();"

    .line 151
    :goto_0
    invoke-virtual {p0, v0}, Ldef/bbc;->hm(Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public c(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldef/bbc;->cCi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 197
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "WebViewController"

    .line 198
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " executeJs , trigger = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_1

    .line 201
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0

    .line 203
    :cond_1
    iget-object p2, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public clear()V
    .locals 2

    .line 226
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    .line 230
    :cond_0
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 231
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearFormData()V

    .line 232
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearMatches()V

    .line 233
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearSslPreferences()V

    .line 234
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearDisappearingChildren()V

    .line 235
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 236
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearAnimation()V

    .line 237
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    .line 238
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->freeMemory()V

    return-void
.end method

.method public hl(Ljava/lang/String;)V
    .locals 2

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "javascript:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/bbc;->cCi:Ljava/lang/String;

    return-void
.end method

.method protected hm(Ljava/lang/String;)V
    .locals 4

    .line 174
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    .line 177
    :cond_0
    iget-boolean v0, p0, Ldef/bbc;->cCh:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 178
    invoke-virtual {p0, p1, v0}, Ldef/bbc;->c(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0

    .line 180
    :cond_1
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Ldef/-$$Lambda$bbc$5Y1wsgpOpHA9tG5m3rgWihzNbxI;

    invoke-direct {v1, p0, p1}, Ldef/-$$Lambda$bbc$5Y1wsgpOpHA9tG5m3rgWihzNbxI;-><init>(Ldef/bbc;Ljava/lang/String;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method

.method public mo(I)V
    .locals 2

    .line 105
    invoke-direct {p0, p1}, Ldef/bbc;->mq(I)Ljava/lang/String;

    move-result-object p1

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setTextColour(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\');"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/bbc;->hm(Ljava/lang/String;)V

    return-void
.end method

.method public mp(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x1L
            to = 0x7L
        .end annotation
    .end param

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setFontSize(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\');"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/bbc;->hm(Ljava/lang/String;)V

    return-void
.end method

.method public reload()V
    .locals 2

    const/4 v0, 0x0

    .line 211
    iput-boolean v0, p0, Ldef/bbc;->cCh:Z

    .line 212
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    invoke-direct {p0, v0}, Ldef/bbc;->b(Landroid/webkit/WebView;)V

    .line 213
    iget-object v0, p0, Ldef/bbc;->mWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Ldef/bbc;->cCg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
