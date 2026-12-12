.class Lio/requery/sql/EntityWriter$2;
.super Lio/requery/sql/y;
.source "EntityWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Ldef/btt;Ldef/btt;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dEb:Ljava/lang/Object;

.field final synthetic dIV:Lio/requery/sql/EntityWriter;

.field final synthetic dIW:Ldef/btt;

.field final synthetic dIX:Ljava/lang/Object;

.field final synthetic dIY:Lio/requery/proxy/i;


# direct methods
.method constructor <init>(Lio/requery/sql/EntityWriter;Lio/requery/sql/bb;Lio/requery/sql/ad;Ljava/lang/Object;Ldef/btt;Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 0

    .line 574
    iput-object p1, p0, Lio/requery/sql/EntityWriter$2;->dIV:Lio/requery/sql/EntityWriter;

    iput-object p4, p0, Lio/requery/sql/EntityWriter$2;->dEb:Ljava/lang/Object;

    iput-object p5, p0, Lio/requery/sql/EntityWriter$2;->dIW:Ldef/btt;

    iput-object p6, p0, Lio/requery/sql/EntityWriter$2;->dIX:Ljava/lang/Object;

    iput-object p7, p0, Lio/requery/sql/EntityWriter$2;->dIY:Lio/requery/proxy/i;

    invoke-direct {p0, p2, p3}, Lio/requery/sql/y;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/PreparedStatement;)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 578
    iget-object v0, p0, Lio/requery/sql/EntityWriter$2;->dIV:Lio/requery/sql/EntityWriter;

    iget-object v1, p0, Lio/requery/sql/EntityWriter$2;->dEb:Ljava/lang/Object;

    iget-object v2, p0, Lio/requery/sql/EntityWriter$2;->dIW:Ldef/btt;

    invoke-virtual {v0, p1, v1, v2}, Lio/requery/sql/EntityWriter;->a(Ljava/sql/PreparedStatement;Ljava/lang/Object;Ldef/btt;)I

    move-result v0

    .line 580
    iget-object v1, p0, Lio/requery/sql/EntityWriter$2;->dIV:Lio/requery/sql/EntityWriter;

    invoke-static {v1}, Lio/requery/sql/EntityWriter;->e(Lio/requery/sql/EntityWriter;)[Lio/requery/meta/a;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_3

    aget-object v5, v1, v0

    .line 581
    iget-object v6, p0, Lio/requery/sql/EntityWriter$2;->dIV:Lio/requery/sql/EntityWriter;

    invoke-static {v6}, Lio/requery/sql/EntityWriter;->d(Lio/requery/sql/EntityWriter;)Lio/requery/meta/a;

    move-result-object v6

    if-ne v5, v6, :cond_0

    .line 582
    iget-object v6, p0, Lio/requery/sql/EntityWriter$2;->dIV:Lio/requery/sql/EntityWriter;

    invoke-static {v6}, Lio/requery/sql/EntityWriter;->f(Lio/requery/sql/EntityWriter;)Lio/requery/sql/ak;

    move-result-object v6

    check-cast v5, Lio/requery/query/l;

    add-int/lit8 v7, v4, 0x1

    iget-object v8, p0, Lio/requery/sql/EntityWriter$2;->dIX:Ljava/lang/Object;

    invoke-interface {v6, v5, p1, v7, v8}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/PreparedStatement;ILjava/lang/Object;)V

    goto :goto_2

    .line 584
    :cond_0
    invoke-interface {v5}, Lio/requery/meta/a;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 585
    iget-object v6, p0, Lio/requery/sql/EntityWriter$2;->dIV:Lio/requery/sql/EntityWriter;

    iget-object v7, p0, Lio/requery/sql/EntityWriter$2;->dIY:Lio/requery/proxy/i;

    add-int/lit8 v8, v4, 0x1

    invoke-static {v6, v7, v5, p1, v8}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter;Lio/requery/proxy/i;Lio/requery/meta/a;Ljava/sql/PreparedStatement;I)V

    goto :goto_2

    .line 588
    :cond_1
    invoke-interface {v5}, Lio/requery/meta/a;->aGS()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Lio/requery/meta/a;->aGO()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 589
    iget-object v6, p0, Lio/requery/sql/EntityWriter$2;->dIY:Lio/requery/proxy/i;

    invoke-virtual {v6, v5}, Lio/requery/proxy/i;->m(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v6

    goto :goto_1

    .line 591
    :cond_2
    iget-object v6, p0, Lio/requery/sql/EntityWriter$2;->dIY:Lio/requery/proxy/i;

    invoke-virtual {v6, v5, v3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v6

    .line 593
    :goto_1
    iget-object v7, p0, Lio/requery/sql/EntityWriter$2;->dIV:Lio/requery/sql/EntityWriter;

    invoke-static {v7}, Lio/requery/sql/EntityWriter;->f(Lio/requery/sql/EntityWriter;)Lio/requery/sql/ak;

    move-result-object v7

    check-cast v5, Lio/requery/query/l;

    add-int/lit8 v8, v4, 0x1

    invoke-interface {v7, v5, p1, v8, v6}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/PreparedStatement;ILjava/lang/Object;)V

    :goto_2
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v4
.end method
