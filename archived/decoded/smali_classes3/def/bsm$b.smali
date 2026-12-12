.class Ldef/bsm$b;
.super Lio/requery/sql/af;
.source "Oracle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 178
    invoke-direct {p0}, Lio/requery/sql/af;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsm$1;)V
    .locals 0

    .line 178
    invoke-direct {p0}, Ldef/bsm$b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 5

    const/4 p2, 0x4

    .line 185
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

    .line 186
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v3, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->START:Lio/requery/sql/Keyword;

    aput-object v0, p2, v1

    sget-object v0, Lio/requery/sql/Keyword;->WITH:Lio/requery/sql/Keyword;

    aput-object v0, p2, v2

    .line 187
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v3, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->INCREMENT:Lio/requery/sql/Keyword;

    aput-object v0, p2, v1

    sget-object v0, Lio/requery/sql/Keyword;->BY:Lio/requery/sql/Keyword;

    aput-object v0, p2, v2

    .line 189
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    .line 190
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    .line 191
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    return-void
.end method
