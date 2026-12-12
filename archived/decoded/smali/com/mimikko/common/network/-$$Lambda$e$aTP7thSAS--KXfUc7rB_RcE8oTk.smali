.class public final synthetic Lcom/mimikko/common/network/-$$Lambda$e$aTP7thSAS--KXfUc7rB_RcE8oTk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/common/network/e;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/common/network/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/common/network/-$$Lambda$e$aTP7thSAS--KXfUc7rB_RcE8oTk;->f$0:Lcom/mimikko/common/network/e;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/common/network/-$$Lambda$e$aTP7thSAS--KXfUc7rB_RcE8oTk;->f$0:Lcom/mimikko/common/network/e;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lcom/mimikko/common/network/e;->lambda$aTP7thSAS--KXfUc7rB_RcE8oTk(Lcom/mimikko/common/network/e;Ljava/lang/Throwable;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method
