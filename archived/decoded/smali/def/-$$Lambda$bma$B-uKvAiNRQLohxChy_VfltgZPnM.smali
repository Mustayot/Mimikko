.class public final synthetic Ldef/-$$Lambda$bma$B-uKvAiNRQLohxChy_VfltgZPnM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bma;


# direct methods
.method public synthetic constructor <init>(Ldef/bma;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bma$B-uKvAiNRQLohxChy_VfltgZPnM;->f$0:Ldef/bma;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bma$B-uKvAiNRQLohxChy_VfltgZPnM;->f$0:Ldef/bma;

    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-static {v0, p1}, Ldef/bma;->lambda$B-uKvAiNRQLohxChy_VfltgZPnM(Ldef/bma;Lcom/mimikko/user/beans/models/UserEntity;)Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object p1

    return-object p1
.end method
