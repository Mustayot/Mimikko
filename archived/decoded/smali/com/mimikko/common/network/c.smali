.class public abstract Lcom/mimikko/common/network/c;
.super Ljava/lang/Object;
.source "BaseObserver.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Lcom/mimikko/common/bean/d<",
        "TT;>;>;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BaseObserver"

.field private static final bJT:Ljava/lang/String;

.field private static final bJU:Ljava/lang/String;

.field private static final bJV:Ljava/lang/String;

.field private static final bJW:Ljava/lang/String; = "android.system.GaiException"

.field private static final bJX:I = 0x193

.field private static final bJY:I = 0x6


# instance fields
.field private disposable:Lio/reactivex/disposables/Disposable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    const-class v0, Ljava/net/ConnectException;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/common/network/c;->bJT:Ljava/lang/String;

    .line 25
    const-class v0, Ljava/net/SocketTimeoutException;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/common/network/c;->bJU:Ljava/lang/String;

    .line 26
    const-class v0, Ljava/net/UnknownHostException;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/common/network/c;->bJV:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ey(Ljava/lang/String;)V
    .locals 1

    .line 121
    sget-object v0, Lcom/mimikko/common/network/a;->sContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/mimikko/common/network/c;->ez(Ljava/lang/String;)I

    move-result p0

    invoke-static {v0, p0}, Lcom/mimikko/common/network/ErrorCode;->n(Landroid/content/Context;I)V

    return-void
.end method

.method private static ez(Ljava/lang/String;)I
    .locals 1

    .line 125
    sget-object v0, Lcom/mimikko/common/network/c;->bJT:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mimikko/common/network/c;->bJV:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "android.system.GaiException"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    sget-object v0, Lcom/mimikko/common/network/c;->bJU:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x385

    return p0

    :cond_1
    const/16 p0, 0x3e8

    return p0

    :cond_2
    :goto_0
    const/16 p0, 0x384

    return p0
.end method


# virtual methods
.method public XI()Lio/reactivex/disposables/Disposable;
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/mimikko/common/network/c;->disposable:Lio/reactivex/disposables/Disposable;

    return-object v0
.end method

.method public a(Lcom/mimikko/common/bean/d;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/d<",
            "TT;>;)V"
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->getCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 73
    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->XB()Ljava/lang/Object;

    move-result-object p1

    .line 74
    invoke-virtual {p0, p1}, Lcom/mimikko/common/network/c;->onSuccess(Ljava/lang/Object;)V

    const/4 p1, 0x1

    const/4 v0, 0x0

    .line 75
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/common/network/c;->a(ZLcom/mimikko/common/network/ErrorCode$Error;)V

    goto :goto_1

    :cond_0
    const/16 v1, 0x193

    if-eq v0, v1, :cond_2

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "BaseObserver"

    .line 85
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNext, error server, code="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", msg="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->getMsg()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->getMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/common/network/c;->r(ILjava/lang/String;)V

    .line 87
    invoke-static {v0}, Lcom/mimikko/common/network/ErrorCode;->jk(I)Lcom/mimikko/common/network/ErrorCode$Error;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/common/network/c;->a(Lcom/mimikko/common/network/ErrorCode$Error;)V

    goto :goto_1

    .line 78
    :cond_2
    :goto_0
    sget-object v1, Lcom/mimikko/common/network/a;->bJR:Lcom/mimikko/common/network/b;

    if-eqz v1, :cond_3

    .line 79
    sget-object v1, Lcom/mimikko/common/network/a;->bJR:Lcom/mimikko/common/network/b;

    invoke-interface {v1}, Lcom/mimikko/common/network/b;->onCalled()V

    :cond_3
    const-string v1, "BaseObserver"

    .line 81
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNext, error AUTH, code="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", msg="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->getMsg()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    invoke-virtual {p1}, Lcom/mimikko/common/bean/d;->getMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/common/network/c;->r(ILjava/lang/String;)V

    .line 83
    invoke-static {v0}, Lcom/mimikko/common/network/ErrorCode;->jk(I)Lcom/mimikko/common/network/ErrorCode$Error;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/common/network/c;->a(Lcom/mimikko/common/network/ErrorCode$Error;)V

    :goto_1
    return-void
.end method

.method public a(Lcom/mimikko/common/network/ErrorCode$Error;)V
    .locals 1

    const/4 v0, 0x0

    .line 53
    invoke-virtual {p0, v0, p1}, Lcom/mimikko/common/network/c;->a(ZLcom/mimikko/common/network/ErrorCode$Error;)V

    return-void
.end method

.method public a(ZLcom/mimikko/common/network/ErrorCode$Error;)V
    .locals 0
    .param p2    # Lcom/mimikko/common/network/ErrorCode$Error;
        .annotation build Lio/reactivex/annotations/Nullable;
        .end annotation
    .end param

    .line 58
    invoke-virtual {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    return-void
.end method

.method public aG(Z)V
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/mimikko/common/network/c;->disposable:Lio/reactivex/disposables/Disposable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/common/network/c;->disposable:Lio/reactivex/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/disposables/Disposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 41
    iget-object v0, p0, Lcom/mimikko/common/network/c;->disposable:Lio/reactivex/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/disposables/Disposable;->dispose()V

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 44
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/common/network/c;->a(ZLcom/mimikko/common/network/ErrorCode$Error;)V

    :cond_1
    return-void
.end method

.method public cE(Z)V
    .locals 0

    return-void
.end method

.method protected jj(I)V
    .locals 1

    const/4 v0, 0x0

    .line 113
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/common/network/c;->r(ILjava/lang/String;)V

    return-void
.end method

.method public onComplete()V
    .locals 0

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 3

    .line 93
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 94
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string v0, "BaseObserver"

    .line 96
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onError, msg="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    instance-of v0, p1, Lretrofit2/HttpException;

    if-eqz v0, :cond_1

    .line 98
    check-cast p1, Lretrofit2/HttpException;

    invoke-virtual {p1}, Lretrofit2/HttpException;->code()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/common/network/c;->jj(I)V

    goto :goto_1

    .line 99
    :cond_1
    instance-of v0, p1, Ljava/net/HttpRetryException;

    if-eqz v0, :cond_2

    .line 100
    check-cast p1, Ljava/net/HttpRetryException;

    invoke-virtual {p1}, Ljava/net/HttpRetryException;->responseCode()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/common/network/c;->jj(I)V

    goto :goto_1

    .line 102
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/c;->ey(Ljava/lang/String;)V

    :goto_1
    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 104
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/common/network/c;->a(ZLcom/mimikko/common/network/ErrorCode$Error;)V

    return-void
.end method

.method public synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 20
    check-cast p1, Lcom/mimikko/common/bean/d;

    invoke-virtual {p0, p1}, Lcom/mimikko/common/network/c;->a(Lcom/mimikko/common/bean/d;)V

    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/mimikko/common/network/c;->disposable:Lio/reactivex/disposables/Disposable;

    .line 66
    invoke-virtual {p0}, Lcom/mimikko/common/network/c;->onStart()V

    return-void
.end method

.method public abstract onSuccess(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method protected r(ILjava/lang/String;)V
    .locals 0
    .param p2    # Ljava/lang/String;
        .annotation build Lio/reactivex/annotations/Nullable;
        .end annotation
    .end param

    .line 117
    sget-object p2, Lcom/mimikko/common/network/a;->sContext:Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/mimikko/common/network/ErrorCode;->n(Landroid/content/Context;I)V

    return-void
.end method
