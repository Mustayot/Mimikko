.class Lio/requery/sql/EntityWriter$5;
.super Ljava/lang/Object;
.source "EntityWriter.java"

# interfaces
.implements Lio/requery/sql/ad;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/EntityWriter;->a(Ljava/lang/Iterable;Z)Lio/requery/sql/ac;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dIV:Lio/requery/sql/EntityWriter;

.field final synthetic dJa:Z

.field final synthetic dJb:[Ljava/lang/Object;

.field final synthetic dJc:Lio/requery/sql/ac;

.field final synthetic dJd:Z

.field final synthetic val$count:I


# direct methods
.method constructor <init>(Lio/requery/sql/EntityWriter;ZI[Ljava/lang/Object;Lio/requery/sql/ac;Z)V
    .locals 0

    .line 258
    iput-object p1, p0, Lio/requery/sql/EntityWriter$5;->dIV:Lio/requery/sql/EntityWriter;

    iput-boolean p2, p0, Lio/requery/sql/EntityWriter$5;->dJa:Z

    iput p3, p0, Lio/requery/sql/EntityWriter$5;->val$count:I

    iput-object p4, p0, Lio/requery/sql/EntityWriter$5;->dJb:[Ljava/lang/Object;

    iput-object p5, p0, Lio/requery/sql/EntityWriter$5;->dJc:Lio/requery/sql/ac;

    iput-boolean p6, p0, Lio/requery/sql/EntityWriter$5;->dJd:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILjava/sql/ResultSet;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 262
    iget-boolean v0, p0, Lio/requery/sql/EntityWriter$5;->dJa:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lio/requery/sql/EntityWriter$5;->val$count:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    move v1, p1

    :goto_1
    add-int v2, p1, v0

    if-ge v1, v2, :cond_4

    .line 264
    invoke-interface {p2}, Ljava/sql/ResultSet;->next()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 267
    iget-object v2, p0, Lio/requery/sql/EntityWriter$5;->dIV:Lio/requery/sql/EntityWriter;

    invoke-static {v2}, Lio/requery/sql/EntityWriter;->b(Lio/requery/sql/EntityWriter;)Ldef/bts;

    move-result-object v2

    iget-object v3, p0, Lio/requery/sql/EntityWriter$5;->dJb:[Ljava/lang/Object;

    aget-object v3, v3, v1

    invoke-interface {v2, v3}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/proxy/i;

    .line 268
    iget-object v3, p0, Lio/requery/sql/EntityWriter$5;->dJc:Lio/requery/sql/ac;

    if-nez v3, :cond_1

    goto :goto_2

    :cond_1
    iget-object v3, p0, Lio/requery/sql/EntityWriter$5;->dJc:Lio/requery/sql/ac;

    iget-boolean v4, p0, Lio/requery/sql/EntityWriter$5;->dJd:Z

    if-eqz v4, :cond_2

    const/4 v2, 0x0

    .line 269
    :cond_2
    invoke-virtual {v3, v2}, Lio/requery/sql/ac;->proxy(Lio/requery/proxy/i;)Lio/requery/sql/ac;

    move-result-object v2

    .line 270
    :goto_2
    iget-object v3, p0, Lio/requery/sql/EntityWriter$5;->dIV:Lio/requery/sql/EntityWriter;

    invoke-static {v3, v2, p2}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter;Lio/requery/proxy/ac;Ljava/sql/ResultSet;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 265
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_4
    return-void
.end method

.method public aKq()[Ljava/lang/String;
    .locals 1

    .line 275
    iget-object v0, p0, Lio/requery/sql/EntityWriter$5;->dIV:Lio/requery/sql/EntityWriter;

    invoke-static {v0}, Lio/requery/sql/EntityWriter;->c(Lio/requery/sql/EntityWriter;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
