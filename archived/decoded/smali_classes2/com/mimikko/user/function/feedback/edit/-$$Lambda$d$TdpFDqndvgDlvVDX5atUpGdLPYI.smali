.class public final synthetic Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$TdpFDqndvgDlvVDX5atUpGdLPYI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/feedback/edit/d;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/feedback/edit/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$TdpFDqndvgDlvVDX5atUpGdLPYI;->f$0:Lcom/mimikko/user/function/feedback/edit/d;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$TdpFDqndvgDlvVDX5atUpGdLPYI;->f$0:Lcom/mimikko/user/function/feedback/edit/d;

    check-cast p1, Ljava/util/ArrayList;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/feedback/edit/d;->lambda$TdpFDqndvgDlvVDX5atUpGdLPYI(Lcom/mimikko/user/function/feedback/edit/d;Ljava/util/ArrayList;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    return-object p1
.end method
