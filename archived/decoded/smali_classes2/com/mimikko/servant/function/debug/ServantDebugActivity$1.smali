.class Lcom/mimikko/servant/function/debug/ServantDebugActivity$1;
.super Lcom/mimikko/common/network/c;
.source "ServantDebugActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/function/debug/ServantDebugActivity;->axE()V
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
.field final synthetic dgE:Ljava/lang/String;

.field final synthetic dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/debug/ServantDebugActivity;Ljava/lang/String;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$1;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    iput-object p2, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$1;->dgE:Ljava/lang/String;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/servant/beans/RewardInfo;)V
    .locals 2

    .line 272
    iget-object v0, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$1;->dgF:Lcom/mimikko/servant/function/debug/ServantDebugActivity;

    invoke-static {v0}, Lcom/mimikko/servant/function/debug/ServantDebugActivity;->a(Lcom/mimikko/servant/function/debug/ServantDebugActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/ServantDebugActivity$1;->dgE:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/mimikko/servant/beans/RewardInfo;->getLevel()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 269
    check-cast p1, Lcom/mimikko/servant/beans/RewardInfo;

    invoke-virtual {p0, p1}, Lcom/mimikko/servant/function/debug/ServantDebugActivity$1;->a(Lcom/mimikko/servant/beans/RewardInfo;)V

    return-void
.end method
