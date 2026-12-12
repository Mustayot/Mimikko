.class public Lcom/mimikko/common/network/a$b;
.super Ljava/lang/Object;
.source "ApiTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/common/network/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/mimikko/common/network/d;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field bJS:Lcom/mimikko/common/network/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mimikko/common/network/d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput-object p1, p0, Lcom/mimikko/common/network/a$b;->bJS:Lcom/mimikko/common/network/d;

    return-void
.end method


# virtual methods
.method public XH()Lokhttp3/ac;
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/mimikko/common/network/a$b;->bJS:Lcom/mimikko/common/network/d;

    invoke-interface {v0}, Lcom/mimikko/common/network/d;->toJson()Ljava/lang/String;

    move-result-object v0

    const-string v1, "application/json; charset=utf-8"

    .line 115
    invoke-static {v1}, Lokhttp3/x;->oN(Ljava/lang/String;)Lokhttp3/x;

    move-result-object v1

    invoke-static {v1, v0}, Lokhttp3/ac;->create(Lokhttp3/x;Ljava/lang/String;)Lokhttp3/ac;

    move-result-object v0

    return-object v0
.end method
