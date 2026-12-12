.class public final synthetic Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$xvLaBp4qlxLn4aM-Nqf62V9XcqA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/safecenter/b$1;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/safecenter/b$1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$xvLaBp4qlxLn4aM-Nqf62V9XcqA;->f$0:Lcom/mimikko/user/function/safecenter/b$1;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$xvLaBp4qlxLn4aM-Nqf62V9XcqA;->f$0:Lcom/mimikko/user/function/safecenter/b$1;

    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/safecenter/b$1;->lambda$xvLaBp4qlxLn4aM-Nqf62V9XcqA(Lcom/mimikko/user/function/safecenter/b$1;Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
