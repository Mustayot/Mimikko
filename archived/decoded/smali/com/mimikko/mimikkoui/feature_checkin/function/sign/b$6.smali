.class Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$6;
.super Lcom/mimikko/common/network/c;
.source "SignPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acQ()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/common/bean/a;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V
    .locals 0

    .line 266
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$6;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 270
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$6;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;Lcom/mimikko/common/bean/f;)V

    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 275
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$6;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->q(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->acy()V

    .line 276
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$6;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->s(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$6;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->r(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->ak(Ljava/util/List;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 266
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$6;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
