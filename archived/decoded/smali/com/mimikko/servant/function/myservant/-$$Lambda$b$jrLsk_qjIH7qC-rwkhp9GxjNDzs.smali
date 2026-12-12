.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$jrLsk_qjIH7qC-rwkhp9GxjNDzs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/function/myservant/b;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/function/myservant/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$jrLsk_qjIH7qC-rwkhp9GxjNDzs;->f$0:Lcom/mimikko/servant/function/myservant/b;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$jrLsk_qjIH7qC-rwkhp9GxjNDzs;->f$0:Lcom/mimikko/servant/function/myservant/b;

    check-cast p1, Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-static {v0, p1}, Lcom/mimikko/servant/function/myservant/b;->lambda$jrLsk_qjIH7qC-rwkhp9GxjNDzs(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/ServantAppearanceData;)Z

    move-result p1

    return p1
.end method
