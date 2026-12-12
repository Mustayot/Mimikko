.class public final Ldef/aqq;
.super Ljava/lang/Object;
.source "BaseNetManager.java"


# static fields
.field private static bCK:Ldef/aqq;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static VQ()Ldef/aqq;
    .locals 1

    sget-object v0, Ldef/aqq;->bCK:Ldef/aqq;

    if-nez v0, :cond_0

    new-instance v0, Ldef/aqq;

    invoke-direct {v0}, Ldef/aqq;-><init>()V

    sput-object v0, Ldef/aqq;->bCK:Ldef/aqq;

    :cond_0
    sget-object v0, Ldef/aqq;->bCK:Ldef/aqq;

    return-object v0
.end method


# virtual methods
.method public final a(Ldef/aqv;Z)Ldef/aqw;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/asq;
        }
    .end annotation

    if-eqz p1, :cond_7

    :try_start_0
    invoke-virtual {p1}, Ldef/aqv;->b()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    const-string v0, ""

    invoke-virtual {p1}, Ldef/aqv;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p1, Ldef/aqv;->bDr:Ljava/net/Proxy;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Ldef/aqv;->bDr:Ljava/net/Proxy;

    :goto_0
    new-instance v1, Ldef/aqt;

    iget v2, p1, Ldef/aqv;->c:I

    iget v3, p1, Ldef/aqv;->d:I

    invoke-direct {v1, v2, v3, v0, p2}, Ldef/aqt;-><init>(IILjava/net/Proxy;Z)V

    invoke-virtual {p1}, Ldef/aqv;->d()[B

    move-result-object p2

    if-eqz p2, :cond_2

    array-length p2, p2

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ldef/aqv;->c()Ljava/util/Map;

    move-result-object p2

    if-nez p2, :cond_3

    :cond_2
    :goto_1
    invoke-virtual {p1}, Ldef/aqv;->b()Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_3
    invoke-static {p2}, Ldef/aqt;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Ldef/aqv;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "?"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_2
    invoke-virtual {p1}, Ldef/aqv;->a()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Ldef/aqv;->d()[B

    move-result-object v2

    if-eqz v2, :cond_4

    array-length v3, v2

    if-nez v3, :cond_5

    :cond_4
    invoke-virtual {p1}, Ldef/aqv;->c()Ljava/util/Map;

    move-result-object p1

    invoke-static {p1}, Ldef/aqt;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-static {p1}, Ldef/asy;->a(Ljava/lang/String;)[B

    move-result-object v2

    :cond_5
    invoke-virtual {v1, p2, v0, v2}, Ldef/aqt;->a(Ljava/lang/String;Ljava/util/Map;[B)Ldef/aqw;

    move-result-object p1

    return-object p1

    :cond_6
    new-instance p1, Ldef/asq;

    const-string p2, "request url is empty"

    invoke-direct {p1, p2}, Ldef/asq;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    new-instance p1, Ldef/asq;

    const-string p2, "requeust is null"

    invoke-direct {p1, p2}, Ldef/asq;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ldef/asq; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance p1, Ldef/asq;

    const-string p2, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {p1, p2}, Ldef/asq;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_1
    move-exception p1

    throw p1
.end method

.method public final a(Ldef/aqv;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/asq;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v0}, Ldef/aqq;->a(Ldef/aqv;Z)Ldef/aqw;

    move-result-object p1
    :try_end_0
    .catch Ldef/asq; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    iget-object p1, p1, Ldef/aqw;->a:[B

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1

    :catch_0
    move-exception p1

    const-string v0, "BaseNetManager"

    const-string v1, "makeSyncPostRequest"

    invoke-static {p1, v0, v1}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ldef/asq;

    const-string v0, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {p1, v0}, Ldef/asq;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_1
    move-exception p1

    throw p1
.end method
