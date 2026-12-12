.class public Lio/requery/sql/af;
.super Ljava/lang/Object;
.source "IdentityColumnDefinition.java"

# interfaces
.implements Lio/requery/sql/aa;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 5

    const/4 p2, 0x4

    .line 39
    new-array p2, p2, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->GENERATED:Lio/requery/sql/Keyword;

    const/4 v1, 0x0

    aput-object v0, p2, v1

    sget-object v0, Lio/requery/sql/Keyword;->ALWAYS:Lio/requery/sql/Keyword;

    const/4 v2, 0x1

    aput-object v0, p2, v2

    sget-object v0, Lio/requery/sql/Keyword;->AS:Lio/requery/sql/Keyword;

    const/4 v3, 0x2

    aput-object v0, p2, v3

    sget-object v0, Lio/requery/sql/Keyword;->IDENTITY:Lio/requery/sql/Keyword;

    const/4 v4, 0x3

    aput-object v0, p2, v4

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 40
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v3, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->START:Lio/requery/sql/Keyword;

    aput-object v0, p2, v1

    sget-object v0, Lio/requery/sql/Keyword;->WITH:Lio/requery/sql/Keyword;

    aput-object v0, p2, v2

    .line 41
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    .line 42
    invoke-virtual {p1}, Lio/requery/sql/av;->aKN()Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v3, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->INCREMENT:Lio/requery/sql/Keyword;

    aput-object v0, p2, v1

    sget-object v0, Lio/requery/sql/Keyword;->BY:Lio/requery/sql/Keyword;

    aput-object v0, p2, v2

    .line 43
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    .line 44
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    .line 45
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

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
