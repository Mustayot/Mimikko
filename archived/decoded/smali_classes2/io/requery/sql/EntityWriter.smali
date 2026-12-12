.class Lio/requery/sql/EntityWriter;
.super Ljava/lang/Object;
.source "EntityWriter.java"

# interfaces
.implements Lio/requery/sql/ao;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/requery/sql/EntityWriter$Cascade;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:TS;S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/sql/ao<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final cache:Lio/requery/f;

.field private final dCW:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dCX:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "TE;",
            "Lio/requery/proxy/i<",
            "TE;>;>;"
        }
    .end annotation
.end field

.field private final dFa:Z

.field private final dFb:Z

.field private final dFo:Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/a<",
            "TE;*>;"
        }
    .end annotation
.end field

.field private final dIA:Lio/requery/sql/s;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/s<",
            "TS;>;"
        }
    .end annotation
.end field

.field private final dIB:Lio/requery/ae;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/ae<",
            "TS;>;"
        }
    .end annotation
.end field

.field private final dIM:Z

.field private final dIN:Z

.field private final dIO:I

.field private final dIP:Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/a<",
            "TE;*>;"
        }
    .end annotation
.end field

.field private final dIQ:[Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lio/requery/meta/a<",
            "TE;*>;"
        }
    .end annotation
.end field

.field private final dIR:[Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lio/requery/meta/a<",
            "TE;*>;"
        }
    .end annotation
.end field

.field private final dIS:[Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lio/requery/meta/a<",
            "TE;*>;"
        }
    .end annotation
.end field

