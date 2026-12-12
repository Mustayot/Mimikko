.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$SsXfKTiQIFnLmZpY3seq6mvJMdw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$SsXfKTiQIFnLmZpY3seq6mvJMdw;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$SsXfKTiQIFnLmZpY3seq6mvJMdw;->f$0:Ljava/lang/String;

    check-cast p1, Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-static {v0, p1}, Lcom/mimikko/servant/function/myservant/b;->lambda$SsXfKTiQIFnLmZpY3seq6mvJMdw(Ljava/lang/String;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z

    move-result p1

    return p1
.end method
