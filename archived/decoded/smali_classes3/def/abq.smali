.class public Ldef/abq;
.super Ljava/lang/Object;
.source "MovieCreator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/aap;)Ldef/abb;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    new-instance v0, Ldef/sl;

    invoke-direct {v0, p0}, Ldef/sl;-><init>(Ldef/aap;)V

    .line 50
    new-instance v1, Ldef/abb;

    invoke-direct {v1}, Ldef/abb;-><init>()V

    .line 51
    invoke-virtual {v0}, Ldef/sl;->BP()Ldef/tz;

    move-result-object v2

    const-class v3, Ldef/ux;

    invoke-virtual {v2, v3}, Ldef/tz;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    .line 52
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 60
    invoke-virtual {v0}, Ldef/sl;->BP()Ldef/tz;

    move-result-object p0

    invoke-virtual {p0}, Ldef/tz;->CI()Ldef/ua;

    move-result-object p0

    invoke-virtual {p0}, Ldef/ua;->CK()Ldef/ahe;

    move-result-object p0

    invoke-virtual {v1, p0}, Ldef/abb;->a(Ldef/ahe;)V

    return-object v1

    .line 52
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/ux;

    const-string v4, "mdia[0]/minf[0]/stbl[0]/stsd[0]/enc.[0]/sinf[0]/schm[0]"

    .line 53
    invoke-static {v3, v4}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v4

    check-cast v4, Ldef/up;

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 54
    invoke-virtual {v4}, Ldef/up;->Dv()Ljava/lang/String;

    move-result-object v6

    const-string v7, "cenc"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v4}, Ldef/up;->Dv()Ljava/lang/String;

    move-result-object v4

    const-string v6, "cbc1"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 55
    :cond_1
    new-instance v4, Ldef/aaz;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v7

    invoke-virtual {v7}, Ldef/uy;->DK()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v5, v5, [Ldef/sl;

    invoke-direct {v4, v6, v3, v5}, Ldef/aaz;-><init>(Ljava/lang/String;Ldef/ux;[Ldef/sl;)V

    invoke-virtual {v1, v4}, Ldef/abb;->a(Ldef/abf;)V

    goto :goto_0

    .line 57
    :cond_2
    new-instance v4, Ldef/abc;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v7

    invoke-virtual {v7}, Ldef/uy;->DK()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v5, v5, [Ldef/sl;

    invoke-direct {v4, v6, v3, v5}, Ldef/abc;-><init>(Ljava/lang/String;Ldef/ux;[Ldef/sl;)V

    invoke-virtual {v1, v4}, Ldef/abb;->a(Ldef/abf;)V

    goto/16 :goto_0
.end method

.method public static cE(Ljava/lang/String;)Ldef/abb;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance v0, Ldef/aar;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ldef/aar;-><init>(Ljava/io/File;)V

    invoke-static {v0}, Ldef/abq;->a(Ldef/aap;)Ldef/abb;

    move-result-object p0

    return-object p0
.end method
