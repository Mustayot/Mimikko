.class public Lio/requery/sql/ae;
.super Ljava/lang/Object;
.source "GenericMapping.java"

# interfaces
.implements Lio/requery/sql/ak;


# instance fields
.field private final dEn:Lio/requery/util/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/util/b<",
            "Lio/requery/sql/z;",
            ">;"
        }
    .end annotation
.end field

.field private final dJj:Lio/requery/util/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/util/b<",
            "Lio/requery/sql/z;",
            ">;"
        }
    .end annotation
.end field

.field private final dJk:Lio/requery/util/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/util/b<",
            "Lio/requery/d<",
            "**>;>;"
        }
    .end annotation
.end field

.field private final dJl:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lio/requery/meta/a;",
            "Lio/requery/sql/z;",
            ">;"
        }
    .end annotation
.end field

.field private final dJm:Lio/requery/util/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/util/b<",
            "Ldef/bqo$b;",
            ">;"
        }
    .end annotation
.end field

.field private dJn:Ldef/bth;

.field private dJo:Ldef/bti;

.field private dJp:Ldef/btj;

.field private dJq:Ldef/bte;

.field private dJr:Ldef/btd;

.field private dJs:Ldef/btg;

.field private dJt:Ldef/btf;


# direct methods
.method public constructor <init>(Lio/requery/sql/aq;)V
    .locals 4

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    new-instance v0, Lio/requery/util/b;

    invoke-direct {v0}, Lio/requery/util/b;-><init>()V

    iput-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    .line 98
    new-instance v0, Ldef/bta;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v1}, Ldef/bta;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/requery/sql/ae;->dJn:Ldef/bth;

    .line 99
    new-instance v0, Ldef/bss;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v1}, Ldef/bss;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/requery/sql/ae;->dJo:Ldef/bti;

    .line 100
    new-instance v0, Ldef/btl;

    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v1}, Ldef/btl;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/requery/sql/ae;->dJp:Ldef/btj;

    .line 101
    new-instance v0, Ldef/bsv;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v1}, Ldef/bsv;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/requery/sql/ae;->dJr:Ldef/btd;

    .line 102
    new-instance v0, Ldef/bsz;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v1}, Ldef/bsz;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/requery/sql/ae;->dJs:Ldef/btg;

    .line 103
    new-instance v0, Ldef/btk;

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v1}, Ldef/btk;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/requery/sql/ae;->dJt:Ldef/btf;

    .line 104
    new-instance v0, Ldef/bto;

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v1}, Ldef/bto;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lio/requery/sql/ae;->dJq:Ldef/bte;

    .line 105
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    new-instance v2, Ldef/bsv;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-direct {v2, v3}, Ldef/bsv;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/lang/Boolean;

    new-instance v2, Ldef/bsv;

    const-class v3, Ljava/lang/Boolean;

    invoke-direct {v2, v3}, Ldef/bsv;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    new-instance v2, Ldef/bta;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v2, v3}, Ldef/bta;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/lang/Integer;

    new-instance v2, Ldef/bta;

    const-class v3, Ljava/lang/Integer;

    invoke-direct {v2, v3}, Ldef/bta;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    new-instance v2, Ldef/btl;

    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-direct {v2, v3}, Ldef/btl;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/lang/Short;

    new-instance v2, Ldef/btl;

    const-class v3, Ljava/lang/Short;

    invoke-direct {v2, v3}, Ldef/btl;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    new-instance v2, Ldef/bto;

    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-direct {v2, v3}, Ldef/bto;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/lang/Byte;

    new-instance v2, Ldef/bto;

    const-class v3, Ljava/lang/Byte;

    invoke-direct {v2, v3}, Ldef/bto;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    new-instance v2, Ldef/bss;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-direct {v2, v3}, Ldef/bss;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/lang/Long;

    new-instance v2, Ldef/bss;

    const-class v3, Ljava/lang/Long;

    invoke-direct {v2, v3}, Ldef/bss;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    new-instance v2, Ldef/bsz;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-direct {v2, v3}, Ldef/bsz;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/lang/Float;

    new-instance v2, Ldef/bsz;

    const-class v3, Ljava/lang/Float;

    invoke-direct {v2, v3}, Ldef/bsz;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    new-instance v2, Ldef/btk;

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-direct {v2, v3}, Ldef/btk;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/lang/Double;

    new-instance v2, Ldef/btk;

    const-class v3, Ljava/lang/Double;

    invoke-direct {v2, v3}, Ldef/btk;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/math/BigDecimal;

    new-instance v2, Ldef/bsy;

    invoke-direct {v2}, Ldef/bsy;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, [B

    new-instance v2, Ldef/btp;

    invoke-direct {v2}, Ldef/btp;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/util/Date;

    new-instance v2, Ldef/btb;

    invoke-direct {v2}, Ldef/btb;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/sql/Date;

    new-instance v2, Ldef/bsx;

    invoke-direct {v2}, Ldef/bsx;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/sql/Time;

    new-instance v2, Ldef/btn;

    invoke-direct {v2}, Ldef/btn;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/sql/Timestamp;

    new-instance v2, Ldef/btm;

    invoke-direct {v2}, Ldef/btm;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/lang/String;

    new-instance v2, Ldef/btq;

    invoke-direct {v2}, Ldef/btq;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/sql/Blob;

    new-instance v2, Ldef/bsu;

    invoke-direct {v2}, Ldef/bsu;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    const-class v1, Ljava/sql/Clob;

    new-instance v2, Ldef/bsw;

    invoke-direct {v2}, Ldef/bsw;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    new-instance v0, Lio/requery/util/b;

    invoke-direct {v0}, Lio/requery/util/b;-><init>()V

    iput-object v0, p0, Lio/requery/sql/ae;->dJj:Lio/requery/util/b;

    .line 130
    iget-object v0, p0, Lio/requery/sql/ae;->dJj:Lio/requery/util/b;

    const-class v1, [B

    new-instance v2, Ldef/bst;

    invoke-direct {v2}, Ldef/bst;-><init>()V

    invoke-virtual {v0, v1, v2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    new-instance v0, Lio/requery/util/b;

    invoke-direct {v0}, Lio/requery/util/b;-><init>()V

    iput-object v0, p0, Lio/requery/sql/ae;->dJm:Lio/requery/util/b;

    .line 132
    new-instance v0, Lio/requery/util/b;

    invoke-direct {v0}, Lio/requery/util/b;-><init>()V

    iput-object v0, p0, Lio/requery/sql/ae;->dJk:Lio/requery/util/b;

    .line 133
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lio/requery/sql/ae;->dJl:Ljava/util/Map;

    .line 134
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 135
    new-instance v1, Ldef/bpz;

    const-class v2, Ljava/lang/Enum;

    invoke-direct {v1, v2}, Ldef/bpz;-><init>(Ljava/lang/Class;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 136
    new-instance v1, Ldef/bqg;

    invoke-direct {v1}, Ldef/bqg;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 137
    new-instance v1, Ldef/bqe;

    invoke-direct {v1}, Ldef/bqe;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 138
    new-instance v1, Ldef/bqf;

    invoke-direct {v1}, Ldef/bqf;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 139
    new-instance v1, Ldef/bpx;

    invoke-direct {v1}, Ldef/bpx;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 140
    invoke-static {}, Lio/requery/util/LanguageVersion;->current()Lio/requery/util/LanguageVersion;

    move-result-object v1

    sget-object v2, Lio/requery/util/LanguageVersion;->JAVA_1_8:Lio/requery/util/LanguageVersion;

    invoke-virtual {v1, v2}, Lio/requery/util/LanguageVersion;->atLeast(Lio/requery/util/LanguageVersion;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 141
    new-instance v1, Ldef/bqa;

    invoke-direct {v1}, Ldef/bqa;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 142
    new-instance v1, Ldef/bqc;

    invoke-direct {v1}, Ldef/bqc;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 143
    new-instance v1, Ldef/bqb;

    invoke-direct {v1}, Ldef/bqb;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 144
    new-instance v1, Ldef/bqh;

    invoke-direct {v1}, Ldef/bqh;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 145
    new-instance v1, Ldef/bqd;

    invoke-direct {v1}, Ldef/bqd;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 147
    :cond_0
    invoke-interface {p1, p0}, Lio/requery/sql/aq;->b(Lio/requery/sql/ak;)V

    .line 148
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/d;

    .line 149
    invoke-interface {v0}, Lio/requery/d;->getMappedType()Ljava/lang/Class;

    move-result-object v1

    .line 150
    iget-object v2, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    invoke-virtual {v2, v1}, Lio/requery/util/b;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 151
    iget-object v2, p0, Lio/requery/sql/ae;->dJk:Lio/requery/util/b;

    invoke-virtual {v2, v1, v0}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static a(Lio/requery/d;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            "B:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/d<",
            "TA;TB;>;",
            "Ljava/lang/Class<",
            "+TA;>;TB;)TA;"
        }
    .end annotation

    .line 429
    invoke-interface {p0, p1, p2}, Lio/requery/d;->convertToMapped(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private a(Lio/requery/util/b;ILio/requery/sql/z;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/util/b<",
            "Lio/requery/sql/z;",
            ">;I",
            "Lio/requery/sql/z;",
            ")V"
        }
    .end annotation

    .line 171
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 172
    invoke-virtual {p1}, Lio/requery/util/b;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 173
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/sql/z;

    invoke-interface {v3}, Lio/requery/sql/z;->aJz()I

    move-result v3

    if-ne v3, p2, :cond_0

    .line 174
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 177
    :cond_1
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 178
    invoke-virtual {p1, v1, p3}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 181
    :cond_2
    iget-object p1, p0, Lio/requery/sql/ae;->dJn:Ldef/bth;

    invoke-interface {p1}, Ldef/bth;->aJz()I

    move-result p1

    if-ne p2, p1, :cond_3

    instance-of p1, p3, Ldef/bth;

    if-eqz p1, :cond_3

    .line 182
    check-cast p3, Ldef/bth;

    iput-object p3, p0, Lio/requery/sql/ae;->dJn:Ldef/bth;

    goto :goto_2

    .line 183
    :cond_3
    iget-object p1, p0, Lio/requery/sql/ae;->dJo:Ldef/bti;

    .line 184
    invoke-interface {p1}, Ldef/bti;->aJz()I

    move-result p1

    if-ne p2, p1, :cond_4

    instance-of p1, p3, Ldef/bti;

    if-eqz p1, :cond_4

    .line 185
    check-cast p3, Ldef/bti;

    iput-object p3, p0, Lio/requery/sql/ae;->dJo:Ldef/bti;

    goto :goto_2

    .line 186
    :cond_4
    iget-object p1, p0, Lio/requery/sql/ae;->dJp:Ldef/btj;

    .line 187
    invoke-interface {p1}, Ldef/btj;->aJz()I

    move-result p1

    if-ne p2, p1, :cond_5

    instance-of p1, p3, Ldef/btj;

    if-eqz p1, :cond_5

    .line 188
    check-cast p3, Ldef/btj;

    iput-object p3, p0, Lio/requery/sql/ae;->dJp:Ldef/btj;

    goto :goto_2

    .line 189
    :cond_5
    iget-object p1, p0, Lio/requery/sql/ae;->dJr:Ldef/btd;

    .line 190
    invoke-interface {p1}, Ldef/btd;->aJz()I

    move-result p1

    if-ne p2, p1, :cond_6

    instance-of p1, p3, Ldef/btd;

    if-eqz p1, :cond_6

    .line 191
    check-cast p3, Ldef/btd;

    iput-object p3, p0, Lio/requery/sql/ae;->dJr:Ldef/btd;

    goto :goto_2

    .line 192
    :cond_6
    iget-object p1, p0, Lio/requery/sql/ae;->dJs:Ldef/btg;

    .line 193
    invoke-interface {p1}, Ldef/btg;->aJz()I

    move-result p1

    if-ne p2, p1, :cond_7

    instance-of p1, p3, Ldef/btg;

    if-eqz p1, :cond_7

    .line 194
    check-cast p3, Ldef/btg;

    iput-object p3, p0, Lio/requery/sql/ae;->dJs:Ldef/btg;

    goto :goto_2

    .line 195
    :cond_7
    iget-object p1, p0, Lio/requery/sql/ae;->dJt:Ldef/btf;

    .line 196
    invoke-interface {p1}, Ldef/btf;->aJz()I

    move-result p1

    if-ne p2, p1, :cond_8

    instance-of p1, p3, Ldef/btf;

    if-eqz p1, :cond_8

    .line 197
    check-cast p3, Ldef/btf;

    iput-object p3, p0, Lio/requery/sql/ae;->dJt:Ldef/btf;

    goto :goto_2

    .line 198
    :cond_8
    iget-object p1, p0, Lio/requery/sql/ae;->dJq:Ldef/bte;

    .line 199
    invoke-interface {p1}, Ldef/bte;->aJz()I

    move-result p1

    if-ne p2, p1, :cond_9

    instance-of p1, p3, Ldef/bte;

    if-eqz p1, :cond_9

    .line 200
    check-cast p3, Ldef/bte;

    iput-object p3, p0, Lio/requery/sql/ae;->dJq:Ldef/bte;

    :cond_9
    :goto_2
    return-void
.end method

.method private aC(Ljava/lang/Class;)Lio/requery/sql/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lio/requery/sql/z;"
        }
    .end annotation

    .line 262
    invoke-virtual {p0, p1}, Lio/requery/sql/ae;->aB(Ljava/lang/Class;)Lio/requery/d;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 264
    invoke-interface {v0}, Lio/requery/d;->getPersistedSize()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 265
    iget-object p1, p0, Lio/requery/sql/ae;->dJj:Lio/requery/util/b;

    invoke-interface {v0}, Lio/requery/d;->getPersistedType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1, v1}, Lio/requery/util/b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/sql/z;

    move-object v1, p1

    .line 267
    :cond_0
    invoke-interface {v0}, Lio/requery/d;->getPersistedType()Ljava/lang/Class;

    move-result-object p1

    :cond_1
    if-nez v1, :cond_2

    .line 270
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    invoke-virtual {v0, p1}, Lio/requery/util/b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lio/requery/sql/z;

    :cond_2
    if-nez v1, :cond_3

    .line 272
    new-instance v1, Ldef/btq;

    invoke-direct {v1}, Ldef/btq;-><init>()V

    :cond_3
    return-object v1
.end method


# virtual methods
.method public a(Ldef/bqo;)Ldef/bqo$b;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bqo<",
            "*>;)",
            "Ldef/bqo$b;"
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lio/requery/sql/ae;->dJm:Lio/requery/util/b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/requery/util/b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bqo$b;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 246
    :cond_0
    invoke-virtual {p1}, Ldef/bqo;->aJf()Ldef/bqo$b;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public a(ILio/requery/sql/z;)Lio/requery/sql/ak;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Lio/requery/sql/z<",
            "TT;>;)",
            "Lio/requery/sql/ak;"
        }
    .end annotation

    .line 164
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    invoke-direct {p0, v0, p1, p2}, Lio/requery/sql/ae;->a(Lio/requery/util/b;ILio/requery/sql/z;)V

    .line 166
    iget-object v0, p0, Lio/requery/sql/ae;->dJj:Lio/requery/util/b;

    invoke-direct {p0, v0, p1, p2}, Lio/requery/sql/ae;->a(Lio/requery/util/b;ILio/requery/sql/z;)V

    return-object p0
.end method

.method public a(Ldef/bqo$b;Ljava/lang/Class;)Lio/requery/sql/ak;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bqo$b;",
            "Ljava/lang/Class<",
            "+",
            "Ldef/bqo;",
            ">;)",
            "Lio/requery/sql/ak;"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lio/requery/sql/ae;->dJm:Lio/requery/util/b;

    invoke-virtual {v0, p2, p1}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public a(Ljava/lang/Class;Lio/requery/sql/z;)Lio/requery/sql/ak;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "-TT;>;",
            "Lio/requery/sql/z<",
            "TT;>;)",
            "Lio/requery/sql/ak;"
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 212
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    invoke-virtual {v0, p1, p2}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0

    .line 210
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 207
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public a(Lio/requery/query/l;Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TA;>;",
            "Ljava/sql/ResultSet;",
            "I)TA;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 280
    invoke-interface {p1}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v0

    sget-object v1, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 282
    check-cast p1, Lio/requery/meta/a;

    .line 283
    invoke-interface {p1}, Lio/requery/meta/a;->aGv()Lio/requery/d;

    move-result-object v0

    .line 284
    invoke-interface {p1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v1

    .line 285
    invoke-virtual {p0, p1}, Lio/requery/sql/ae;->q(Lio/requery/meta/a;)Lio/requery/sql/z;

    move-result-object p1

    goto :goto_0

    .line 286
    :cond_0
    invoke-interface {p1}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v0

    sget-object v1, Lio/requery/query/ExpressionType;->ALIAS:Lio/requery/query/ExpressionType;

    if-ne v0, v1, :cond_1

    .line 288
    invoke-interface {p1}, Lio/requery/query/l;->aHa()Lio/requery/query/l;

    move-result-object p1

    check-cast p1, Lio/requery/meta/a;

    .line 289
    invoke-interface {p1}, Lio/requery/meta/a;->aGv()Lio/requery/d;

    move-result-object v0

    .line 290
    invoke-interface {p1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v1

    .line 291
    invoke-virtual {p0, p1}, Lio/requery/sql/ae;->q(Lio/requery/meta/a;)Lio/requery/sql/z;

    move-result-object p1

    goto :goto_0

    .line 293
    :cond_1
    invoke-interface {p1}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v1

    .line 294
    invoke-direct {p0, v1}, Lio/requery/sql/ae;->aC(Ljava/lang/Class;)Lio/requery/sql/z;

    move-result-object p1

    move-object v0, v2

    .line 296
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v3

    if-nez v0, :cond_2

    if-nez v3, :cond_2

    .line 298
    invoke-virtual {p0, v1}, Lio/requery/sql/ae;->aB(Ljava/lang/Class;)Lio/requery/d;

    move-result-object v0

    .line 300
    :cond_2
    invoke-interface {p1, p2, p3}, Lio/requery/sql/z;->a(Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object p1

    if-eqz v3, :cond_3

    .line 302
    invoke-interface {p2}, Ljava/sql/ResultSet;->wasNull()Z

    move-result p2

    if-eqz p2, :cond_3

    move-object p1, v2

    :cond_3
    if-eqz v0, :cond_4

    .line 306
    invoke-static {v0, v1, p1}, Lio/requery/sql/ae;->a(Lio/requery/d;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :cond_4
    if-eqz v3, :cond_5

    return-object p1

    .line 314
    :cond_5
    invoke-virtual {v1, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs a(Lio/requery/d;[Ljava/lang/Class;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/d<",
            "**>;[",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 421
    iget-object v0, p0, Lio/requery/sql/ae;->dJk:Lio/requery/util/b;

    invoke-interface {p1}, Lio/requery/d;->getMappedType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p2, v1

    .line 424
    iget-object v3, p0, Lio/requery/sql/ae;->dJk:Lio/requery/util/b;

    invoke-virtual {v3, v2, p1}, Lio/requery/util/b;->m(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Lio/requery/query/l;Ljava/sql/PreparedStatement;ILjava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TA;>;",
            "Ljava/sql/PreparedStatement;",
            "ITA;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 360
    invoke-interface {p1}, Lio/requery/query/l;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v0

    sget-object v1, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    if-ne v0, v1, :cond_1

    .line 361
    check-cast p1, Lio/requery/meta/a;

    .line 362
    invoke-interface {p1}, Lio/requery/meta/a;->aGv()Lio/requery/d;

    move-result-object v0

    .line 363
    invoke-virtual {p0, p1}, Lio/requery/sql/ae;->q(Lio/requery/meta/a;)Lio/requery/sql/z;

    move-result-object v1

    .line 364
    invoke-interface {p1}, Lio/requery/meta/a;->aGO()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 365
    invoke-interface {p1}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object p1

    invoke-interface {p1}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/meta/a;

    invoke-interface {p1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object p1

    goto :goto_0

    .line 366
    :cond_0
    invoke-interface {p1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object p1

    goto :goto_0

    .line 368
    :cond_1
    invoke-interface {p1}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object p1

    .line 369
    invoke-direct {p0, p1}, Lio/requery/sql/ae;->aC(Ljava/lang/Class;)Lio/requery/sql/z;

    move-result-object v1

    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 371
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v2

    if-nez v2, :cond_2

    .line 372
    invoke-virtual {p0, p1}, Lio/requery/sql/ae;->aB(Ljava/lang/Class;)Lio/requery/d;

    move-result-object v0

    :cond_2
    if-eqz v0, :cond_3

    .line 376
    invoke-interface {v0, p4}, Lio/requery/d;->convertToPersisted(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    .line 378
    :cond_3
    invoke-interface {v1, p2, p3, p4}, Lio/requery/sql/z;->a(Ljava/sql/PreparedStatement;ILjava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;IB)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 389
    iget-object v0, p0, Lio/requery/sql/ae;->dJq:Ldef/bte;

    invoke-interface {v0, p1, p2, p3}, Ldef/bte;->a(Ljava/sql/PreparedStatement;IB)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;ID)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 417
    iget-object v0, p0, Lio/requery/sql/ae;->dJt:Ldef/btf;

    invoke-interface {v0, p1, p2, p3, p4}, Ldef/btf;->a(Ljava/sql/PreparedStatement;ID)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;IF)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 411
    iget-object v0, p0, Lio/requery/sql/ae;->dJs:Ldef/btg;

    invoke-interface {v0, p1, p2, p3}, Ldef/btg;->a(Ljava/sql/PreparedStatement;IF)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 400
    iget-object v0, p0, Lio/requery/sql/ae;->dJn:Ldef/bth;

    invoke-interface {v0, p1, p2, p3}, Ldef/bth;->a(Ljava/sql/PreparedStatement;II)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 405
    iget-object v0, p0, Lio/requery/sql/ae;->dJo:Ldef/bti;

    invoke-interface {v0, p1, p2, p3, p4}, Ldef/bti;->a(Ljava/sql/PreparedStatement;IJ)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;IS)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 395
    iget-object v0, p0, Lio/requery/sql/ae;->dJp:Ldef/btj;

    invoke-interface {v0, p1, p2, p3}, Ldef/btj;->a(Ljava/sql/PreparedStatement;IS)V

    return-void
.end method

.method public a(Ljava/sql/PreparedStatement;IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 384
    iget-object v0, p0, Lio/requery/sql/ae;->dJr:Ldef/btd;

    invoke-interface {v0, p1, p2, p3}, Ldef/btd;->a(Ljava/sql/PreparedStatement;IZ)V

    return-void
.end method

.method aB(Ljava/lang/Class;)Lio/requery/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lio/requery/d<",
            "**>;"
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lio/requery/sql/ae;->dJk:Lio/requery/util/b;

    invoke-virtual {v0, p1}, Lio/requery/util/b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/d;

    if-nez v0, :cond_0

    .line 218
    invoke-virtual {p1}, Ljava/lang/Class;->isEnum()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 219
    iget-object p1, p0, Lio/requery/sql/ae;->dJk:Lio/requery/util/b;

    const-class v0, Ljava/lang/Enum;

    invoke-virtual {p1, v0}, Lio/requery/util/b;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lio/requery/d;

    :cond_0
    return-object v0
.end method

.method public c(Ljava/sql/ResultSet;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 320
    iget-object v0, p0, Lio/requery/sql/ae;->dJr:Ldef/btd;

    invoke-interface {v0, p1, p2}, Ldef/btd;->c(Ljava/sql/ResultSet;I)Z

    move-result p1

    return p1
.end method

.method public d(Ljava/sql/ResultSet;I)B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 325
    iget-object v0, p0, Lio/requery/sql/ae;->dJq:Ldef/bte;

    invoke-interface {v0, p1, p2}, Ldef/bte;->d(Ljava/sql/ResultSet;I)B

    move-result p1

    return p1
.end method

.method public e(Ljava/sql/ResultSet;I)S
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 330
    iget-object v0, p0, Lio/requery/sql/ae;->dJp:Ldef/btj;

    invoke-interface {v0, p1, p2}, Ldef/btj;->e(Ljava/sql/ResultSet;I)S

    move-result p1

    return p1
.end method

.method public f(Ljava/sql/ResultSet;I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lio/requery/sql/ae;->dJn:Ldef/bth;

    invoke-interface {v0, p1, p2}, Ldef/bth;->f(Ljava/sql/ResultSet;I)I

    move-result p1

    return p1
.end method

.method public g(Ljava/sql/ResultSet;I)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 340
    iget-object v0, p0, Lio/requery/sql/ae;->dJo:Ldef/bti;

    invoke-interface {v0, p1, p2}, Ldef/bti;->g(Ljava/sql/ResultSet;I)J

    move-result-wide p1

    return-wide p1
.end method

.method public h(Ljava/sql/ResultSet;I)F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 345
    iget-object v0, p0, Lio/requery/sql/ae;->dJs:Ldef/btg;

    invoke-interface {v0, p1, p2}, Ldef/btg;->h(Ljava/sql/ResultSet;I)F

    move-result p1

    return p1
.end method

.method public i(Ljava/sql/ResultSet;I)D
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 350
    iget-object v0, p0, Lio/requery/sql/ae;->dJt:Ldef/btf;

    invoke-interface {v0, p1, p2}, Ldef/btf;->i(Ljava/sql/ResultSet;I)D

    move-result-wide p1

    return-wide p1
.end method

.method public q(Lio/requery/meta/a;)Lio/requery/sql/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "**>;)",
            "Lio/requery/sql/z;"
        }
    .end annotation

    .line 226
    iget-object v0, p0, Lio/requery/sql/ae;->dJl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/sql/z;

    if-eqz v0, :cond_0

    return-object v0

    .line 230
    :cond_0
    invoke-interface {p1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v0

    .line 231
    invoke-interface {p1}, Lio/requery/meta/a;->aGO()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 232
    invoke-interface {p1}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v0

    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/a;

    invoke-interface {v0}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v0

    .line 234
    :cond_1
    invoke-interface {p1}, Lio/requery/meta/a;->aGv()Lio/requery/d;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 235
    invoke-interface {p1}, Lio/requery/meta/a;->aGv()Lio/requery/d;

    move-result-object v0

    .line 236
    invoke-interface {v0}, Lio/requery/d;->getPersistedType()Ljava/lang/Class;

    move-result-object v0

    .line 238
    :cond_2
    invoke-direct {p0, v0}, Lio/requery/sql/ae;->aC(Ljava/lang/Class;)Lio/requery/sql/z;

    move-result-object v0

    .line 239
    iget-object v1, p0, Lio/requery/sql/ae;->dJl:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public qN(I)Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 251
    iget-object v0, p0, Lio/requery/sql/ae;->dEn:Lio/requery/util/b;

    invoke-virtual {v0}, Lio/requery/util/b;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 252
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/sql/z;

    invoke-interface {v2}, Lio/requery/sql/z;->aJz()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 253
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Class;

    return-object p1

    .line 256
    :cond_1
    const-class p1, Ljava/lang/String;

    return-object p1
.end method
