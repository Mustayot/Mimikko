.class public Lokhttp3/ab$a;
.super Ljava/lang/Object;
.source "Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lokhttp3/ab;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field body:Lokhttp3/ac;

.field dXW:Ljava/util/Map;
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

.field dXY:Lokhttp3/u$a;

.field method:Ljava/lang/String;

.field url:Lokhttp3/v;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/ab$a;->dXW:Ljava/util/Map;

    const-string v0, "GET"

    .line 129
    iput-object v0, p0, Lokhttp3/ab$a;->method:Ljava/lang/String;

    .line 130
    new-instance v0, Lokhttp3/u$a;

    invoke-direct {v0}, Lokhttp3/u$a;-><init>()V

    iput-object v0, p0, Lokhttp3/ab$a;->dXY:Lokhttp3/u$a;

    return-void
.end method

.method constructor <init>(Lokhttp3/ab;)V
    .locals 2

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/ab$a;->dXW:Ljava/util/Map;

    .line 134
    iget-object v0, p1, Lokhttp3/ab;->url:Lokhttp3/v;

    iput-object v0, p0, Lokhttp3/ab$a;->url:Lokhttp3/v;

    .line 135
    iget-object v0, p1, Lokhttp3/ab;->method:Ljava/lang/String;

    iput-object v0, p0, Lokhttp3/ab$a;->method:Ljava/lang/String;

    .line 136
    iget-object v0, p1, Lokhttp3/ab;->body:Lokhttp3/ac;

    iput-object v0, p0, Lokhttp3/ab$a;->body:Lokhttp3/ac;

    .line 137
    iget-object v0, p1, Lokhttp3/ab;->dXW:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 138
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    goto :goto_0

    .line 139
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    iget-object v1, p1, Lokhttp3/ab;->dXW:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    :goto_0
    iput-object v0, p0, Lokhttp3/ab$a;->dXW:Ljava/util/Map;

    .line 140
    iget-object p1, p1, Lokhttp3/ab;->headers:Lokhttp3/u;

    invoke-virtual {p1}, Lokhttp3/u;->aSB()Lokhttp3/u$a;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/ab$a;->dXY:Lokhttp3/u$a;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lokhttp3/ac;)Lokhttp3/ab$a;
    .locals 2
    .param p2    # Lokhttp3/ac;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_5

    .line 253
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_4

    if-eqz p2, :cond_1

    .line 254
    invoke-static {p1}, Lokhttp3/internal/http/HttpMethod;->permitsRequestBody(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 255
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "method "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " must not have a request body."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    :goto_0
    if-nez p2, :cond_3

    .line 257
    invoke-static {p1}, Lokhttp3/internal/http/HttpMethod;->requiresRequestBody(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 258
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "method "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " must have a request body."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 260
    :cond_3
    :goto_1
    iput-object p1, p0, Lokhttp3/ab$a;->method:Ljava/lang/String;

    .line 261
    iput-object p2, p0, Lokhttp3/ab$a;->body:Lokhttp3/ac;

    return-object p0

    .line 253
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "method.length() == 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 252
    :cond_5
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "method == null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lokhttp3/d;)Lokhttp3/ab$a;
    .locals 1

    .line 218
    invoke-virtual {p1}, Lokhttp3/d;->toString()Ljava/lang/String;

    move-result-object p1

    .line 219
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "Cache-Control"

    invoke-virtual {p0, p1}, Lokhttp3/ab$a;->oR(Ljava/lang/String;)Lokhttp3/ab$a;

    move-result-object p1

    return-object p1

    :cond_0
    const-string v0, "Cache-Control"

    .line 220
    invoke-virtual {p0, v0, p1}, Lokhttp3/ab$a;->aP(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/ab$a;

    move-result-object p1

    return-object p1
.end method

.method public aP(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/ab$a;
    .locals 1

    .line 184
    iget-object v0, p0, Lokhttp3/ab$a;->dXY:Lokhttp3/u$a;

    invoke-virtual {v0, p1, p2}, Lokhttp3/u$a;->aH(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/u$a;

    return-object p0
.end method

.method public aQ(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/ab$a;
    .locals 1

    .line 196
    iget-object v0, p0, Lokhttp3/ab$a;->dXY:Lokhttp3/u$a;

    invoke-virtual {v0, p1, p2}, Lokhttp3/u$a;->aF(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/u$a;

    return-object p0
.end method

.method public aTH()Lokhttp3/ab$a;
    .locals 2

    const-string v0, "GET"

    const/4 v1, 0x0

    .line 224
    invoke-virtual {p0, v0, v1}, Lokhttp3/ab$a;->a(Ljava/lang/String;Lokhttp3/ac;)Lokhttp3/ab$a;

    move-result-object v0

    return-object v0
.end method

.method public aTI()Lokhttp3/ab$a;
    .locals 2

    const-string v0, "HEAD"

    const/4 v1, 0x0

    .line 228
    invoke-virtual {p0, v0, v1}, Lokhttp3/ab$a;->a(Ljava/lang/String;Lokhttp3/ac;)Lokhttp3/ab$a;

    move-result-object v0

    return-object v0
.end method

.method public aTJ()Lokhttp3/ab$a;
    .locals 1

    .line 240
    sget-object v0, Lokhttp3/internal/Util;->EMPTY_REQUEST:Lokhttp3/ac;

    invoke-virtual {p0, v0}, Lokhttp3/ab$a;->k(Lokhttp3/ac;)Lokhttp3/ab$a;

    move-result-object v0

    return-object v0
.end method

.method public build()Lokhttp3/ab;
    .locals 2

    .line 292
    iget-object v0, p0, Lokhttp3/ab$a;->url:Lokhttp3/v;

    if-eqz v0, :cond_0

    .line 293
    new-instance v0, Lokhttp3/ab;

    invoke-direct {v0, p0}, Lokhttp3/ab;-><init>(Lokhttp3/ab$a;)V

    return-object v0

    .line 292
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "url == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public c(Lokhttp3/u;)Lokhttp3/ab$a;
    .locals 0

    .line 208
    invoke-virtual {p1}, Lokhttp3/u;->aSB()Lokhttp3/u$a;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/ab$a;->dXY:Lokhttp3/u$a;

    return-object p0
.end method

.method public d(Lokhttp3/v;)Lokhttp3/ab$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 145
    iput-object p1, p0, Lokhttp3/ab$a;->url:Lokhttp3/v;

    return-object p0

    .line 144
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "url == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public dH(Ljava/lang/Object;)Lokhttp3/ab$a;
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 267
    const-class v0, Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lokhttp3/ab$a;->n(Ljava/lang/Class;Ljava/lang/Object;)Lokhttp3/ab$a;

    move-result-object p1

    return-object p1
.end method

.method public i(Ljava/net/URL;)Lokhttp3/ab$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 176
    invoke-virtual {p1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lokhttp3/v;->or(Ljava/lang/String;)Lokhttp3/v;

    move-result-object p1

    invoke-virtual {p0, p1}, Lokhttp3/ab$a;->d(Lokhttp3/v;)Lokhttp3/ab$a;

    move-result-object p1

    return-object p1

    .line 175
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "url == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public j(Lokhttp3/ac;)Lokhttp3/ab$a;
    .locals 1

    const-string v0, "POST"

    .line 232
    invoke-virtual {p0, v0, p1}, Lokhttp3/ab$a;->a(Ljava/lang/String;Lokhttp3/ac;)Lokhttp3/ab$a;

    move-result-object p1

    return-object p1
.end method

.method public k(Lokhttp3/ac;)Lokhttp3/ab$a;
    .locals 1
    .param p1    # Lokhttp3/ac;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    const-string v0, "DELETE"

    .line 236
    invoke-virtual {p0, v0, p1}, Lokhttp3/ab$a;->a(Ljava/lang/String;Lokhttp3/ac;)Lokhttp3/ab$a;

    move-result-object p1

    return-object p1
.end method

.method public l(Lokhttp3/ac;)Lokhttp3/ab$a;
    .locals 1

    const-string v0, "PUT"

    .line 244
    invoke-virtual {p0, v0, p1}, Lokhttp3/ab$a;->a(Ljava/lang/String;Lokhttp3/ac;)Lokhttp3/ab$a;

    move-result-object p1

    return-object p1
.end method

.method public m(Lokhttp3/ac;)Lokhttp3/ab$a;
    .locals 1

    const-string v0, "PATCH"

    .line 248
    invoke-virtual {p0, v0, p1}, Lokhttp3/ab$a;->a(Ljava/lang/String;Lokhttp3/ac;)Lokhttp3/ab$a;

    move-result-object p1

    return-object p1
.end method

.method public n(Ljava/lang/Class;Ljava/lang/Object;)Lokhttp3/ab$a;
    .locals 1
    .param p2    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "-TT;>;TT;)",
            "Lokhttp3/ab$a;"
        }
    .end annotation

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    .line 282
    iget-object p2, p0, Lokhttp3/ab$a;->dXW:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 284
    :cond_0
    iget-object v0, p0, Lokhttp3/ab$a;->dXW:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lokhttp3/ab$a;->dXW:Ljava/util/Map;

    .line 285
    :cond_1
    iget-object v0, p0, Lokhttp3/ab$a;->dXW:Ljava/util/Map;

    invoke-virtual {p1, p2}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-object p0

    .line 279
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "type == null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public oQ(Ljava/lang/String;)Lokhttp3/ab$a;
    .locals 6

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "ws:"

    const/4 v4, 0x0

    const/4 v5, 0x3

    move-object v0, p1

    .line 159
    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "wss:"

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object v0, p1

    .line 161
    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 165
    :cond_1
    :goto_0
    invoke-static {p1}, Lokhttp3/v;->or(Ljava/lang/String;)Lokhttp3/v;

    move-result-object p1

    invoke-virtual {p0, p1}, Lokhttp3/ab$a;->d(Lokhttp3/v;)Lokhttp3/ab$a;

    move-result-object p1

    return-object p1

    .line 156
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "url == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public oR(Ljava/lang/String;)Lokhttp3/ab$a;
    .locals 1

    .line 202
    iget-object v0, p0, Lokhttp3/ab$a;->dXY:Lokhttp3/u$a;

    invoke-virtual {v0, p1}, Lokhttp3/u$a;->oj(Ljava/lang/String;)Lokhttp3/u$a;

    return-object p0
.end method
