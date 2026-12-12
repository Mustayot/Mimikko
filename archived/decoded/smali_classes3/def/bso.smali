.class Ldef/bso;
.super Ljava/lang/Object;
.source "PlatformFromConnection.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bts<",
        "Ljava/sql/Connection;",
        "Lio/requery/sql/aq;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/Connection;)Lio/requery/sql/aq;
    .locals 1

    .line 33
    :try_start_0
    invoke-interface {p1}, Ljava/sql/Connection;->getMetaData()Ljava/sql/DatabaseMetaData;

    move-result-object p1

    invoke-interface {p1}, Ljava/sql/DatabaseMetaData;->getDatabaseProductName()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "PostgreSQL"

    .line 37
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 38
    new-instance p1, Ldef/bsp;

    invoke-direct {p1}, Ldef/bsp;-><init>()V

    goto :goto_0

    :cond_0
    const-string v0, "SQLite"

    .line 39
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 40
    new-instance p1, Ldef/bsr;

    invoke-direct {p1}, Ldef/bsr;-><init>()V

    goto :goto_0

    :cond_1
    const-string v0, "MySQL"

    .line 41
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 42
    new-instance p1, Ldef/bsl;

    invoke-direct {p1}, Ldef/bsl;-><init>()V

    goto :goto_0

    :cond_2
    const-string v0, "H2"

    .line 43
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 44
    new-instance p1, Ldef/bsj;

    invoke-direct {p1}, Ldef/bsj;-><init>()V

    goto :goto_0

    :cond_3
    const-string v0, "HSQL Database Engine"

    .line 45
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 46
    new-instance p1, Ldef/bsk;

    invoke-direct {p1}, Ldef/bsk;-><init>()V

    goto :goto_0

    :cond_4
    const-string v0, "Apache Derby"

    .line 47
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 48
    new-instance p1, Ldef/bsh;

    invoke-direct {p1}, Ldef/bsh;-><init>()V

    goto :goto_0

    :cond_5
    const-string v0, "Oracle"

    .line 49
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 50
    new-instance p1, Ldef/bsm;

    invoke-direct {p1}, Ldef/bsm;-><init>()V

    goto :goto_0

    :cond_6
    const-string v0, "Microsoft SQL Server"

    .line 51
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 52
    new-instance p1, Ldef/bsq;

    invoke-direct {p1}, Ldef/bsq;-><init>()V

    goto :goto_0

    .line 54
    :cond_7
    new-instance p1, Ldef/bsi;

    invoke-direct {p1}, Ldef/bsi;-><init>()V

    :goto_0
    return-object p1

    :catch_0
    move-exception p1

    .line 35
    new-instance v0, Lio/requery/w;

    invoke-direct {v0, p1}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 26
    check-cast p1, Ljava/sql/Connection;

    invoke-virtual {p0, p1}, Ldef/bso;->a(Ljava/sql/Connection;)Lio/requery/sql/aq;

    move-result-object p1

    return-object p1
.end method
