.class Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;
.super Ljava/lang/Object;
.source "NoteEditFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

.field cAp:Ldef/bau;

.field cio:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;",
            ">;"
        }
    .end annotation
.end field

.field mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Ldef/bau;)V
    .locals 0

    .line 381
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 382
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

    .line 383
    iput-object p3, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAp:Ldef/bau;

    .line 384
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->mContext:Landroid/content/Context;

    return-void
.end method

.method private W(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 452
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteEditFragment"

    .line 453
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "verifyData title length = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", content length = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 453
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "NoteEditFragment"

    .line 455
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "verifyData title ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", content ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " , mIsReady = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->b(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAn:Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->b(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 460
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAp:Ldef/bau;

    iget-object v0, v0, Ldef/bau;->content:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAp:Ldef/bau;

    iget-object v0, v0, Ldef/bau;->title:Ljava/lang/String;

    .line 461
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 464
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAp:Ldef/bau;

    iput-object p1, v0, Ldef/bau;->title:Ljava/lang/String;

    .line 465
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAp:Ldef/bau;

    iput-object p2, p1, Ldef/bau;->content:Ljava/lang/String;

    .line 466
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAp:Ldef/bau;

    invoke-virtual {p1}, Ldef/bau;->canWrite()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 468
    invoke-static {}, Ldef/bat;->aof()Ldef/bat;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cAp:Ldef/bau;

    invoke-virtual {p1, p2}, Ldef/bat;->b(Ldef/bau;)V

    :cond_3
    return-void
.end method

.method private synthetic X(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 448
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->W(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private gU(Ljava/lang/String;)Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;
    .locals 1

    const-string v0, "left"

    .line 473
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 474
    sget-object p1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTUFYLEFT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    return-object p1

    :cond_0
    const-string v0, "right"

    .line 477
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 478
    sget-object p1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTIFYRIGHT:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    return-object p1

    :cond_1
    const-string v0, "centre"

    .line 481
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 482
    sget-object p1, Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;->JUSTIFYCENTER:Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic lambda$b90Z7UIAFUyl0A5hmxN5z5knfto(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->X(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public aoC()Z
    .locals 1

    .line 489
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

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

.method public log(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "NoteEditFragment"

    .line 404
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

.method public notifyWhetherIsEditingTodo(Z)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 389
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->aoC()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 390
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->notifyWhetherIsEditingTodo(Z)V

    .line 391
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->aoy()V

    :cond_0
    return-void
.end method

.method public sendExistingContent(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 397
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->aoC()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 398
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->gR(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public sendFontSize(I)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "NoteEditFragment"

    .line 409
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " sendFontSize "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->aoC()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 411
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;IZ)V

    :cond_0
    return-void
.end method

.method public sendStuff(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 445
    sget-boolean v0, Ldef/bas;->cyi:Z

    if-eqz v0, :cond_0

    const-string v0, "NoteEditFragment"

    .line 446
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendStuff title="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", content="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$a$b90Z7UIAFUyl0A5hmxN5z5knfto;

    invoke-direct {v1, p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/edit/-$$Lambda$NoteEditFragment$a$b90Z7UIAFUyl0A5hmxN5z5knfto;-><init>(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public sendTextAlignment(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "NoteEditFragment"

    .line 430
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendTextAlignment = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->aoC()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 432
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->gU(Ljava/lang/String;)Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->a(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;Lcom/mimikko/mimikkoui/note/model/enums/FontStyle;Z)V

    :cond_0
    return-void
.end method

.method public sendTextColour(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "NoteEditFragment"

    .line 417
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " sendTextColour "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->aoC()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 420
    :try_start_0
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    .line 421
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->b(Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;IZ)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 423
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public showSoftInput()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 438
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->aoC()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 439
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/edit/NoteEditFragment;->showSoftInput()V

    :cond_0
    return-void
.end method
