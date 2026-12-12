.class Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;
.super Ljava/lang/Object;
.source "NoteTodoFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field cAp:Ldef/bau;

.field final synthetic cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

.field cBM:Ldef/bau;

.field cio:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;",
            ">;"
        }
    .end annotation
.end field

.field mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;Ldef/bau;Ldef/bau;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 212
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cio:Ljava/lang/ref/WeakReference;

    .line 213
    iput-object p3, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cAp:Ldef/bau;

    .line 214
    iput-object p4, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cBM:Ldef/bau;

    .line 215
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->mContext:Landroid/content/Context;

    return-void
.end method

.method private he(Ljava/lang/String;)V
    .locals 4

    .line 239
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteTodoFragment"

    .line 240
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "verifyData jsonContent ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mIsReady = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->a(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->a(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 245
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cBM:Ldef/bau;

    iget-object v0, v0, Ldef/bau;->title:Ljava/lang/String;

    .line 247
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 248
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->hf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 250
    :cond_2
    sget-boolean v1, Ldef/bas;->cyi:Z

    if-eqz v1, :cond_3

    const-string v1, "NoteTodoFragment"

    .line 251
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "verifyData title ="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    :cond_3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-void

    .line 256
    :cond_4
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cAp:Ldef/bau;

    iget-object v1, v1, Ldef/bau;->title:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cAp:Ldef/bau;

    iget-object v1, v1, Ldef/bau;->content:Ljava/lang/String;

    .line 257
    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    return-void

    .line 260
    :cond_5
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cBM:Ldef/bau;

    iput-object v0, v1, Ldef/bau;->title:Ljava/lang/String;

    .line 261
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cBM:Ldef/bau;

    iput-object p1, v0, Ldef/bau;->content:Ljava/lang/String;

    .line 262
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cAp:Ldef/bau;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cBM:Ldef/bau;

    iget-object v1, v1, Ldef/bau;->title:Ljava/lang/String;

    iput-object v1, v0, Ldef/bau;->title:Ljava/lang/String;

    .line 263
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cAp:Ldef/bau;

    iput-object p1, v0, Ldef/bau;->content:Ljava/lang/String;

    .line 264
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cBL:Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->czX:Ldef/bat;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cAp:Ldef/bau;

    invoke-virtual {p1, v0}, Ldef/bat;->b(Ldef/bau;)V

    return-void
.end method

.method private hf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 269
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "title"

    .line 270
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string v0, "NoteTodoFragment"

    const-string v1, "getTitle: "

    .line 272
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private synthetic hg(Ljava/lang/String;)V
    .locals 0

    .line 235
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->he(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$SeHQSPRpoVDGqNriWNkXkxxjdBY(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->hg(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public aoC()Z
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cio:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public contentFilled()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 286
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteTodoFragment"

    const-string v1, "contentFilled "

    .line 287
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public contentInvalid(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 293
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteTodoFragment"

    .line 294
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "contentInvalid reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public documentEmpty()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 279
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteTodoFragment"

    const-string v1, "documentEmpty "

    .line 280
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public documentSent(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 232
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteTodoFragment"

    .line 233
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "documentSent jsonContent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/todo/-$$Lambda$NoteTodoFragment$a$SeHQSPRpoVDGqNriWNkXkxxjdBY;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/note/ui/todo/-$$Lambda$NoteTodoFragment$a$SeHQSPRpoVDGqNriWNkXkxxjdBY;-><init>(Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public log(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "NoteTodoFragment"

    .line 301
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "log = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendExistingContent(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 220
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->aoC()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/ui/todo/NoteTodoFragment;->gR(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
