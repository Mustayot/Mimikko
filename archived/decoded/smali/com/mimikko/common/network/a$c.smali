.class Lcom/mimikko/common/network/a$c;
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
    name = "c"
.end annotation


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/common/network/a$c;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/w$a;)Lokhttp3/ad;
    .locals 2
    .param p1    # Lokhttp3/w$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    invoke-interface {p1}, Lokhttp3/w$a;->request()Lokhttp3/ab;

    move-result-object v0

    .line 164
    iget-object v1, p0, Lcom/mimikko/common/network/a$c;->context:Landroid/content/Context;

    invoke-static {v1}, Ldef/bhc;->bf(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 165
    invoke-virtual {v0}, Lokhttp3/ab;->aTF()Lokhttp3/ab$a;

    move-result-object v0

    sget-object v1, Lokhttp3/d;->dTy:Lokhttp3/d;

    .line 166
    invoke-virtual {v0, v1}, Lokhttp3/ab$a;->a(Lokhttp3/d;)Lokhttp3/ab$a;

    move-result-object v0

    .line 167
    invoke-virtual {v0}, Lokhttp3/ab$a;->build()Lokhttp3/ab;

    move-result-object v0

    .line 169
    :cond_0
    invoke-interface {p1, v0}, Lokhttp3/w$a;->proceed(Lokhttp3/ab;)Lokhttp3/ad;

    move-result-object p1

    .line 170
    iget-object v1, p0, Lcom/mimikko/common/network/a$c;->context:Landroid/content/Context;

    invoke-static {v1}, Ldef/bhc;->bf(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 172
    invoke-virtual {v0}, Lokhttp3/ab;->aTG()Lokhttp3/d;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/d;->toString()Ljava/lang/String;

    move-result-object v0

    .line 173
    invoke-virtual {p1}, Lokhttp3/ad;->aTL()Lokhttp3/ad$a;

    move-result-object p1

    const-string v1, "Cache-Control"

    .line 174
    invoke-virtual {p1, v1, v0}, Lokhttp3/ad$a;->aS(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/ad$a;

    move-result-object p1

    const-string v0, "Pragma"

    .line 175
    invoke-virtual {p1, v0}, Lokhttp3/ad$a;->oT(Ljava/lang/String;)Lokhttp3/ad$a;

    move-result-object p1

    .line 176
    invoke-virtual {p1}, Lokhttp3/ad$a;->aTS()Lokhttp3/ad;

    move-result-object p1

    return-object p1

    .line 178
    :cond_1
    invoke-virtual {p1}, Lokhttp3/ad;->aTL()Lokhttp3/ad$a;

    move-result-object p1

    const-string v0, "Cache-Control"

    const-string v1, "public, only-if-cached, max-stale=2419200"

    .line 179
    invoke-virtual {p1, v0, v1}, Lokhttp3/ad$a;->aS(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/ad$a;

    move-result-object p1

    const-string v0, "Pragma"

    .line 180
    invoke-virtual {p1, v0}, Lokhttp3/ad$a;->oT(Ljava/lang/String;)Lokhttp3/ad$a;

    move-result-object p1

    .line 181
    invoke-virtual {p1}, Lokhttp3/ad$a;->aTS()Lokhttp3/ad;

    move-result-object p1

    return-object p1
.end method
