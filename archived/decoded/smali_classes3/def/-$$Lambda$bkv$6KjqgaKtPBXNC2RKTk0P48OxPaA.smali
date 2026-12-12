.class public final synthetic Ldef/-$$Lambda$bkv$6KjqgaKtPBXNC2RKTk0P48OxPaA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/models/ServantHistoryRecordEntity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bkv$6KjqgaKtPBXNC2RKTk0P48OxPaA;->f$0:Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bkv$6KjqgaKtPBXNC2RKTk0P48OxPaA;->f$0:Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    check-cast p1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;

    invoke-static {v0, p1}, Ldef/bkv;->lambda$6KjqgaKtPBXNC2RKTk0P48OxPaA(Lcom/mimikko/servant/models/ServantHistoryRecordEntity;Lcom/mimikko/servant/models/ServantHistoryRecordEntity;)V

    return-void
.end method
