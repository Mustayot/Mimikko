.class Lcom/mimikko/servant/utils/e$1;
.super Lcom/mimikko/common/network/c;
.source "ServantNetworkHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/utils/e;->ayV()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/servant/beans/RewardInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dks:Lcom/mimikko/servant/utils/e;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/utils/e;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/mimikko/servant/utils/e$1;->dks:Lcom/mimikko/servant/utils/e;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/beans/RewardInfo;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 62
    iget-object v0, p0, Lcom/mimikko/servant/utils/e$1;->dks:Lcom/mimikko/servant/utils/e;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/RewardInfo;->getLevel()I

    move-result p1

    invoke-static {v0, p1}, Lcom/mimikko/servant/utils/e;->a(Lcom/mimikko/servant/utils/e;I)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 58
    check-cast p1, Lcom/mimikko/servant/beans/RewardInfo;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/utils/e$1;->a(Lcom/mimikko/servant/beans/RewardInfo;)V

    return-void
.end method
