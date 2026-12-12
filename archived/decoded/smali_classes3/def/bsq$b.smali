.class Ldef/bsq$b;
.super Ljava/lang/Object;
.source "SQLServer.java"

# interfaces
.implements Lio/requery/sql/aa;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsq$1;)V
    .locals 0

    .line 126
    invoke-direct {p0}, Ldef/bsq$b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 3

    const/4 p2, 0x1

    .line 142
    new-array v0, p2, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->IDENTITY:Lio/requery/sql/Keyword;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 143
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p1

    .line 144
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKN()Lio/requery/sql/av;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    .line 145
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    return-void
.end method

.method public aJx()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aJy()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
