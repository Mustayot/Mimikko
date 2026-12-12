.class Lcom/mimikko/common/network/a$a;
.super Ljava/lang/Object;
.source "ApiTool.java"

# interfaces
.implements Lokhttp3/w;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/common/network/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/common/network/a$1;)V
    .locals 0

    .line 133
    invoke-direct {p0}, Lcom/mimikko/common/network/a$a;-><init>()V

    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/w$a;)Lokhttp3/ad;
    .locals 5
    .param p1    # Lokhttp3/w$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    invoke-interface {p1}, Lokhttp3/w$a;->request()Lokhttp3/ab;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ab;->headers()Lokhttp3/u;

    move-result-object v0

    .line 137
    invoke-interface {p1}, Lokhttp3/w$a;->request()Lokhttp3/ab;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ab;->aTF()Lokhttp3/ab$a;

    move-result-object v1

    const-string v2, "AppID"

    const-string v3, "wjB7LOP2sYkaMGLC"

    .line 138
    invoke-virtual {v1, v2, v3}, Lokhttp3/ab$a;->aQ(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/ab$a;

    if-eqz v0, :cond_0

    const-string v2, "token"

    .line 140
    invoke-virtual {v0, v2}, Lokhttp3/u;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v2, "none"

    .line 141
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 142
    invoke-static {}, Lcom/mimikko/common/b;->getToken()Ljava/lang/String;

    move-result-object v0

    .line 143
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "ApiTool"

    .line 144
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "token="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Authorization"

    .line 145
    invoke-virtual {v1, v2, v0}, Lokhttp3/ab$a;->aQ(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/ab$a;

    :cond_1
    const-string v0, "token"

    .line 148
    invoke-virtual {v1, v0}, Lokhttp3/ab$a;->oR(Ljava/lang/String;)Lokhttp3/ab$a;

    .line 150
    invoke-virtual {v1}, Lokhttp3/ab$a;->build()Lokhttp3/ab;

    move-result-object v0

    invoke-interface {p1, v0}, Lokhttp3/w$a;->proceed(Lokhttp3/ab;)Lokhttp3/ad;

    move-result-object p1

    return-object p1
.end method
