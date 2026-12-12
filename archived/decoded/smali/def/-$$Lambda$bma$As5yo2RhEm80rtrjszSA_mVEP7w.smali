.class public final synthetic Ldef/-$$Lambda$bma$As5yo2RhEm80rtrjszSA_mVEP7w;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/beans/UserVipInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/beans/UserVipInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bma$As5yo2RhEm80rtrjszSA_mVEP7w;->f$0:Lcom/mimikko/user/beans/UserVipInfo;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bma$As5yo2RhEm80rtrjszSA_mVEP7w;->f$0:Lcom/mimikko/user/beans/UserVipInfo;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Ldef/bma;->lambda$As5yo2RhEm80rtrjszSA_mVEP7w(Lcom/mimikko/user/beans/UserVipInfo;Ljava/lang/Throwable;)V

    return-void
.end method
