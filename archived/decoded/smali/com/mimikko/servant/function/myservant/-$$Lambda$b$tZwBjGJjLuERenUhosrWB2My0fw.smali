.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$tZwBjGJjLuERenUhosrWB2My0fw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/function/myservant/b;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/function/myservant/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$tZwBjGJjLuERenUhosrWB2My0fw;->f$0:Lcom/mimikko/servant/function/myservant/b;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$tZwBjGJjLuERenUhosrWB2My0fw;->f$0:Lcom/mimikko/servant/function/myservant/b;

    check-cast p1, Lcom/mimikko/servant/beans/ServantAppearance;

    invoke-static {v0, p1}, Lcom/mimikko/servant/function/myservant/b;->lambda$tZwBjGJjLuERenUhosrWB2My0fw(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/ServantAppearance;)Lcom/mimikko/servant/beans/ServantAppearanceData;

    move-result-object p1

    return-object p1
.end method
