.class Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;
.super Lcom/mimikko/common/network/c;
.source "SignPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acR()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V
    .locals 0

    .line 285
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method

.method private synthetic b(Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;)V
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;)V

    return-void
.end method

.method public static synthetic lambda$joS9REUXzCiY6zw0gTTf7AxiGYw(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;->b(Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;",
            ">;)V"
        }
    .end annotation

    .line 289
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 290
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$b$7$joS9REUXzCiY6zw0gTTf7AxiGYw;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$b$7$joS9REUXzCiY6zw0gTTf7AxiGYw;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;)V

    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/ij;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 296
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->t(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->acy()V

    .line 297
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->v(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->u(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->al(Ljava/util/List;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 285
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
