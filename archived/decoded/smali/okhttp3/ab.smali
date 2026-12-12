.class public final Lokhttp3/ab;
.super Ljava/lang/Object;
.source "Request.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lokhttp3/ab$a;
    }
.end annotation


# instance fields
.field final body:Lokhttp3/ac;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final dXW:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private volatile dXX:Lokhttp3/d;

.field final headers:Lokhttp3/u;

.field final method:Ljava/lang/String;

.field final url:Lokhttp3/v;


# direct methods
.method constructor <init>(Lokhttp3/ab$a;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iget-object v0, p1, Lokhttp3/ab$a;->url:Lokhttp3/v;

    iput-object v0, p0, Lokhttp3/ab;->url:Lokhttp3/v;

    .line 42
    iget-object v0, p1, Lokhttp3/ab$a;->method:Ljava/lang/String;

    iput-object v0, p0, Lokhttp3/ab;->method:Ljava/lang/String;

    .line 43
    iget-object v0, p1, Lokhttp3/ab$a;->dXY:Lokhttp3/u$a;

    invoke-virtual {v0}, Lokhttp3/u$a;->aSD()Lokhttp3/u;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/ab;->headers:Lokhttp3/u;

    .line 44
    iget-object v0, p1, Lokhttp3/ab$a;->body:Lokhttp3/ac;

    iput-object v0, p0, Lokhttp3/ab;->body:Lokhttp3/ac;

    .line 45
    iget-object p1, p1, Lokhttp3/ab$a;->dXW:Ljava/util/Map;

    invoke-static {p1}, Lokhttp3/internal/Util;->immutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/ab;->dXW:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public aH(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "+TT;>;)TT;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 89
    iget-object v0, p0, Lokhttp3/ab;->dXW:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public aRf()Lokhttp3/v;
    .locals 1

    .line 49
    iget-object v0, p0, Lokhttp3/ab;->url:Lokhttp3/v;

    return-object v0
.end method

.method public aRv()Z
    .locals 1

    .line 106
    iget-object v0, p0, Lokhttp3/ab;->url:Lokhttp3/v;

    invoke-virtual {v0}, Lokhttp3/v;->aRv()Z

    move-result v0

    return v0
.end method

.method public aTE()Ljava/lang/Object;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 81
    const-class v0, Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lokhttp3/ab;->aH(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public aTF()Lokhttp3/ab$a;
    .locals 1

    .line 93
    new-instance v0, Lokhttp3/ab$a;

    invoke-direct {v0, p0}, Lokhttp3/ab$a;-><init>(Lokhttp3/ab;)V

    return-object v0
.end method

.method public aTG()Lokhttp3/d;
    .locals 1

    .line 101
    iget-object v0, p0, Lokhttp3/ab;->dXX:Lokhttp3/d;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 102
    :cond_0
    iget-object v0, p0, Lokhttp3/ab;->headers:Lokhttp3/u;

    invoke-static {v0}, Lokhttp3/d;->a(Lokhttp3/u;)Lokhttp3/d;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/ab;->dXX:Lokhttp3/d;

    :goto_0
    return-object v0
.end method

.method public aTi()Lokhttp3/ac;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 69
    iget-object v0, p0, Lokhttp3/ab;->body:Lokhttp3/ac;

    return-object v0
.end method

.method public headers()Lokhttp3/u;
    .locals 1

    .line 57
    iget-object v0, p0, Lokhttp3/ab;->headers:Lokhttp3/u;

    return-object v0
.end method

.method public method()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lokhttp3/ab;->method:Ljava/lang/String;

    return-object v0
.end method

.method public oO(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 61
    iget-object v0, p0, Lokhttp3/ab;->headers:Lokhttp3/u;

    invoke-virtual {v0, p1}, Lokhttp3/u;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public oP(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lokhttp3/ab;->headers:Lokhttp3/u;

    invoke-virtual {v0, p1}, Lokhttp3/u;->og(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Request{method="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/ab;->method:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/ab;->url:Lokhttp3/v;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", tags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/ab;->dXW:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
