.class Lcom/mimikko/user/function/safecenter/b$2;
.super Ljava/lang/Object;
.source "SecurityCenterPresenter.java"

# interfaces
.implements Lcom/umeng/socialize/UMAuthListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/safecenter/b;->d(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dtc:Lcom/mimikko/user/function/safecenter/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/safecenter/b;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/mimikko/user/function/safecenter/b$2;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Lcom/umeng/socialize/bean/SHARE_MEDIA;I)V
    .locals 0

    return-void
.end method

.method public onComplete(Lcom/umeng/socialize/bean/SHARE_MEDIA;ILjava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/socialize/bean/SHARE_MEDIA;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p2, "access_token"

    .line 118
    invoke-interface {p3, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const-string v0, "openid"

    .line 119
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 120
    invoke-static {p1}, Ldef/blv;->e(Lcom/umeng/socialize/bean/SHARE_MEDIA;)Lcom/mimikko/user/enums/AuthType;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 122
    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/b$2;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-static {v0}, Lcom/mimikko/user/function/safecenter/b;->d(Lcom/mimikko/user/function/safecenter/b;)Ldef/blo;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/enums/AuthType;->getTypeName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p3, p2}, Ldef/blo;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/safecenter/b$2;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-static {p2}, Lcom/mimikko/user/function/safecenter/b;->e(Lcom/mimikko/user/function/safecenter/b;)Lcom/mimikko/common/network/c;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    :cond_0
    return-void
.end method

.method public onError(Lcom/umeng/socialize/bean/SHARE_MEDIA;ILjava/lang/Throwable;)V
    .locals 0

    .line 128
    iget-object p1, p0, Lcom/mimikko/user/function/safecenter/b$2;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-static {p1}, Lcom/mimikko/user/function/safecenter/b;->f(Lcom/mimikko/user/function/safecenter/b;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 129
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 130
    iget-object p2, p0, Lcom/mimikko/user/function/safecenter/b$2;->dtc:Lcom/mimikko/user/function/safecenter/b;

    invoke-static {p2}, Lcom/mimikko/user/function/safecenter/b;->g(Lcom/mimikko/user/function/safecenter/b;)Ldef/bij;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/function/safecenter/a$b;

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/mimikko/user/function/safecenter/a$b;->kS(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onStart(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 0

    return-void
.end method