.field private final dIT:[Ljava/lang/String;

.field private final dIU:Z

.field private final entityClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final mapping:Lio/requery/sql/ak;

.field private final model:Lio/requery/meta/f;


# direct methods
.method constructor <init>(Lio/requery/meta/r;Lio/requery/sql/s;Lio/requery/ae;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "TE;>;",
            "Lio/requery/sql/s<",
            "TS;>;",
            "Lio/requery/ae<",
            "TS;>;)V"
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/r;

    iput-object v0, p0, Lio/requery/sql/EntityWriter;->dCW:Lio/requery/meta/r;

    .line 96
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/sql/s;

    iput-object p2, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    .line 97
    invoke-static {p3}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/ae;

    iput-object p2, p0, Lio/requery/sql/EntityWriter;->dIB:Lio/requery/ae;

    .line 98
    iget-object p2, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {p2}, Lio/requery/sql/s;->aJH()Lio/requery/f;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/EntityWriter;->cache:Lio/requery/f;

    .line 99
    iget-object p2, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {p2}, Lio/requery/sql/s;->aJK()Lio/requery/meta/f;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/EntityWriter;->model:Lio/requery/meta/f;

    .line 100
    iget-object p2, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {p2}, Lio/requery/sql/s;->aJJ()Lio/requery/sql/ak;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    .line 106
    invoke-interface {p1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v0, 0x0

    move-object v2, v0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/meta/a;

    .line 107
    invoke-interface {v4}, Lio/requery/meta/a;->aGS()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Lio/requery/meta/a;->aGQ()Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v0, 0x1

    .line 110
    :cond_1
    invoke-interface {v4}, Lio/requery/meta/a;->aGW()Z

    move-result v6

    if-eqz v6, :cond_2

    move-object v2, v4

    .line 113
    :cond_2
    invoke-interface {v4}, Lio/requery/meta/a;->aGP()Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v1, 0x1

    .line 116
    :cond_3
    invoke-interface {v4}, Lio/requery/meta/a;->aGx()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    .line 120
    :cond_4
    iput-boolean v0, p0, Lio/requery/sql/EntityWriter;->dIM:Z

    .line 121
    iput-boolean v1, p0, Lio/requery/sql/EntityWriter;->dIN:Z

    .line 122
    iput-object v2, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    .line 123
    iput-boolean v3, p0, Lio/requery/sql/EntityWriter;->dIU:Z

    .line 124
    invoke-interface {p1}, Lio/requery/meta/r;->aHf()Lio/requery/meta/a;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/EntityWriter;->dFo:Lio/requery/meta/a;

    .line 125
    invoke-interface {p1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result p2

    iput p2, p0, Lio/requery/sql/EntityWriter;->dIO:I

    .line 126
    invoke-interface {p1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object p2

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 128
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/meta/a;

    .line 129
    invoke-interface {v3}, Lio/requery/meta/a;->aGQ()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 130
    invoke-interface {v3}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 133
    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lio/requery/sql/EntityWriter;->dIT:[Ljava/lang/String;

    .line 134
    invoke-interface {p1}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    .line 135
    invoke-interface {p1}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/EntityWriter;->dCX:Ldef/bts;

    .line 136
    invoke-interface {p1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-interface {p1}, Lio/requery/meta/r;->xU()Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_2

    :cond_7
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p0, Lio/requery/sql/EntityWriter;->dFa:Z

    .line 137
    invoke-interface {p1}, Lio/requery/meta/r;->aHc()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/sql/EntityWriter;->dFb:Z

    .line 139
    new-instance v0, Lio/requery/sql/EntityWriter$1;

    invoke-direct {v0, p0}, Lio/requery/sql/EntityWriter$1;-><init>(Lio/requery/sql/EntityWriter;)V

    .line 151
    invoke-interface {p1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v1

    invoke-static {v1, v0}, Lio/requery/sql/a;->a(Ljava/util/Collection;Ldef/btt;)[Lio/requery/meta/a;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/EntityWriter;->dIQ:[Lio/requery/meta/a;

    .line 152
    invoke-interface {p1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lio/requery/sql/EntityWriter$4;

    invoke-direct {v1, p0}, Lio/requery/sql/EntityWriter$4;-><init>(Lio/requery/sql/EntityWriter;)V

    invoke-static {v0, v1}, Lio/requery/sql/a;->a(Ljava/util/Collection;Ldef/btt;)[Lio/requery/meta/a;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/EntityWriter;->dIS:[Lio/requery/meta/a;

    .line 161
    iget v0, p0, Lio/requery/sql/EntityWriter;->dIO:I

    if-nez v0, :cond_8

    .line 162
    invoke-interface {p1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result p2

    invoke-static {p2}, Lio/requery/sql/a;->qJ(I)[Lio/requery/meta/a;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/EntityWriter;->dIR:[Lio/requery/meta/a;

    .line 163
    invoke-interface {p1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object p1

    iget-object p2, p0, Lio/requery/sql/EntityWriter;->dIR:[Lio/requery/meta/a;

    invoke-interface {p1, p2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    goto :goto_5

    :cond_8
    if-eqz v2, :cond_9

    goto :goto_3

    :cond_9
    const/4 v5, 0x0

    .line 166
    :goto_3
    iget p1, p0, Lio/requery/sql/EntityWriter;->dIO:I

    add-int/2addr p1, v5

    invoke-static {p1}, Lio/requery/sql/a;->qJ(I)[Lio/requery/meta/a;

    move-result-object p1

    iput-object p1, p0, Lio/requery/sql/EntityWriter;->dIR:[Lio/requery/meta/a;

    .line 168
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/meta/a;

    .line 169
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIR:[Lio/requery/meta/a;

    add-int/lit8 v1, p3, 0x1

    aput-object p2, v0, p3

    move p3, v1

    goto :goto_4

    :cond_a
    if-eqz v5, :cond_b

    .line 172
    iget-object p1, p0, Lio/requery/sql/EntityWriter;->dIR:[Lio/requery/meta/a;

    aput-object v2, p1, p3

    :cond_b
    :goto_5
    return-void
.end method

.method private H(Ljava/lang/Iterable;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TE;>;)V"
        }
    .end annotation

    .line 989
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aJF()I

    move-result v0

    .line 990
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 992
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 993
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 994
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v0, :cond_5

    .line 995
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 996
    iget-object v3, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    const/4 v4, 0x1

    invoke-interface {v3, v2, v4}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v3

    .line 997
    iget-object v5, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    if-nez v5, :cond_4

    iget v5, p0, Lio/requery/sql/EntityWriter;->dIO:I

    if-le v5, v4, :cond_1

    goto :goto_2

    .line 1002
    :cond_1
    iget-object v4, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v4}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Lio/requery/sql/j;->e(Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 1003
    invoke-direct {p0, v2, v3}, Lio/requery/sql/EntityWriter;->m(Ljava/lang/Object;Lio/requery/proxy/i;)Z

    move-result v4

    .line 1005
    invoke-virtual {v3}, Lio/requery/proxy/i;->aHz()Ljava/lang/Object;

    move-result-object v5

    .line 1006
    iget-boolean v6, p0, Lio/requery/sql/EntityWriter;->dFa:Z

    if-eqz v6, :cond_2

    .line 1007
    iget-object v6, p0, Lio/requery/sql/EntityWriter;->cache:Lio/requery/f;

    iget-object v7, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-interface {v6, v7, v5}, Lio/requery/f;->g(Ljava/lang/Class;Ljava/lang/Object;)V

    :cond_2
    if-nez v4, :cond_3

    .line 1010
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1012
    :cond_3
    invoke-virtual {v3}, Lio/requery/proxy/i;->aHB()V

    .line 1013
    iget-object v4, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v4}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Lio/requery/sql/j;->f(Ljava/lang/Object;Lio/requery/proxy/i;)V

    goto :goto_1

    .line 1000
    :cond_4
    :goto_2
    invoke-virtual {p0, v2, v3}, Lio/requery/sql/EntityWriter;->l(Ljava/lang/Object;Lio/requery/proxy/i;)V

    goto :goto_1

    .line 1017
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 1018
    iget-object v2, p0, Lio/requery/sql/EntityWriter;->dIB:Lio/requery/ae;

    iget-object v3, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-interface {v2, v3}, Lio/requery/ae;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object v2

    .line 1019
    iget-object v3, p0, Lio/requery/sql/EntityWriter;->dCW:Lio/requery/meta/r;

    invoke-interface {v3}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/meta/a;

    .line 1020
    invoke-static {v4}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v4

    .line 1021
    invoke-interface {v4, v1}, Lio/requery/meta/n;->g(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/query/f;

    invoke-interface {v2, v4}, Lio/requery/query/h;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    goto :goto_3

    .line 1023
    :cond_6
    invoke-interface {v2}, Lio/requery/query/h;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/an;

    invoke-interface {v2}, Lio/requery/query/an;->value()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1024
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ne v2, v3, :cond_7

    goto/16 :goto_0

    .line 1025
    :cond_7
    new-instance p1, Lio/requery/sql/ba;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    int-to-long v2, v2

    invoke-direct {p1, v0, v1, v2, v3}, Lio/requery/sql/ba;-><init>(JJ)V

    throw p1

    :cond_8
    return-void
.end method

.method private a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Ldef/btt;Ldef/btt;)I
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/sql/EntityWriter$Cascade;",
            "Ldef/btt<",
            "Lio/requery/meta/a<",
            "TE;*>;>;",
            "Ldef/btt<",
            "Lio/requery/meta/a<",
            "TE;*>;>;)I"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p5

    .line 552
    iget-object v0, v8, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Lio/requery/sql/j;->a(Ljava/lang/Object;Lio/requery/proxy/i;)V

    if-nez p4, :cond_3

    .line 556
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 557
    iget-object v1, v8, Lio/requery/sql/EntityWriter;->dIQ:[Lio/requery/meta/a;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 558
    iget-boolean v5, v8, Lio/requery/sql/EntityWriter;->dFb:Z

    if-nez v5, :cond_0

    invoke-virtual {v10, v4}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v5

    sget-object v6, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    if-ne v5, v6, :cond_1

    .line 559
    :cond_0
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 562
    :cond_2
    new-instance v1, Lio/requery/sql/EntityWriter$11;

    invoke-direct {v1, v8, v0}, Lio/requery/sql/EntityWriter$11;-><init>(Lio/requery/sql/EntityWriter;Ljava/util/List;)V

    move-object v14, v1

    goto :goto_1

    :cond_3
    move-object/from16 v14, p4

    .line 570
    :goto_1
    iget-object v0, v8, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    const/4 v15, 0x1

    if-eqz v0, :cond_4

    const/16 v16, 0x1

    goto :goto_2

    :cond_4
    const/16 v16, 0x0

    :goto_2
    const/4 v7, 0x0

    if-eqz v16, :cond_5

    .line 571
    invoke-direct {v8, v10, v14}, Lio/requery/sql/EntityWriter;->a(Lio/requery/proxy/i;Ldef/btt;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    goto :goto_3

    :cond_5
    move-object v6, v7

    .line 574
    :goto_3
    new-instance v5, Lio/requery/sql/EntityWriter$2;

    iget-object v2, v8, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    const/4 v3, 0x0

    move-object v0, v5

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move-object v13, v5

    move-object v5, v14

    move-object/from16 v17, v6

    move-object/from16 v7, p2

    invoke-direct/range {v0 .. v7}, Lio/requery/sql/EntityWriter$2;-><init>(Lio/requery/sql/EntityWriter;Lio/requery/sql/bb;Lio/requery/sql/ad;Ljava/lang/Object;Ldef/btt;Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 601
    new-instance v0, Lio/requery/query/element/k;

    sget-object v1, Lio/requery/query/element/QueryType;->UPDATE:Lio/requery/query/element/QueryType;

    iget-object v2, v8, Lio/requery/sql/EntityWriter;->model:Lio/requery/meta/f;

    invoke-direct {v0, v1, v2, v13}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    .line 602
    new-array v1, v15, [Ljava/lang/Class;

    iget-object v2, v8, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lio/requery/query/element/k;->b([Ljava/lang/Class;)Lio/requery/query/element/k;

    .line 604
    iget-object v1, v8, Lio/requery/sql/EntityWriter;->dIQ:[Lio/requery/meta/a;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_4
    if-ge v3, v2, :cond_8

    aget-object v5, v1, v3

    .line 605
    invoke-interface {v14, v5}, Ldef/btt;->test(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    const/4 v7, 0x0

    goto :goto_6

    .line 609
    :cond_6
    invoke-direct {v8, v10, v5}, Lio/requery/sql/EntityWriter;->d(Lio/requery/proxy/i;Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_7

    .line 610
    iget-boolean v7, v8, Lio/requery/sql/EntityWriter;->dFb:Z

    if-nez v7, :cond_7

    .line 611
    invoke-interface {v5}, Lio/requery/meta/a;->aGu()Ljava/util/Set;

    move-result-object v7

    sget-object v13, Lio/requery/CascadeAction;->NONE:Lio/requery/CascadeAction;

    invoke-interface {v7, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    .line 612
    sget-object v7, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v10, v5, v7}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    const/4 v7, 0x0

    .line 613
    invoke-direct {v8, v11, v6, v7}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;)V

    goto :goto_5

    :cond_7
    const/4 v7, 0x0

    .line 615
    :goto_5
    check-cast v5, Lio/requery/query/l;

    invoke-virtual {v0, v5, v7}, Lio/requery/query/element/k;->b(Lio/requery/query/l;Ljava/lang/Object;)Lio/requery/query/aw;

    add-int/lit8 v4, v4, 0x1

    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_8
    const/4 v1, -0x1

    if-lez v4, :cond_e

    .line 620
    iget-object v1, v8, Lio/requery/sql/EntityWriter;->dFo:Lio/requery/meta/a;

    if-eqz v1, :cond_9

    .line 621
    iget-object v1, v8, Lio/requery/sql/EntityWriter;->dFo:Lio/requery/meta/a;

    invoke-static {v1}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v1

    const-string v2, "?"

    invoke-interface {v1, v2}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-virtual {v0, v1}, Lio/requery/query/element/k;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    goto :goto_8

    .line 623
    :cond_9
    iget-object v1, v8, Lio/requery/sql/EntityWriter;->dIR:[Lio/requery/meta/a;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v2, :cond_b

    aget-object v4, v1, v3

    .line 624
    iget-object v5, v8, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    if-eq v4, v5, :cond_a

    .line 625
    invoke-static {v4}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v4

    const-string v5, "?"

    invoke-interface {v4, v5}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/query/f;

    invoke-virtual {v0, v4}, Lio/requery/query/element/k;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_b
    :goto_8
    if-eqz v16, :cond_c

    move-object/from16 v7, v17

    .line 630
    invoke-direct {v8, v0, v7}, Lio/requery/sql/EntityWriter;->a(Lio/requery/query/ax;Ljava/lang/Object;)V

    .line 632
    :cond_c
    invoke-virtual {v0}, Lio/requery/query/element/k;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/an;

    invoke-interface {v0}, Lio/requery/query/an;->value()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 633
    iget-object v0, v8, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    iget-object v2, v8, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-interface {v0, v2}, Lio/requery/sql/s;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v0

    .line 634
    invoke-virtual {v10, v0}, Lio/requery/proxy/i;->a(Lio/requery/proxy/z;)V

    if-eqz v16, :cond_d

    .line 636
    invoke-direct/range {p0 .. p0}, Lio/requery/sql/EntityWriter;->aKo()Z

    move-result v2

    if-eqz v2, :cond_d

    .line 637
    new-array v2, v15, [Lio/requery/meta/a;

    iget-object v3, v8, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v9, v10, v2}, Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)Ljava/lang/Object;

    :cond_d
    if-lez v1, :cond_f

    .line 640
    invoke-direct {v8, v11, v9, v10, v12}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;Ldef/btt;)V

    goto :goto_9

    .line 643
    :cond_e
    invoke-direct {v8, v11, v9, v10, v12}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;Ldef/btt;)V

    .line 645
    :cond_f
    :goto_9
    iget-object v0, v8, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Lio/requery/sql/j;->b(Ljava/lang/Object;Lio/requery/proxy/i;)V

    return v1
.end method

.method private a(Lio/requery/proxy/i;Ldef/btt;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Ldef/btt<",
            "Lio/requery/meta/a<",
            "TE;*>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 819
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIQ:[Lio/requery/meta/a;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    .line 820
    iget-object v6, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    if-eq v5, v6, :cond_0

    invoke-interface {p2, v5}, Ldef/btt;->test(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 825
    :cond_1
    :goto_1
    iget-object p2, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    invoke-virtual {p1, p2, v4}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object p2

    if-eqz v2, :cond_3

    if-eqz p2, :cond_2

    .line 830
    invoke-direct {p0, p1}, Lio/requery/sql/EntityWriter;->c(Lio/requery/proxy/i;)V

    goto :goto_2

    .line 828
    :cond_2
    new-instance p2, Lio/requery/sql/am;

    invoke-direct {p2, p1}, Lio/requery/sql/am;-><init>(Lio/requery/proxy/i;)V

    throw p2

    :cond_3
    :goto_2
    return-object p2
.end method

.method private a(ILjava/lang/Object;Lio/requery/proxy/i;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;",
            "Lio/requery/proxy/i<",
            "TE;>;)V"
        }
    .end annotation

    if-eqz p3, :cond_1

    .line 178
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    new-instance p1, Lio/requery/sql/an;

    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    invoke-virtual {p3, v0}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lio/requery/sql/an;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    throw p1

    :cond_1
    :goto_0
    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    return-void

    .line 181
    :cond_2
    new-instance p2, Lio/requery/sql/ba;

    const-wide/16 v0, 0x1

    int-to-long v2, p1

    invoke-direct {p2, v0, v1, v2, v3}, Lio/requery/sql/ba;-><init>(JJ)V

    throw p2
.end method

.method private a(Lio/requery/meta/a;Lio/requery/proxy/ac;Ljava/sql/ResultSet;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;",
            "Lio/requery/proxy/ac<",
            "TE;>;",
            "Ljava/sql/ResultSet;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 320
    invoke-interface {p1}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v0

    .line 324
    :try_start_0
    invoke-interface {p3, v0}, Ljava/sql/ResultSet;->findColumn(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x1

    .line 327
    :goto_0
    invoke-interface {p1}, Lio/requery/meta/a;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 328
    sget-object v1, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    invoke-interface {p1}, Lio/requery/meta/a;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v2

    invoke-virtual {v2}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    .line 334
    :pswitch_0
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    invoke-interface {v1, p3, v0}, Lio/requery/sql/ak;->g(Ljava/sql/ResultSet;I)J

    move-result-wide v0

    .line 335
    sget-object p3, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p2, p1, v0, v1, p3}, Lio/requery/proxy/ac;->setLong(Lio/requery/meta/a;JLio/requery/proxy/PropertyState;)V

    goto :goto_1

    .line 330
    :pswitch_1
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    invoke-interface {v1, p3, v0}, Lio/requery/sql/ak;->f(Ljava/sql/ResultSet;I)I

    move-result p3

    .line 331
    sget-object v0, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p2, p1, p3, v0}, Lio/requery/proxy/ac;->setInt(Lio/requery/meta/a;ILio/requery/proxy/PropertyState;)V

    goto :goto_1

    .line 339
    :cond_0
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    move-object v2, p1

    check-cast v2, Lio/requery/query/l;

    invoke-interface {v1, v2, p3, v0}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 343
    sget-object v0, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p2, p1, p3, v0}, Lio/requery/proxy/ac;->setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    :goto_1
    return-void

    .line 341
    :cond_1
    new-instance p1, Lio/requery/sql/al;

    invoke-direct {p1}, Lio/requery/sql/al;-><init>()V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Lio/requery/proxy/ac;Ljava/sql/ResultSet;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/ac<",
            "TE;>;",
            "Ljava/sql/ResultSet;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 306
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dFo:Lio/requery/meta/a;

    if-eqz v0, :cond_0

    .line 307
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dFo:Lio/requery/meta/a;

    invoke-direct {p0, v0, p1, p2}, Lio/requery/sql/EntityWriter;->a(Lio/requery/meta/a;Lio/requery/proxy/ac;Ljava/sql/ResultSet;)V

    goto :goto_1

    .line 309
    :cond_0
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    .line 310
    invoke-direct {p0, v1, p1, p2}, Lio/requery/sql/EntityWriter;->a(Lio/requery/meta/a;Lio/requery/proxy/ac;Ljava/sql/ResultSet;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private a(Lio/requery/proxy/i;Lio/requery/meta/a;Ljava/sql/PreparedStatement;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;*>;",
            "Ljava/sql/PreparedStatement;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 378
    sget-object v0, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    invoke-interface {p2}, Lio/requery/meta/a;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v1

    invoke-virtual {v1}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 404
    :pswitch_0
    invoke-virtual {p1, p2}, Lio/requery/proxy/i;->i(Lio/requery/meta/a;)D

    move-result-wide p1

    .line 405
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p3, p4, p1, p2}, Lio/requery/sql/ak;->a(Ljava/sql/PreparedStatement;ID)V

    goto :goto_0

    .line 400
    :pswitch_1
    invoke-virtual {p1, p2}, Lio/requery/proxy/i;->h(Lio/requery/meta/a;)F

    move-result p1

    .line 401
    iget-object p2, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    invoke-interface {p2, p3, p4, p1}, Lio/requery/sql/ak;->a(Ljava/sql/PreparedStatement;IF)V

    goto :goto_0

    .line 396
    :pswitch_2
    invoke-virtual {p1, p2}, Lio/requery/proxy/i;->j(Lio/requery/meta/a;)Z

    move-result p1

    .line 397
    iget-object p2, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    invoke-interface {p2, p3, p4, p1}, Lio/requery/sql/ak;->a(Ljava/sql/PreparedStatement;IZ)V

    goto :goto_0

    .line 384
    :pswitch_3
    invoke-virtual {p1, p2}, Lio/requery/proxy/i;->f(Lio/requery/meta/a;)S

    move-result p1

    .line 385
    iget-object p2, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    invoke-interface {p2, p3, p4, p1}, Lio/requery/sql/ak;->a(Ljava/sql/PreparedStatement;IS)V

    goto :goto_0

    .line 380
    :pswitch_4
    invoke-virtual {p1, p2}, Lio/requery/proxy/i;->g(Lio/requery/meta/a;)B

    move-result p1

    .line 381
    iget-object p2, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    invoke-interface {p2, p3, p4, p1}, Lio/requery/sql/ak;->a(Ljava/sql/PreparedStatement;IB)V

    goto :goto_0

    .line 392
    :pswitch_5
    invoke-virtual {p1, p2}, Lio/requery/proxy/i;->e(Lio/requery/meta/a;)J

    move-result-wide p1

    .line 393
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p3, p4, p1, p2}, Lio/requery/sql/ak;->a(Ljava/sql/PreparedStatement;IJ)V

    goto :goto_0

    .line 388
    :pswitch_6
    invoke-virtual {p1, p2}, Lio/requery/proxy/i;->d(Lio/requery/meta/a;)I

    move-result p1

    .line 389
    iget-object p2, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    invoke-interface {p2, p3, p4, p1}, Lio/requery/sql/ak;->a(Ljava/sql/PreparedStatement;II)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Lio/requery/proxy/i;Ljava/lang/Object;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;TS;)V"
        }
    .end annotation

    .line 1046
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIS:[Lio/requery/meta/a;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 1047
    invoke-virtual {p1, v4, v2}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v5

    .line 1048
    sget-object v6, Lio/requery/sql/EntityWriter$3;->dFq:[I

    invoke-interface {v4}, Lio/requery/meta/a;->aGt()Lio/requery/meta/Cardinality;

    move-result-object v7

    invoke-virtual {v7}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v7

    aget v6, v6, v7

    packed-switch v6, :pswitch_data_0

    goto :goto_1

    .line 1057
    :pswitch_0
    instance-of v4, v5, Ljava/util/Collection;

    if-eqz v4, :cond_0

    .line 1058
    check-cast v5, Ljava/util/Collection;

    .line 1059
    invoke-interface {v5, p2}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1060
    :cond_0
    instance-of v4, v5, Lio/requery/query/ab;

    if-eqz v4, :cond_1

    .line 1062
    check-cast v5, Lio/requery/query/ab;

    .line 1063
    invoke-interface {v5, p2}, Lio/requery/query/ab;->remove(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_1
    if-ne v5, p2, :cond_1

    const/4 v5, 0x0

    .line 1052
    sget-object v6, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p1, v4, v5, v6}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private a(Lio/requery/query/ax;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/ax<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 650
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    invoke-static {v0}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v0

    .line 651
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v1}, Lio/requery/sql/s;->aJL()Lio/requery/sql/aq;

    move-result-object v1

    invoke-interface {v1}, Lio/requery/sql/aq;->aKI()Lio/requery/sql/bt;

    move-result-object v1

    .line 652
    invoke-interface {v1}, Lio/requery/sql/bt;->aKW()Ljava/lang/String;

    move-result-object v2

    .line 653
    invoke-interface {v1}, Lio/requery/sql/bt;->aKV()Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v2, :cond_0

    .line 654
    invoke-interface {v0, v2}, Lio/requery/meta/n;->mp(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/m;

    .line 655
    invoke-virtual {v0, p2}, Lio/requery/query/m;->ce(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/requery/query/ax;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    goto :goto_0

    .line 657
    :cond_0
    invoke-interface {v0, p2}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {p1, p2}, Lio/requery/query/ax;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    :goto_0
    return-void
.end method

.method private a(Lio/requery/sql/EntityWriter$Cascade;Lio/requery/proxy/i;Lio/requery/meta/a;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/EntityWriter$Cascade;",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;*>;)V"
        }
    .end annotation

    .line 927
    invoke-direct {p0, p2, p3}, Lio/requery/sql/EntityWriter;->d(Lio/requery/proxy/i;Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 928
    invoke-virtual {p2, p3}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v1

    sget-object v2, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    if-ne v1, v2, :cond_0

    .line 929
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v1

    .line 930
    invoke-virtual {v1}, Lio/requery/proxy/i;->aHA()Z

    move-result v1

    if-nez v1, :cond_0

    .line 931
    sget-object v1, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p2, p3, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    const/4 p2, 0x0

    .line 932
    invoke-direct {p0, p1, v0, p2}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;)V

    :cond_0
    return-void
.end method

.method private a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/meta/a;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/EntityWriter$Cascade;",
            "TS;",
            "Lio/requery/meta/a;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 837
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v0

    .line 838
    invoke-interface {p3}, Lio/requery/meta/a;->aGF()Ldef/btu;

    move-result-object v1

    invoke-static {v1}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v1

    .line 839
    sget-object v2, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v0, v1, p4, v2}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    .line 840
    invoke-interface {p3}, Lio/requery/meta/a;->aGu()Ljava/util/Set;

    move-result-object p3

    sget-object p4, Lio/requery/CascadeAction;->SAVE:Lio/requery/CascadeAction;

    invoke-interface {p3, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 841
    invoke-direct {p0, p1, p2, v0}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;)V

    goto :goto_0

    .line 843
    :cond_0
    sget-object p1, Lio/requery/sql/EntityWriter$Cascade;->UPDATE:Lio/requery/sql/EntityWriter$Cascade;

    invoke-direct {p0, p1, p2, v0}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;)V

    :goto_0
    return-void
.end method

.method private a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:TS;>(",
            "Lio/requery/sql/EntityWriter$Cascade;",
            "TU;",
            "Lio/requery/proxy/i<",
            "TU;>;)V"
        }
    .end annotation

    if-eqz p2, :cond_4

    if-nez p3, :cond_0

    .line 940
    iget-object p3, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    const/4 v0, 0x0

    invoke-interface {p3, p2, v0}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object p3

    :cond_0
    move-object v2, p3

    .line 942
    iget-object p3, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-virtual {v2}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v0

    invoke-interface {p3, v0}, Lio/requery/sql/s;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v0

    .line 943
    sget-object p3, Lio/requery/sql/EntityWriter$Cascade;->AUTO:Lio/requery/sql/EntityWriter$Cascade;

    if-ne p1, p3, :cond_2

    .line 944
    invoke-virtual {v2}, Lio/requery/proxy/i;->aHA()Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lio/requery/sql/EntityWriter$Cascade;->UPDATE:Lio/requery/sql/EntityWriter$Cascade;

    goto :goto_0

    :cond_1
    sget-object p1, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    :cond_2
    :goto_0
    move-object v3, p1

    .line 946
    sget-object p1, Lio/requery/sql/EntityWriter$3;->dIZ:[I

    invoke-virtual {v3}, Lio/requery/sql/EntityWriter$Cascade;->ordinal()I

    move-result p3

    aget p1, p1, p3

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    .line 960
    :pswitch_0
    invoke-virtual {v0, p2, v2}, Lio/requery/sql/EntityWriter;->j(Ljava/lang/Object;Lio/requery/proxy/i;)V

    goto :goto_1

    :pswitch_1
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p2

    .line 951
    invoke-direct/range {v0 .. v5}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Ldef/btt;Ldef/btt;)I

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 956
    :cond_3
    new-instance p2, Lio/requery/sql/ba;

    const-wide/16 v0, 0x1

    int-to-long v2, p1

    invoke-direct {p2, v0, v1, v2, v3}, Lio/requery/sql/ba;-><init>(JJ)V

    throw p2

    :pswitch_2
    const/4 p1, 0x0

    .line 948
    invoke-virtual {v0, p2, v2, v3, p1}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Lio/requery/sql/ac;)V

    :cond_4
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;Ldef/btt;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/EntityWriter$Cascade;",
            "TE;",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Ldef/btt<",
            "Lio/requery/meta/a<",
            "TE;*>;>;)V"
        }
    .end annotation

    .line 663
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIS:[Lio/requery/meta/a;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    if-eqz p4, :cond_0

    .line 664
    invoke-interface {p4, v3}, Ldef/btt;->test(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    :cond_0
    iget-boolean v4, p0, Lio/requery/sql/EntityWriter;->dFb:Z

    if-nez v4, :cond_1

    .line 665
    invoke-virtual {p3, v3}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v4

    sget-object v5, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    if-ne v4, v5, :cond_2

    .line 666
    :cond_1
    invoke-direct {p0, p1, p2, p3, v3}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/meta/a;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/meta/a;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/EntityWriter$Cascade;",
            "TE;",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;*>;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    .line 674
    sget-object v5, Lio/requery/sql/EntityWriter$3;->dFq:[I

    invoke-interface/range {p4 .. p4}, Lio/requery/meta/a;->aGt()Lio/requery/meta/Cardinality;

    move-result-object v6

    invoke-virtual {v6}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v8, 0x0

    packed-switch v5, :pswitch_data_0

    move-object v7, v2

    goto/16 :goto_8

    .line 712
    :pswitch_0
    invoke-interface/range {p4 .. p4}, Lio/requery/meta/a;->aGM()Ljava/lang/Class;

    move-result-object v5

    if-eqz v5, :cond_b

    .line 716
    iget-object v9, v0, Lio/requery/sql/EntityWriter;->model:Lio/requery/meta/f;

    invoke-interface {v9, v5}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v5

    .line 719
    invoke-interface {v5}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    :cond_0
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lio/requery/meta/a;

    .line 720
    invoke-interface {v12}, Lio/requery/meta/a;->aGM()Ljava/lang/Class;

    move-result-object v13

    if-eqz v13, :cond_0

    if-nez v10, :cond_1

    .line 722
    iget-object v14, v0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-virtual {v14, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v14

    if-eqz v14, :cond_1

    .line 723
    invoke-static {v12}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v10

    goto :goto_0

    .line 724
    :cond_1
    invoke-interface/range {p4 .. p4}, Lio/requery/meta/a;->aGA()Ljava/lang/Class;

    move-result-object v14

    if-eqz v14, :cond_0

    .line 725
    invoke-interface/range {p4 .. p4}, Lio/requery/meta/a;->aGA()Ljava/lang/Class;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_0

    .line 726
    invoke-static {v12}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v11

    goto :goto_0

    .line 730
    :cond_2
    invoke-static {v10}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 731
    invoke-static {v11}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 732
    invoke-interface {v10}, Lio/requery/meta/n;->aGL()Ldef/btu;

    move-result-object v9

    invoke-static {v9}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v9

    .line 733
    invoke-interface {v11}, Lio/requery/meta/n;->aGL()Ldef/btu;

    move-result-object v12

    invoke-static {v12}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v12

    .line 736
    invoke-virtual {v3, v4, v8}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v13

    .line 737
    move-object v14, v13

    check-cast v14, Ljava/lang/Iterable;

    .line 738
    instance-of v15, v13, Lio/requery/util/j;

    if-eqz v15, :cond_3

    .line 740
    check-cast v13, Lio/requery/util/j;

    .line 741
    invoke-interface {v13}, Lio/requery/util/j;->aIm()Lio/requery/util/e;

    move-result-object v13

    check-cast v13, Lio/requery/proxy/c;

    if-eqz v13, :cond_4

    .line 743
    invoke-virtual {v13}, Lio/requery/proxy/c;->aHp()Ljava/util/Collection;

    move-result-object v14

    goto :goto_1

    :cond_3
    const/4 v13, 0x0

    .line 746
    :cond_4
    :goto_1
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_2
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 747
    invoke-interface {v5}, Lio/requery/meta/r;->aHi()Ldef/btu;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v17, v14

    .line 748
    iget-object v14, v0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v14, v7, v8}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v14

    .line 749
    iget-object v2, v0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v2, v6, v8}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v2

    .line 751
    invoke-interface/range {p4 .. p4}, Lio/requery/meta/a;->aGu()Ljava/util/Set;

    move-result-object v8

    sget-object v4, Lio/requery/CascadeAction;->SAVE:Lio/requery/CascadeAction;

    invoke-interface {v8, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 752
    invoke-direct {v0, v1, v6, v2}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;)V

    :cond_5
    const/4 v4, 0x0

    .line 754
    invoke-virtual {v3, v9, v4}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v6

    .line 755
    invoke-virtual {v2, v12, v4}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v2

    .line 757
    sget-object v4, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v14, v10, v6, v4}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    .line 758
    sget-object v4, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v14, v11, v2, v4}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    if-eqz v15, :cond_6

    .line 760
    sget-object v2, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    if-ne v1, v2, :cond_6

    sget-object v2, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    goto :goto_3

    :cond_6
    sget-object v2, Lio/requery/sql/EntityWriter$Cascade;->INSERT:Lio/requery/sql/EntityWriter$Cascade;

    :goto_3
    const/4 v4, 0x0

    .line 762
    invoke-direct {v0, v2, v7, v4}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;)V

    move-object/from16 v14, v17

    move-object/from16 v2, p2

    move-object/from16 v4, p4

    const/4 v8, 0x0

    goto :goto_2

    :cond_7
    if-eqz v13, :cond_a

    const/4 v1, 0x0

    .line 765
    invoke-virtual {v3, v9, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v2

    .line 766
    invoke-virtual {v13}, Lio/requery/proxy/c;->aHq()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 767
    iget-object v7, v0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v7, v6, v1}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v6

    invoke-virtual {v6, v12}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v1

    .line 769
    invoke-interface {v5}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v6

    .line 771
    iget-object v7, v0, Lio/requery/sql/EntityWriter;->dIB:Lio/requery/ae;

    invoke-interface {v7, v6}, Lio/requery/ae;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object v6

    .line 772
    invoke-interface {v10, v2}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lio/requery/query/f;

    invoke-interface {v6, v7}, Lio/requery/query/h;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v6

    .line 773
    invoke-interface {v11, v1}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v6, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/btu;

    .line 774
    invoke-interface {v1}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/an;

    invoke-interface {v1}, Lio/requery/query/an;->value()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v6, 0x1

    if-ne v1, v6, :cond_8

    const/4 v1, 0x0

    goto :goto_4

    .line 776
    :cond_8
    new-instance v2, Lio/requery/sql/ba;

    const-wide/16 v3, 0x1

    int-to-long v5, v1

    invoke-direct {v2, v3, v4, v5, v6}, Lio/requery/sql/ba;-><init>(JJ)V

    throw v2

    .line 779
    :cond_9
    invoke-virtual {v13}, Lio/requery/proxy/c;->clear()V

    :cond_a
    move-object/from16 v4, p4

    move-object/from16 v7, p2

    goto/16 :goto_8

    .line 714
    :cond_b
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid referenced class in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_1
    const/4 v2, 0x0

    .line 688
    invoke-virtual {v3, v4, v2}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v5

    .line 689
    instance-of v2, v5, Lio/requery/util/j;

    if-eqz v2, :cond_d

    .line 690
    check-cast v5, Lio/requery/util/j;

    .line 692
    invoke-interface {v5}, Lio/requery/util/j;->aIm()Lio/requery/util/e;

    move-result-object v2

    check-cast v2, Lio/requery/proxy/c;

    .line 693
    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v2}, Lio/requery/proxy/c;->aHp()Ljava/util/Collection;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 694
    new-instance v6, Ljava/util/ArrayList;

    invoke-virtual {v2}, Lio/requery/proxy/c;->aHq()Ljava/util/Collection;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 695
    invoke-virtual {v2}, Lio/requery/proxy/c;->clear()V

    .line 696
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v7, p2

    .line 697
    invoke-direct {v0, v1, v5, v4, v7}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/meta/a;Ljava/lang/Object;)V

    goto :goto_5

    :cond_c
    move-object/from16 v7, p2

    .line 699
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 700
    sget-object v5, Lio/requery/sql/EntityWriter$Cascade;->UPDATE:Lio/requery/sql/EntityWriter$Cascade;

    const/4 v6, 0x0

    invoke-direct {v0, v5, v2, v4, v6}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/meta/a;Ljava/lang/Object;)V

    goto :goto_6

    :cond_d
    move-object/from16 v7, p2

    .line 702
    instance-of v2, v5, Ljava/lang/Iterable;

    if-eqz v2, :cond_e

    .line 703
    check-cast v5, Ljava/lang/Iterable;

    .line 704
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 705
    invoke-direct {v0, v1, v5, v4, v7}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/meta/a;Ljava/lang/Object;)V

    goto :goto_7

    .line 708
    :cond_e
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unsupported relation type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_2
    move-object v7, v2

    const/4 v2, 0x0

    .line 676
    invoke-virtual {v3, v4, v2}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_f

    .line 678
    invoke-interface/range {p4 .. p4}, Lio/requery/meta/a;->aGF()Ldef/btu;

    move-result-object v2

    invoke-static {v2}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v2

    .line 679
    iget-object v6, v0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    const/4 v8, 0x1

    invoke-interface {v6, v5, v8}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v6

    .line 680
    sget-object v8, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v6, v2, v7, v8}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    .line 681
    invoke-direct {v0, v1, v5, v6}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;)V

    goto :goto_8

    .line 682
    :cond_f
    iget-boolean v1, v0, Lio/requery/sql/EntityWriter;->dFb:Z

    if-eqz v1, :cond_10

    goto :goto_8

    .line 683
    :cond_10
    new-instance v1, Lio/requery/w;

    const-string v2, "1-1 relationship can only be removed from the owning side"

    invoke-direct {v1, v2}, Lio/requery/w;-><init>(Ljava/lang/String;)V

    throw v1

    .line 786
    :cond_11
    :goto_8
    iget-object v1, v0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    iget-object v2, v0, Lio/requery/sql/EntityWriter;->dCW:Lio/requery/meta/r;

    invoke-interface {v2}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/sql/s;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Lio/requery/meta/a;

    const/4 v5, 0x0

    aput-object v4, v2, v5

    invoke-virtual {v1, v7, v3, v2}, Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic a(Lio/requery/sql/EntityWriter;Lio/requery/proxy/ac;Ljava/sql/ResultSet;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 69
    invoke-direct {p0, p1, p2}, Lio/requery/sql/EntityWriter;->a(Lio/requery/proxy/ac;Ljava/sql/ResultSet;)V

    return-void
.end method

.method static synthetic a(Lio/requery/sql/EntityWriter;Lio/requery/proxy/i;Lio/requery/meta/a;Ljava/sql/PreparedStatement;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 69
    invoke-direct {p0, p1, p2, p3, p4}, Lio/requery/sql/EntityWriter;->a(Lio/requery/proxy/i;Lio/requery/meta/a;Ljava/sql/PreparedStatement;I)V

    return-void
.end method

.method private a(Ljava/lang/Object;Ljava/lang/Object;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:TS;>(TE;TU;Z)V"
        }
    .end annotation

    .line 967
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 969
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-virtual {v0}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v2

    invoke-interface {v2}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/sql/s;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v1

    if-eqz p3, :cond_0

    .line 970
    invoke-virtual {v0}, Lio/requery/proxy/i;->aHA()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 971
    invoke-virtual {v1, p2, v0}, Lio/requery/sql/EntityWriter;->l(Ljava/lang/Object;Lio/requery/proxy/i;)V

    goto :goto_0

    .line 973
    :cond_0
    invoke-direct {v1, v0, p1}, Lio/requery/sql/EntityWriter;->a(Lio/requery/proxy/i;Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic a(Lio/requery/sql/EntityWriter;)Z
    .locals 0

    .line 69
    invoke-direct {p0}, Lio/requery/sql/EntityWriter;->aKo()Z

    move-result p0

    return p0
.end method

.method private aKo()Z
    .locals 1

    .line 186
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aJL()Lio/requery/sql/aq;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/aq;->aKI()Lio/requery/sql/bt;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/bt;->aKV()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private aKp()Z
    .locals 4

    .line 190
    iget-boolean v0, p0, Lio/requery/sql/EntityWriter;->dIU:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 193
    :cond_0
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->supportsBatchUpdates()Z

    move-result v0

    .line 194
    iget-object v2, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v2}, Lio/requery/sql/s;->aJL()Lio/requery/sql/aq;

    move-result-object v2

    invoke-interface {v2}, Lio/requery/sql/aq;->aKB()Z

    move-result v2

    .line 195
    iget-boolean v3, p0, Lio/requery/sql/EntityWriter;->dIM:Z

    if-eqz v3, :cond_1

    if-eqz v0, :cond_2

    if-eqz v2, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v0

    :cond_2
    :goto_0
    return v1
.end method

.method static synthetic b(Lio/requery/sql/EntityWriter;)Ldef/bts;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/requery/sql/EntityWriter;->dCX:Ldef/bts;

    return-object p0
.end method

.method private b(Lio/requery/proxy/i;)Ldef/btt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;)",
            "Ldef/btt<",
            "Lio/requery/meta/a<",
            "TE;*>;>;"
        }
    .end annotation

    .line 470
    iget-boolean v0, p0, Lio/requery/sql/EntityWriter;->dIU:Z

    if-eqz v0, :cond_0

    .line 471
    new-instance v0, Lio/requery/sql/EntityWriter$8;

    invoke-direct {v0, p0, p1}, Lio/requery/sql/EntityWriter$8;-><init>(Lio/requery/sql/EntityWriter;Lio/requery/proxy/i;)V

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private c(Lio/requery/proxy/i;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;)V"
        }
    .end annotation

    .line 790
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lio/requery/sql/EntityWriter;->aKo()Z

    move-result v0

    if-nez v0, :cond_7

    .line 791
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    invoke-virtual {p1, v0}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    .line 792
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    invoke-interface {v1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v1

    .line 793
    const-class v2, Ljava/lang/Long;

    if-eq v1, v2, :cond_5

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_0

    goto :goto_1

    .line 800
    :cond_0
    const-class v2, Ljava/lang/Integer;

    if-eq v1, v2, :cond_3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_1

    goto :goto_0

    .line 807
    :cond_1
    const-class v0, Ljava/sql/Timestamp;

    if-ne v1, v0, :cond_2

    .line 808
    new-instance v0, Ljava/sql/Timestamp;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/sql/Timestamp;-><init>(J)V

    goto :goto_2

    .line 810
    :cond_2
    new-instance p1, Lio/requery/w;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unsupported version type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    .line 811
    invoke-interface {v1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lio/requery/w;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    const/4 v1, 0x1

    if-nez v0, :cond_4

    .line 802
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    .line 804
    :cond_4
    check-cast v0, Ljava/lang/Integer;

    .line 805
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    :cond_5
    :goto_1
    const-wide/16 v1, 0x1

    if-nez v0, :cond_6

    .line 795
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_2

    .line 797
    :cond_6
    check-cast v0, Ljava/lang/Long;

    .line 798
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    add-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 813
    :goto_2
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    sget-object v2, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p1, v1, v0, v2}, Lio/requery/proxy/i;->setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    :cond_7
    return-void
.end method

.method static synthetic c(Lio/requery/sql/EntityWriter;)[Ljava/lang/String;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/requery/sql/EntityWriter;->dIT:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic d(Lio/requery/sql/EntityWriter;)Lio/requery/meta/a;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    return-object p0
.end method

.method private d(Lio/requery/proxy/i;Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;*>;)TS;"
        }
    .end annotation

    .line 207
    invoke-interface {p2}, Lio/requery/meta/a;->aGP()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Lio/requery/meta/a;->aGO()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    invoke-virtual {p1, p2}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private d(Lio/requery/proxy/i;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:TS;>(",
            "Lio/requery/proxy/i<",
            "TU;>;)Z"
        }
    .end annotation

    .line 1032
    invoke-virtual {p1}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v0

    .line 1033
    iget v1, p0, Lio/requery/sql/EntityWriter;->dIO:I

    const/4 v2, 0x0

    if-lez v1, :cond_2

    .line 1034
    invoke-interface {v0}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    .line 1035
    invoke-virtual {p1, v1}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v1

    .line 1036
    sget-object v3, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    if-eq v1, v3, :cond_0

    sget-object v3, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    if-eq v1, v3, :cond_0

    return v2

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    return v2
.end method

.method static synthetic e(Lio/requery/sql/EntityWriter;)[Lio/requery/meta/a;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/requery/sql/EntityWriter;->dIR:[Lio/requery/meta/a;

    return-object p0
.end method

.method static synthetic f(Lio/requery/sql/EntityWriter;)Lio/requery/sql/ak;
    .locals 0

    .line 69
    iget-object p0, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    return-object p0
.end method

.method private m(Ljava/lang/Object;Lio/requery/proxy/i;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;)Z"
        }
    .end annotation

    .line 887
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIS:[Lio/requery/meta/a;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v5, v0, v3

    .line 888
    invoke-interface {v5}, Lio/requery/meta/a;->aGu()Ljava/util/Set;

    move-result-object v6

    sget-object v7, Lio/requery/CascadeAction;->DELETE:Lio/requery/CascadeAction;

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    .line 889
    invoke-virtual {p2, v5, v2}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v7

    const/4 v8, 0x0

    .line 890
    sget-object v9, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p2, v5, v8, v9}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    if-eqz v7, :cond_2

    if-eqz v6, :cond_0

    .line 892
    invoke-interface {v5}, Lio/requery/meta/a;->aGP()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 893
    invoke-interface {v5}, Lio/requery/meta/a;->aGz()Lio/requery/ReferentialAction;

    move-result-object v8

    sget-object v9, Lio/requery/ReferentialAction;->CASCADE:Lio/requery/ReferentialAction;

    if-ne v8, v9, :cond_0

    const/4 v4, 0x1

    .line 896
    :cond_0
    sget-object v8, Lio/requery/sql/EntityWriter$3;->dFq:[I

    invoke-interface {v5}, Lio/requery/meta/a;->aGt()Lio/requery/meta/Cardinality;

    move-result-object v5

    invoke-virtual {v5}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v5

    aget v5, v8, v5

    packed-switch v5, :pswitch_data_0

    goto :goto_3

    .line 905
    :pswitch_0
    instance-of v5, v7, Ljava/lang/Iterable;

    if-eqz v5, :cond_2

    .line 906
    check-cast v7, Ljava/lang/Iterable;

    .line 907
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 908
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 911
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 914
    :cond_1
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 915
    invoke-direct {p0, p1, v7, v6}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Ljava/lang/Object;Z)V

    goto :goto_2

    .line 901
    :pswitch_1
    invoke-direct {p0, p1, v7, v6}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Ljava/lang/Object;Z)V

    :cond_2
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v4

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private u(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+TS;>;",
            "Ljava/util/List<",
            "TS;>;>;)V"
        }
    .end annotation

    .line 199
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 200
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 201
    iget-object v2, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v2, v1}, Lio/requery/sql/s;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Iterable;Z)Lio/requery/sql/ac;

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method G(Ljava/lang/Iterable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TE;>;)V"
        }
    .end annotation

    .line 979
    iget v0, p0, Lio/requery/sql/EntityWriter;->dIO:I

    if-nez v0, :cond_0

    .line 980
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 981
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->dCW:Lio/requery/meta/r;

    invoke-interface {v1}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v1

    invoke-interface {v1, v0}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/i;

    invoke-virtual {p0, v0, v1}, Lio/requery/sql/EntityWriter;->l(Ljava/lang/Object;Lio/requery/proxy/i;)V

    goto :goto_0

    .line 984
    :cond_0
    invoke-direct {p0, p1}, Lio/requery/sql/EntityWriter;->H(Ljava/lang/Iterable;)V

    :cond_1
    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;Ljava/lang/Object;Ldef/btt;)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/sql/PreparedStatement;",
            "TE;",
            "Ldef/btt<",
            "Lio/requery/meta/a<",
            "TE;*>;>;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 351
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v0

    invoke-interface {v0, p2}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/proxy/i;

    .line 352
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIQ:[Lio/requery/meta/a;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v5, v0, v3

    if-eqz p3, :cond_0

    .line 353
    invoke-interface {p3, v5}, Ldef/btt;->test(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_2

    .line 356
    :cond_0
    invoke-interface {v5}, Lio/requery/meta/a;->aGO()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 358
    invoke-virtual {p2, v5}, Lio/requery/proxy/i;->m(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v6

    .line 359
    iget-object v7, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    move-object v8, v5

    check-cast v8, Lio/requery/query/l;

    add-int/lit8 v9, v4, 0x1

    invoke-interface {v7, v8, p1, v9, v6}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/PreparedStatement;ILjava/lang/Object;)V

    goto :goto_1

    .line 361
    :cond_1
    invoke-interface {v5}, Lio/requery/meta/a;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v6

    if-eqz v6, :cond_2

    add-int/lit8 v6, v4, 0x1

    .line 362
    invoke-direct {p0, p2, v5, p1, v6}, Lio/requery/sql/EntityWriter;->a(Lio/requery/proxy/i;Lio/requery/meta/a;Ljava/sql/PreparedStatement;I)V

    goto :goto_1

    .line 364
    :cond_2
    invoke-virtual {p2, v5, v2}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v6

    .line 365
    iget-object v7, p0, Lio/requery/sql/EntityWriter;->mapping:Lio/requery/sql/ak;

    move-object v8, v5

    check-cast v8, Lio/requery/query/l;

    add-int/lit8 v9, v4, 0x1

    invoke-interface {v7, v8, p1, v9, v6}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/PreparedStatement;ILjava/lang/Object;)V

    .line 369
    :goto_1
    sget-object v6, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p2, v5, v6}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    add-int/lit8 v4, v4, 0x1

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v4
.end method

.method a(Ljava/lang/Iterable;Z)Lio/requery/sql/ac;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TE;>;Z)",
            "Lio/requery/sql/ac<",
            "TE;>;"
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    .line 215
    invoke-direct/range {p0 .. p0}, Lio/requery/sql/EntityWriter;->aKp()Z

    move-result v8

    .line 216
    iget-object v1, v7, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v1}, Lio/requery/sql/s;->aJF()I

    move-result v9

    .line 217
    iget-object v1, v7, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    iget-object v2, v7, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-interface {v1, v2}, Lio/requery/sql/s;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v10

    .line 218
    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .line 219
    iget-object v1, v7, Lio/requery/sql/EntityWriter;->dCW:Lio/requery/meta/r;

    invoke-interface {v1}, Lio/requery/meta/r;->isImmutable()Z

    move-result v12

    if-eqz p2, :cond_0

    .line 220
    iget-boolean v1, v7, Lio/requery/sql/EntityWriter;->dIM:Z

    if-eqz v1, :cond_0

    new-instance v1, Lio/requery/sql/ac;

    invoke-direct {v1}, Lio/requery/sql/ac;-><init>()V

    move-object v14, v1

    goto :goto_0

    :cond_0
    const/4 v14, 0x0

    .line 222
    :goto_0
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, -0x1

    .line 224
    :goto_1
    invoke-static {v0, v9}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    move-object v15, v0

    check-cast v15, [Ljava/lang/Object;

    .line 226
    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 228
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v5, 0x0

    .line 229
    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    if-ge v5, v9, :cond_6

    .line 230
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 231
    iget-object v2, v7, Lio/requery/sql/EntityWriter;->dCX:Ldef/bts;

    invoke-interface {v2, v1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/proxy/i;

    .line 232
    aput-object v1, v15, v5

    .line 233
    iget-boolean v3, v7, Lio/requery/sql/EntityWriter;->dIN:Z

    if-eqz v3, :cond_5

    .line 234
    iget-object v3, v7, Lio/requery/sql/EntityWriter;->dIS:[Lio/requery/meta/a;

    array-length v4, v3

    const/4 v13, 0x0

    :goto_4
    if-ge v13, v4, :cond_5

    aget-object v6, v3, v13

    .line 235
    invoke-direct {v7, v2, v6}, Lio/requery/sql/EntityWriter;->d(Lio/requery/proxy/i;Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_3

    move-object/from16 v17, v3

    .line 237
    iget-object v3, v7, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    move/from16 v18, v9

    const/4 v9, 0x0

    invoke-interface {v3, v6, v9}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 238
    invoke-virtual {v3}, Lio/requery/proxy/i;->aHA()Z

    move-result v16

    if-nez v16, :cond_4

    .line 239
    invoke-virtual {v3}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v3

    invoke-interface {v3}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v3

    .line 240
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/util/List;

    if-nez v16, :cond_2

    .line 242
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v3, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_2
    move-object/from16 v9, v16

    .line 244
    :goto_5
    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_3
    move-object/from16 v17, v3

    move/from16 v18, v9

    :cond_4
    :goto_6
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, v17

    move/from16 v9, v18

    goto :goto_4

    :cond_5
    move/from16 v18, v9

    .line 249
    invoke-direct {v7, v2}, Lio/requery/sql/EntityWriter;->c(Lio/requery/proxy/i;)V

    .line 250
    iget-object v3, v7, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v3}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lio/requery/sql/j;->c(Ljava/lang/Object;Lio/requery/proxy/i;)V

    add-int/lit8 v5, v5, 0x1

    move/from16 v9, v18

    goto :goto_3

    :cond_6
    move/from16 v18, v9

    .line 253
    invoke-direct {v7, v0}, Lio/requery/sql/EntityWriter;->u(Ljava/util/Map;)V

    .line 257
    iget-boolean v0, v7, Lio/requery/sql/EntityWriter;->dIM:Z

    if-eqz v0, :cond_7

    .line 258
    new-instance v9, Lio/requery/sql/EntityWriter$5;

    move-object v0, v9

    move-object/from16 v1, p0

    move v2, v8

    move v3, v5

    move-object v4, v15

    move v13, v5

    move-object v5, v14

    const/16 v16, 0x0

    move v6, v12

    invoke-direct/range {v0 .. v6}, Lio/requery/sql/EntityWriter$5;-><init>(Lio/requery/sql/EntityWriter;ZI[Ljava/lang/Object;Lio/requery/sql/ac;Z)V

    move-object v5, v9

    goto :goto_7

    :cond_7
    move v13, v5

    const/16 v16, 0x0

    const/4 v5, 0x0

    .line 279
    :goto_7
    new-instance v9, Lio/requery/sql/e;

    iget-object v1, v7, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    move-object v0, v9

    move-object v2, v15

    move v3, v13

    move-object/from16 v4, p0

    move v6, v8

    invoke-direct/range {v0 .. v6}, Lio/requery/sql/e;-><init>(Lio/requery/sql/bb;[Ljava/lang/Object;ILio/requery/sql/ao;Lio/requery/sql/ad;Z)V

    .line 282
    new-instance v0, Lio/requery/query/element/k;

    sget-object v1, Lio/requery/query/element/QueryType;->INSERT:Lio/requery/query/element/QueryType;

    iget-object v2, v7, Lio/requery/sql/EntityWriter;->model:Lio/requery/meta/f;

    invoke-direct {v0, v1, v2, v9}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    const/4 v1, 0x1

    .line 283
    new-array v1, v1, [Ljava/lang/Class;

    iget-object v2, v7, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    aput-object v2, v1, v16

    invoke-virtual {v0, v1}, Lio/requery/query/element/k;->b([Ljava/lang/Class;)Lio/requery/query/element/k;

    .line 284
    iget-object v1, v7, Lio/requery/sql/EntityWriter;->dIQ:[Lio/requery/meta/a;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v2, :cond_8

    aget-object v4, v1, v3

    .line 285
    check-cast v4, Lio/requery/query/l;

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Lio/requery/query/element/k;->a(Lio/requery/query/l;Ljava/lang/Object;)Lio/requery/query/t;

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 287
    :cond_8
    invoke-virtual {v0}, Lio/requery/query/element/k;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    const/4 v1, 0x0

    .line 288
    :goto_9
    array-length v2, v0

    if-ge v1, v2, :cond_a

    .line 289
    aget-object v2, v15, v1

    .line 290
    iget-object v3, v7, Lio/requery/sql/EntityWriter;->dCX:Ldef/bts;

    invoke-interface {v3, v2}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/proxy/i;

    .line 291
    aget v4, v0, v1

    invoke-direct {v7, v4, v2, v3}, Lio/requery/sql/EntityWriter;->a(ILjava/lang/Object;Lio/requery/proxy/i;)V

    .line 292
    invoke-virtual {v3, v10}, Lio/requery/proxy/i;->a(Lio/requery/proxy/z;)V

    .line 293
    sget-object v4, Lio/requery/sql/EntityWriter$Cascade;->AUTO:Lio/requery/sql/EntityWriter$Cascade;

    const/4 v5, 0x0

    invoke-direct {v7, v4, v2, v3, v5}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;Ldef/btt;)V

    .line 294
    iget-object v4, v7, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v4}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Lio/requery/sql/j;->d(Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 296
    iget-boolean v4, v7, Lio/requery/sql/EntityWriter;->dFa:Z

    if-eqz v4, :cond_9

    .line 297
    iget-object v4, v7, Lio/requery/sql/EntityWriter;->cache:Lio/requery/f;

    iget-object v6, v7, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-virtual {v3}, Lio/requery/proxy/i;->aHz()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v4, v6, v3, v2}, Lio/requery/f;->a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_a
    move/from16 v9, v18

    goto/16 :goto_2

    :cond_b
    return-object v14
.end method

.method a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Lio/requery/sql/ac;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/sql/EntityWriter$Cascade;",
            "Lio/requery/sql/ac<",
            "TE;>;)V"
        }
    .end annotation

    .line 417
    iget-boolean v0, p0, Lio/requery/sql/EntityWriter;->dIM:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-nez p4, :cond_0

    move-object p4, p2

    .line 419
    :cond_0
    new-instance v0, Lio/requery/sql/EntityWriter$6;

    invoke-direct {v0, p0, p4}, Lio/requery/sql/EntityWriter$6;-><init>(Lio/requery/sql/EntityWriter;Lio/requery/proxy/ac;)V

    move-object v5, v0

    goto :goto_0

    :cond_1
    move-object v5, v1

    .line 432
    :goto_0
    invoke-direct {p0, p2}, Lio/requery/sql/EntityWriter;->b(Lio/requery/proxy/i;)Ldef/btt;

    move-result-object p4

    .line 433
    new-instance v0, Lio/requery/sql/EntityWriter$7;

    iget-object v4, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    move-object v2, v0

    move-object v3, p0

    move-object v6, p1

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lio/requery/sql/EntityWriter$7;-><init>(Lio/requery/sql/EntityWriter;Lio/requery/sql/bb;Lio/requery/sql/ad;Ljava/lang/Object;Ldef/btt;)V

    .line 439
    new-instance v2, Lio/requery/query/element/k;

    sget-object v3, Lio/requery/query/element/QueryType;->INSERT:Lio/requery/query/element/QueryType;

    iget-object v4, p0, Lio/requery/sql/EntityWriter;->model:Lio/requery/meta/f;

    invoke-direct {v2, v3, v4, v0}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    const/4 v0, 0x1

    .line 440
    new-array v0, v0, [Ljava/lang/Class;

    iget-object v3, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v0, v4

    invoke-virtual {v2, v0}, Lio/requery/query/element/k;->b([Ljava/lang/Class;)Lio/requery/query/element/k;

    .line 442
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIS:[Lio/requery/meta/a;

    array-length v3, v0

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v3, :cond_3

    aget-object v6, v0, v5

    .line 444
    invoke-interface {v6}, Lio/requery/meta/a;->aGu()Ljava/util/Set;

    move-result-object v7

    sget-object v8, Lio/requery/CascadeAction;->SAVE:Lio/requery/CascadeAction;

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 445
    sget-object v7, Lio/requery/sql/EntityWriter$Cascade;->INSERT:Lio/requery/sql/EntityWriter$Cascade;

    invoke-direct {p0, v7, p2, v6}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Lio/requery/proxy/i;Lio/requery/meta/a;)V

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 448
    :cond_3
    invoke-direct {p0, p2}, Lio/requery/sql/EntityWriter;->c(Lio/requery/proxy/i;)V

    .line 449
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIQ:[Lio/requery/meta/a;

    array-length v3, v0

    :goto_2
    if-ge v4, v3, :cond_5

    aget-object v5, v0, v4

    if-eqz p4, :cond_4

    .line 450
    invoke-interface {p4, v5}, Ldef/btt;->test(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_3

    .line 453
    :cond_4
    check-cast v5, Lio/requery/query/l;

    invoke-virtual {v2, v5, v1}, Lio/requery/query/element/k;->a(Lio/requery/query/l;Ljava/lang/Object;)Lio/requery/query/t;

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 455
    :cond_5
    iget-object p4, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {p4}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object p4

    invoke-virtual {p4, p1, p2}, Lio/requery/sql/j;->c(Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 457
    invoke-virtual {v2}, Lio/requery/query/element/k;->get()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lio/requery/query/an;

    invoke-interface {p4}, Lio/requery/query/an;->value()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-direct {p0, p4, p1, v1}, Lio/requery/sql/EntityWriter;->a(ILjava/lang/Object;Lio/requery/proxy/i;)V

    .line 458
    iget-object p4, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    iget-object v0, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-interface {p4, v0}, Lio/requery/sql/s;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object p4

    invoke-virtual {p2, p4}, Lio/requery/proxy/i;->a(Lio/requery/proxy/z;)V

    .line 459
    invoke-direct {p0, p3, p1, p2, v1}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;Ldef/btt;)V

    .line 461
    iget-object p3, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {p3}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Lio/requery/sql/j;->d(Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 464
    iget-boolean p3, p0, Lio/requery/sql/EntityWriter;->dFa:Z

    if-eqz p3, :cond_6

    .line 465
    iget-object p3, p0, Lio/requery/sql/EntityWriter;->cache:Lio/requery/f;

    iget-object p4, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-virtual {p2}, Lio/requery/proxy/i;->aHz()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p3, p4, p2, p1}, Lio/requery/f;->a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_6
    return-void
.end method

.method a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/ac;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/sql/ac<",
            "TE;>;)V"
        }
    .end annotation

    .line 411
    sget-object v0, Lio/requery/sql/EntityWriter$Cascade;->AUTO:Lio/requery/sql/EntityWriter$Cascade;

    invoke-virtual {p0, p1, p2, v0, p3}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Lio/requery/sql/ac;)V

    return-void
.end method

.method public b(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;[",
            "Lio/requery/meta/a<",
            "TE;*>;)V"
        }
    .end annotation

    .line 526
    invoke-static {p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    .line 527
    sget-object v3, Lio/requery/sql/EntityWriter$Cascade;->AUTO:Lio/requery/sql/EntityWriter$Cascade;

    new-instance v4, Lio/requery/sql/EntityWriter$9;

    invoke-direct {v4, p0, p3}, Lio/requery/sql/EntityWriter$9;-><init>(Lio/requery/sql/EntityWriter;Ljava/util/List;)V

    new-instance v5, Lio/requery/sql/EntityWriter$10;

    invoke-direct {v5, p0, p3}, Lio/requery/sql/EntityWriter$10;-><init>(Lio/requery/sql/EntityWriter;Ljava/util/List;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Ldef/btt;Ldef/btt;)I

    return-void
.end method

.method public j(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;)V"
        }
    .end annotation

    .line 486
    iget-boolean v0, p0, Lio/requery/sql/EntityWriter;->dIM:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 487
    invoke-direct {p0, p2}, Lio/requery/sql/EntityWriter;->d(Lio/requery/proxy/i;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 488
    sget-object v5, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v2 .. v7}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Ldef/btt;Ldef/btt;)I

    goto/16 :goto_2

    .line 490
    :cond_0
    sget-object v0, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    invoke-virtual {p0, p1, p2, v0, v1}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Lio/requery/sql/ac;)V

    goto/16 :goto_2

    .line 493
    :cond_1
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aJL()Lio/requery/sql/aq;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/aq;->aKD()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 494
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/requery/sql/j;->a(Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 495
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIS:[Lio/requery/meta/a;

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v0, v4

    .line 496
    sget-object v6, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    invoke-direct {p0, v6, p2, v5}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Lio/requery/proxy/i;Lio/requery/meta/a;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 498
    :cond_2
    invoke-direct {p0, p2}, Lio/requery/sql/EntityWriter;->c(Lio/requery/proxy/i;)V

    .line 499
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIQ:[Lio/requery/meta/a;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 500
    new-instance v2, Lio/requery/sql/br;

    iget-object v4, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-direct {v2, v4}, Lio/requery/sql/br;-><init>(Lio/requery/sql/bb;)V

    .line 501
    new-instance v4, Lio/requery/query/element/k;

    sget-object v5, Lio/requery/query/element/QueryType;->UPSERT:Lio/requery/query/element/QueryType;

    iget-object v6, p0, Lio/requery/sql/EntityWriter;->model:Lio/requery/meta/f;

    invoke-direct {v4, v5, v6, v2}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    .line 503
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/meta/a;

    .line 504
    move-object v6, v5

    check-cast v6, Lio/requery/query/l;

    invoke-virtual {p2, v5, v3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Lio/requery/query/element/k;->a(Lio/requery/query/l;Ljava/lang/Object;)Lio/requery/query/t;

    goto :goto_1

    .line 506
    :cond_3
    invoke-virtual {v2, v4}, Lio/requery/sql/br;->c(Lio/requery/query/element/k;)Lio/requery/query/an;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/query/an;->value()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_5

    .line 510
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    iget-object v2, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-interface {v0, v2}, Lio/requery/sql/s;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v0

    invoke-virtual {p2, v0}, Lio/requery/proxy/i;->a(Lio/requery/proxy/z;)V

    .line 511
    sget-object v0, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    invoke-direct {p0, v0, p1, p2, v1}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter$Cascade;Ljava/lang/Object;Lio/requery/proxy/i;Ldef/btt;)V

    .line 512
    iget-boolean v0, p0, Lio/requery/sql/EntityWriter;->dFa:Z

    if-eqz v0, :cond_4

    .line 513
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->cache:Lio/requery/f;

    iget-object v1, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-virtual {p2}, Lio/requery/proxy/i;->aHz()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2, p1}, Lio/requery/f;->a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 515
    :cond_4
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/requery/sql/j;->b(Ljava/lang/Object;Lio/requery/proxy/i;)V

    goto :goto_2

    .line 508
    :cond_5
    new-instance p1, Lio/requery/sql/ba;

    const-wide/16 v1, 0x1

    int-to-long v3, v0

    invoke-direct {p1, v1, v2, v3, v4}, Lio/requery/sql/ba;-><init>(JJ)V

    throw p1

    .line 518
    :cond_6
    sget-object v8, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-direct/range {v5 .. v10}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Ldef/btt;Ldef/btt;)I

    move-result v0

    if-nez v0, :cond_7

    .line 519
    sget-object v0, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    invoke-virtual {p0, p1, p2, v0, v1}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Lio/requery/sql/ac;)V

    :cond_7
    :goto_2
    return-void
.end method

.method public k(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;)V"
        }
    .end annotation

    .line 542
    sget-object v3, Lio/requery/sql/EntityWriter$Cascade;->AUTO:Lio/requery/sql/EntityWriter$Cascade;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/EntityWriter$Cascade;Ldef/btt;Ldef/btt;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 544
    invoke-direct {p0, v0, p1, p2}, Lio/requery/sql/EntityWriter;->a(ILjava/lang/Object;Lio/requery/proxy/i;)V

    :cond_0
    return-void
.end method

.method public l(Ljava/lang/Object;Lio/requery/proxy/i;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;)V"
        }
    .end annotation

    .line 848
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/requery/sql/j;->e(Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 849
    invoke-virtual {p2}, Lio/requery/proxy/i;->aHB()V

    .line 850
    iget-boolean v0, p0, Lio/requery/sql/EntityWriter;->dFa:Z

    if-eqz v0, :cond_0

    .line 851
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->cache:Lio/requery/f;

    iget-object v1, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-virtual {p2}, Lio/requery/proxy/i;->aHz()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lio/requery/f;->g(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 854
    :cond_0
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIS:[Lio/requery/meta/a;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_3

    aget-object v5, v0, v3

    .line 855
    invoke-interface {v5}, Lio/requery/meta/a;->aGu()Ljava/util/Set;

    move-result-object v6

    sget-object v7, Lio/requery/CascadeAction;->DELETE:Lio/requery/CascadeAction;

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 856
    iget-boolean v6, p0, Lio/requery/sql/EntityWriter;->dFb:Z

    if-nez v6, :cond_1

    invoke-virtual {p2, v5}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v6

    sget-object v7, Lio/requery/proxy/PropertyState;->FETCH:Lio/requery/proxy/PropertyState;

    if-ne v6, v7, :cond_2

    .line 857
    :cond_1
    iget-object v6, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    iget-object v7, p0, Lio/requery/sql/EntityWriter;->dCW:Lio/requery/meta/r;

    invoke-interface {v7}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v7

    invoke-interface {v6, v7}, Lio/requery/sql/s;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v6

    new-array v4, v4, [Lio/requery/meta/a;

    aput-object v5, v4, v2

    invoke-virtual {v6, p1, p2, v4}, Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 861
    :cond_3
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIB:Lio/requery/ae;

    iget-object v1, p0, Lio/requery/sql/EntityWriter;->entityClass:Ljava/lang/Class;

    invoke-interface {v0, v1}, Lio/requery/ae;->aj(Ljava/lang/Class;)Lio/requery/query/h;

    move-result-object v0

    .line 863
    iget-object v1, p0, Lio/requery/sql/EntityWriter;->dIR:[Lio/requery/meta/a;

    array-length v3, v1

    :goto_1
    if-ge v2, v3, :cond_6

    aget-object v5, v1, v2

    .line 864
    iget-object v6, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    if-ne v5, v6, :cond_5

    .line 865
    iget-object v5, p0, Lio/requery/sql/EntityWriter;->dIP:Lio/requery/meta/a;

    invoke-virtual {p2, v5, v4}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 869
    invoke-direct {p0, v0, v5}, Lio/requery/sql/EntityWriter;->a(Lio/requery/query/ax;Ljava/lang/Object;)V

    goto :goto_2

    .line 867
    :cond_4
    new-instance p1, Lio/requery/sql/am;

    invoke-direct {p1, p2}, Lio/requery/sql/am;-><init>(Lio/requery/proxy/i;)V

    throw p1

    .line 871
    :cond_5
    invoke-static {v5}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v6

    .line 872
    invoke-virtual {p2, v5}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v6, v5}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v0, v5}, Lio/requery/query/h;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 876
    :cond_6
    invoke-interface {v0}, Lio/requery/query/h;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/an;

    invoke-interface {v0}, Lio/requery/query/an;->value()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 877
    invoke-direct {p0, p1, p2}, Lio/requery/sql/EntityWriter;->m(Ljava/lang/Object;Lio/requery/proxy/i;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 879
    invoke-direct {p0, v0, p1, p2}, Lio/requery/sql/EntityWriter;->a(ILjava/lang/Object;Lio/requery/proxy/i;)V

    .line 881
    :cond_7
    iget-object v0, p0, Lio/requery/sql/EntityWriter;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/requery/sql/j;->f(Ljava/lang/Object;Lio/requery/proxy/i;)V

    return-void
.end method
