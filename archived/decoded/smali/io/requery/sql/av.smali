.class public Lio/requery/sql/av;
.super Ljava/lang/Object;
.source "QueryBuilder.java"

# interfaces
.implements Ljava/lang/CharSequence;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/requery/sql/av$b;,
        Lio/requery/sql/av$a;
    }
.end annotation


# instance fields
.field private final dJJ:Ljava/lang/StringBuilder;

.field private final dJK:Lio/requery/sql/av$b;


# direct methods
.method public constructor <init>(Lio/requery/sql/av$b;)V
    .locals 1

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-object p1, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    .line 75
    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v0, 0x20

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object p1, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public I(Ljava/lang/Iterable;)Lio/requery/sql/av;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lio/requery/query/l<",
            "*>;>;)",
            "Lio/requery/sql/av;"
        }
    .end annotation

    .line 130
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 131
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/l;

    .line 132
    invoke-interface {v1}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v2

    sget-object v3, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    if-ne v2, v3, :cond_0

    .line 133
    check-cast v1, Lio/requery/meta/a;

    .line 134
    invoke-interface {v1}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 137
    :cond_1
    new-instance p1, Lio/requery/sql/av$1;

    invoke-direct {p1, p0}, Lio/requery/sql/av$1;-><init>(Lio/requery/sql/av;)V

    invoke-virtual {p0, v0, p1}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public J(Ljava/lang/Iterable;)Lio/requery/sql/av;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lio/requery/query/l<",
            "*>;>;)",
            "Lio/requery/sql/av;"
        }
    .end annotation

    .line 206
    new-instance v0, Lio/requery/sql/av$2;

    invoke-direct {v0, p0}, Lio/requery/sql/av$2;-><init>(Lio/requery/sql/av;)V

    invoke-virtual {p0, p1, v0}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public K(Ljava/lang/Iterable;)Lio/requery/sql/av;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lio/requery/meta/a<",
            "**>;>;)",
            "Lio/requery/sql/av;"
        }
    .end annotation

    .line 222
    new-instance v0, Lio/requery/sql/av$3;

    invoke-direct {v0, p0}, Lio/requery/sql/av$3;-><init>(Lio/requery/sql/av;)V

    invoke-virtual {p0, p1, v0}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public L(Ljava/lang/Iterable;)Lio/requery/sql/av;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "+TT;>;)",
            "Lio/requery/sql/av;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 231
    invoke-virtual {p0, p1, v0}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "+TT;>;",
            "Lio/requery/sql/av$a<",
            "TT;>;)",
            "Lio/requery/sql/av;"
        }
    .end annotation

    .line 235
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lio/requery/sql/av;->a(Ljava/util/Iterator;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Lio/requery/meta/a;)Lio/requery/sql/av;
    .locals 0

    .line 157
    invoke-virtual {p0, p1}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    const-string p1, "."

    .line 158
    invoke-virtual {p0, p1}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 159
    invoke-virtual {p0, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/util/Iterator;Lio/requery/sql/av$a;)Lio/requery/sql/av;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Lio/requery/sql/av$a<",
            "TT;>;)",
            "Lio/requery/sql/av;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 240
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 241
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-lez v0, :cond_0

    .line 243
    invoke-virtual {p0}, Lio/requery/sql/av;->aKN()Lio/requery/sql/av;

    :cond_0
    if-nez p2, :cond_1

    .line 246
    invoke-virtual {p0, v1}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_1

    .line 248
    :cond_1
    invoke-interface {p2, p0, v1}, Lio/requery/sql/av$a;->a(Lio/requery/sql/av;Ljava/lang/Object;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method public varargs a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;
    .locals 5

    .line 100
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 101
    iget-object v3, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    iget-object v4, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v4}, Lio/requery/sql/av$b;->a(Lio/requery/sql/av$b;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 102
    invoke-virtual {v2}, Lio/requery/sql/Keyword;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 101
    :cond_0
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 103
    iget-object v2, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public aKK()Lio/requery/sql/av;
    .locals 2

    .line 256
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public aKL()Lio/requery/sql/av;
    .locals 3

    .line 261
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    const/16 v1, 0x29

    const/16 v2, 0x20

    if-ne v0, v2, :cond_0

    .line 262
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_0

    .line 264
    :cond_0
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_0
    return-object p0
.end method

.method public aKM()Lio/requery/sql/av;
    .locals 2

    .line 270
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_0

    .line 271
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    return-object p0
.end method

.method public aKN()Lio/requery/sql/av;
    .locals 3

    .line 277
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    const/16 v1, 0x2c

    const/16 v2, 0x20

    if-ne v0, v2, :cond_0

    .line 278
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_0

    .line 280
    :cond_0
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 282
    :goto_0
    invoke-virtual {p0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    return-object p0
.end method

.method public ax(Ljava/lang/String;Ljava/lang/String;)Lio/requery/sql/av;
    .locals 2

    const/4 v0, 0x0

    .line 109
    invoke-virtual {p0, p2, v0}, Lio/requery/sql/av;->e(Ljava/lang/Object;Z)Lio/requery/sql/av;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lio/requery/sql/av;->e(Ljava/lang/Object;Z)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public cL(Ljava/lang/Object;)Lio/requery/sql/av;
    .locals 1

    .line 117
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 118
    iget-object v0, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v0}, Lio/requery/sql/av$b;->b(Lio/requery/sql/av$b;)Ldef/bts;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 119
    iget-object v0, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v0}, Lio/requery/sql/av$b;->b(Lio/requery/sql/av$b;)Ldef/bts;

    move-result-object v0

    invoke-interface {v0, p1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 121
    :cond_0
    iget-object v0, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v0}, Lio/requery/sql/av$b;->c(Lio/requery/sql/av$b;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 122
    iget-object v0, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v0}, Lio/requery/sql/av$b;->d(Lio/requery/sql/av$b;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/requery/sql/av;->ax(Ljava/lang/String;Ljava/lang/String;)Lio/requery/sql/av;

    goto :goto_0

    .line 124
    :cond_1
    invoke-virtual {p0, p1}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 126
    :goto_0
    invoke-virtual {p0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public cM(Ljava/lang/Object;)Lio/requery/sql/av;
    .locals 1

    const/4 v0, 0x0

    .line 163
    invoke-virtual {p0, p1, v0}, Lio/requery/sql/av;->e(Ljava/lang/Object;Z)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public cN(Ljava/lang/Object;)Lio/requery/sql/av;
    .locals 1

    const/4 v0, 0x1

    .line 167
    invoke-virtual {p0, p1, v0}, Lio/requery/sql/av;->e(Ljava/lang/Object;Z)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public charAt(I)C
    .locals 1

    .line 91
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p1

    return p1
.end method

.method public e(Ljava/lang/Object;Z)Lio/requery/sql/av;
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 172
    new-array p1, p1, [Lio/requery/sql/Keyword;

    const/4 v0, 0x0

    sget-object v1, Lio/requery/sql/Keyword;->NULL:Lio/requery/sql/Keyword;

    aput-object v1, p1, v0

    invoke-virtual {p0, p1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_1

    .line 173
    :cond_0
    instance-of v0, p1, [Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 174
    check-cast p1, [Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/requery/sql/av;->L(Ljava/lang/Iterable;)Lio/requery/sql/av;

    goto :goto_1

    .line 176
    :cond_1
    instance-of v0, p1, Lio/requery/sql/Keyword;

    if-eqz v0, :cond_3

    .line 177
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v1}, Lio/requery/sql/av$b;->a(Lio/requery/sql/av$b;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 178
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 177
    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 180
    :cond_3
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    if-eqz p2, :cond_4

    .line 184
    iget-object p1, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    return-object p0
.end method

.method public length()I
    .locals 1

    .line 86
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    return v0
.end method

.method public m(Ljava/util/Set;)Lio/requery/sql/av;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Set<",
            "Lio/requery/meta/a<",
            "TT;*>;>;)",
            "Lio/requery/sql/av;"
        }
    .end annotation

    .line 191
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    if-lez v1, :cond_0

    const/4 v3, 0x1

    .line 193
    new-array v3, v3, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->AND:Lio/requery/sql/Keyword;

    aput-object v4, v3, v0

    invoke-virtual {p0, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 194
    invoke-virtual {p0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 196
    :cond_0
    invoke-virtual {p0, v2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    .line 197
    invoke-virtual {p0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    const-string v2, "=?"

    .line 198
    invoke-virtual {p0, v2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 199
    invoke-virtual {p0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public mD(Ljava/lang/String;)Lio/requery/sql/av;
    .locals 1

    const-string v0, "\'"

    .line 113
    invoke-virtual {p0, p1, v0}, Lio/requery/sql/av;->ax(Ljava/lang/String;Ljava/lang/String;)Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public r(Lio/requery/meta/a;)Lio/requery/sql/av;
    .locals 1

    .line 146
    iget-object v0, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v0}, Lio/requery/sql/av$b;->e(Lio/requery/sql/av$b;)Ldef/bts;

    move-result-object v0

    if-nez v0, :cond_0

    .line 147
    invoke-interface {p1}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v0}, Lio/requery/sql/av$b;->e(Lio/requery/sql/av$b;)Ldef/bts;

    move-result-object v0

    invoke-interface {p1}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 148
    :goto_0
    iget-object v0, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v0}, Lio/requery/sql/av$b;->f(Lio/requery/sql/av$b;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 149
    iget-object v0, p0, Lio/requery/sql/av;->dJK:Lio/requery/sql/av$b;

    invoke-static {v0}, Lio/requery/sql/av$b;->d(Lio/requery/sql/av$b;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/requery/sql/av;->ax(Ljava/lang/String;Ljava/lang/String;)Lio/requery/sql/av;

    goto :goto_1

    .line 151
    :cond_1
    invoke-virtual {p0, p1}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 153
    :goto_1
    invoke-virtual {p0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    return-object p1
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 1

    .line 96
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 81
    iget-object v0, p0, Lio/requery/sql/av;->dJJ:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
