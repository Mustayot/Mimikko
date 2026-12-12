.class final Lcom/mimikko/user/theme/a$1;
.super Lcom/mimikko/common/network/c;
.source "ThemeUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/theme/a;->a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;Lcom/mimikko/user/theme/a$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/UserInformation;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dvq:Lcom/mimikko/user/theme/a$a;


# direct methods
.method constructor <init>(Lcom/mimikko/user/theme/a$a;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/mimikko/user/theme/a$1;->dvq:Lcom/mimikko/user/theme/a$a;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
    .param p1    # Lcom/mimikko/common/bean/c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ThemeUtils"

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " uploadThemeInfo userInfo : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 190
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    const-string v0, "ThemeUtils"

    .line 191
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "uploadThemeInfo: success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    iget-object v0, p0, Lcom/mimikko/user/theme/a$1;->dvq:Lcom/mimikko/user/theme/a$a;

    invoke-interface {v0, p1}, Lcom/mimikko/user/theme/a$a;->onResult(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 182
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/theme/a$1;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
