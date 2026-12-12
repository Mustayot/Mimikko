.class public final synthetic Lcom/mimikko/user/function/login/-$$Lambda$c$2OwVV6A8hpkCLCNw8mGuihzg4dM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/login/c;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/login/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/login/-$$Lambda$c$2OwVV6A8hpkCLCNw8mGuihzg4dM;->f$0:Lcom/mimikko/user/function/login/c;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/login/-$$Lambda$c$2OwVV6A8hpkCLCNw8mGuihzg4dM;->f$0:Lcom/mimikko/user/function/login/c;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/login/c;->lambda$2OwVV6A8hpkCLCNw8mGuihzg4dM(Lcom/mimikko/user/function/login/c;Ljava/util/Map$Entry;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
