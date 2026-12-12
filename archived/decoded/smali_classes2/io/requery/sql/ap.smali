.class final Lio/requery/sql/ap;
.super Ljava/lang/Object;
.source "ParameterInliner.java"

# interfaces
.implements Ldef/btt;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btt<",
        "[",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field private static final dJB:Ljava/util/regex/Pattern;


# instance fields
.field private dJC:[Ljava/lang/Object;

.field private sql:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "\\?"

    .line 42
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/requery/sql/ap;->dJB:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lio/requery/sql/ap;->sql:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lio/requery/sql/ap;->dJC:[Ljava/lang/Object;

    return-void
.end method

.method private static G(Ljava/util/ArrayList;)Ldef/btr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/ArrayList<",
            "TT;>;)",
            "Ldef/btr<",
            "TT;>;"
        }
    .end annotation

    .line 133
    new-instance v0, Lio/requery/sql/ap$1;

    invoke-direct {v0, p0}, Lio/requery/sql/ap$1;-><init>(Ljava/util/ArrayList;)V

    return-object v0
.end method

.method private b(Ljava/lang/StringBuilder;II)V
    .locals 3

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    :goto_0
    if-ge v1, p3, :cond_1

    const-string v2, "?"

    .line 159
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    if-ge v1, p3, :cond_0

    const-string v2, ", "

    .line 161
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string p3, ")"

    .line 164
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p3, p2, 0x1

    .line 165
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, p3, v0}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public aKu()[Ljava/lang/Object;
    .locals 1

    .line 56
    iget-object v0, p0, Lio/requery/sql/ap;->dJC:[Ljava/lang/Object;

    return-object v0
.end method

.method public aKv()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lio/requery/sql/ap;->sql:Ljava/lang/String;

    return-object v0
.end method

.method aKw()Lio/requery/sql/ap;
    .locals 9

    .line 67
    iget-object v0, p0, Lio/requery/sql/ap;->dJC:[Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lio/requery/sql/ap;->g([Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 70
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lio/requery/sql/ap;->dJC:[Ljava/lang/Object;

    array-length v1, v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 71
    sget-object v1, Lio/requery/sql/ap;->dJB:Ljava/util/regex/Pattern;

    iget-object v2, p0, Lio/requery/sql/ap;->sql:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 72
    :goto_0
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 73
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->start()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 76
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/requery/sql/ap;->sql:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 77
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 80
    iget-object v3, p0, Lio/requery/sql/ap;->dJC:[Ljava/lang/Object;

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    :goto_1
    if-ltz v3, :cond_c

    .line 81
    iget-object v4, p0, Lio/requery/sql/ap;->dJC:[Ljava/lang/Object;

    aget-object v4, v4, v3

    .line 82
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-gt v5, v3, :cond_2

    goto/16 :goto_4

    .line 85
    :cond_2
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 87
    instance-of v6, v4, Ljava/lang/Iterable;

    if-eqz v6, :cond_4

    .line 88
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 89
    check-cast v4, Ljava/lang/Iterable;

    .line 90
    invoke-static {v2}, Lio/requery/sql/ap;->G(Ljava/util/ArrayList;)Ldef/btr;

    move-result-object v7

    .line 91
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 92
    invoke-interface {v7, v8}, Ldef/btr;->accept(Ljava/lang/Object;)V

    goto :goto_2

    .line 94
    :cond_3
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v6

    invoke-direct {p0, v1, v5, v4}, Lio/requery/sql/ap;->b(Ljava/lang/StringBuilder;II)V

    goto/16 :goto_3

    .line 95
    :cond_4
    instance-of v6, v4, [S

    if-eqz v6, :cond_5

    .line 96
    check-cast v4, [S

    .line 97
    invoke-static {v2}, Lio/requery/sql/ap;->G(Ljava/util/ArrayList;)Ldef/btr;

    move-result-object v6

    invoke-static {v4, v6}, Lio/requery/util/a;->a([SLdef/btr;)V

    .line 98
    array-length v4, v4

    invoke-direct {p0, v1, v5, v4}, Lio/requery/sql/ap;->b(Ljava/lang/StringBuilder;II)V

    goto/16 :goto_3

    .line 99
    :cond_5
    instance-of v6, v4, [I

    if-eqz v6, :cond_6

    .line 100
    check-cast v4, [I

    .line 101
    invoke-static {v2}, Lio/requery/sql/ap;->G(Ljava/util/ArrayList;)Ldef/btr;

    move-result-object v6

    invoke-static {v4, v6}, Lio/requery/util/a;->a([ILdef/btr;)V

    .line 102
    array-length v4, v4

    invoke-direct {p0, v1, v5, v4}, Lio/requery/sql/ap;->b(Ljava/lang/StringBuilder;II)V

    goto :goto_3

    .line 103
    :cond_6
    instance-of v6, v4, [J

    if-eqz v6, :cond_7

    .line 104
    check-cast v4, [J

    .line 105
    invoke-static {v2}, Lio/requery/sql/ap;->G(Ljava/util/ArrayList;)Ldef/btr;

    move-result-object v6

    invoke-static {v4, v6}, Lio/requery/util/a;->a([JLdef/btr;)V

    .line 106
    array-length v4, v4

    invoke-direct {p0, v1, v5, v4}, Lio/requery/sql/ap;->b(Ljava/lang/StringBuilder;II)V

    goto :goto_3

    .line 107
    :cond_7
    instance-of v6, v4, [F

    if-eqz v6, :cond_8

    .line 108
    check-cast v4, [F

    .line 109
    invoke-static {v2}, Lio/requery/sql/ap;->G(Ljava/util/ArrayList;)Ldef/btr;

    move-result-object v6

    invoke-static {v4, v6}, Lio/requery/util/a;->a([FLdef/btr;)V

    .line 110
    array-length v4, v4

    invoke-direct {p0, v1, v5, v4}, Lio/requery/sql/ap;->b(Ljava/lang/StringBuilder;II)V

    goto :goto_3

    .line 111
    :cond_8
    instance-of v6, v4, [D

    if-eqz v6, :cond_9

    .line 112
    check-cast v4, [D

    .line 113
    invoke-static {v2}, Lio/requery/sql/ap;->G(Ljava/util/ArrayList;)Ldef/btr;

    move-result-object v6

    invoke-static {v4, v6}, Lio/requery/util/a;->a([DLdef/btr;)V

    .line 114
    array-length v4, v4

    invoke-direct {p0, v1, v5, v4}, Lio/requery/sql/ap;->b(Ljava/lang/StringBuilder;II)V

    goto :goto_3

    .line 115
    :cond_9
    instance-of v6, v4, [Z

    if-eqz v6, :cond_a

    .line 116
    check-cast v4, [Z

    .line 117
    invoke-static {v2}, Lio/requery/sql/ap;->G(Ljava/util/ArrayList;)Ldef/btr;

    move-result-object v6

    invoke-static {v4, v6}, Lio/requery/util/a;->a([ZLdef/btr;)V

    .line 118
    array-length v4, v4

    invoke-direct {p0, v1, v5, v4}, Lio/requery/sql/ap;->b(Ljava/lang/StringBuilder;II)V

    goto :goto_3

    .line 119
    :cond_a
    instance-of v6, v4, [Ljava/lang/Object;

    if-eqz v6, :cond_b

    .line 120
    check-cast v4, [Ljava/lang/Object;

    .line 121
    invoke-static {v2}, Lio/requery/sql/ap;->G(Ljava/util/ArrayList;)Ldef/btr;

    move-result-object v6

    invoke-static {v4, v6}, Lio/requery/util/a;->a([Ljava/lang/Object;Ldef/btr;)V

    .line 122
    array-length v4, v4

    invoke-direct {p0, v1, v5, v4}, Lio/requery/sql/ap;->b(Ljava/lang/StringBuilder;II)V

    goto :goto_3

    :cond_b
    const/4 v5, 0x0

    .line 124
    invoke-virtual {v2, v5, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_3
    add-int/lit8 v3, v3, -0x1

    goto/16 :goto_1

    .line 127
    :cond_c
    :goto_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/ap;->sql:Ljava/lang/String;

    .line 128
    invoke-virtual {v2}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/ap;->dJC:[Ljava/lang/Object;

    return-object p0
.end method

.method public g([Ljava/lang/Object;)Z
    .locals 5

    .line 144
    iget-object p1, p0, Lio/requery/sql/ap;->dJC:[Ljava/lang/Object;

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p1, v2

    .line 145
    instance-of v4, v3, Ljava/lang/Iterable;

    if-nez v4, :cond_1

    if-eqz v3, :cond_0

    .line 146
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->isArray()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 40
    check-cast p1, [Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lio/requery/sql/ap;->g([Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
