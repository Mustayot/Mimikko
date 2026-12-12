.class public Ldef/cgr;
.super Ljava/lang/Object;
.source "CFlowStack.java"


# static fields
.field private static ebh:Ldef/cgx;


# instance fields
.field private ebj:Ldef/cgw;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 59
    invoke-static {}, Ldef/cgr;->aWS()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    sget-object v0, Ldef/cgr;->ebh:Ldef/cgx;

    invoke-interface {v0}, Ldef/cgx;->aXd()Ldef/cgw;

    move-result-object v0

    iput-object v0, p0, Ldef/cgr;->ebj:Ldef/cgw;

    return-void
.end method

.method private static aU(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 147
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object p1
.end method

.method private static aWQ()Ldef/cgx;
    .locals 1

    .line 124
    new-instance v0, Ldef/cgy;

    invoke-direct {v0}, Ldef/cgy;-><init>()V

    return-object v0
.end method

.method private static aWR()Ldef/cgx;
    .locals 1

    .line 125
    new-instance v0, Ldef/cgz;

    invoke-direct {v0}, Ldef/cgz;-><init>()V

    return-object v0
.end method

.method private static aWS()V
    .locals 4

    const-string v0, "aspectj.runtime.cflowstack.usethreadlocal"

    const-string v1, "unspecified"

    .line 128
    invoke-static {v0, v1}, Ldef/cgr;->aU(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "unspecified"

    .line 130
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    const-string v0, "java.class.version"

    const-string v1, "0.0"

    .line 131
    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "46.0"

    .line 133
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    :cond_0
    :goto_0
    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const-string v1, "yes"

    .line 135
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz v2, :cond_3

    .line 139
    invoke-static {}, Ldef/cgr;->aWQ()Ldef/cgx;

    move-result-object v0

    sput-object v0, Ldef/cgr;->ebh:Ldef/cgx;

    goto :goto_2

    .line 141
    :cond_3
    invoke-static {}, Ldef/cgr;->aWR()Ldef/cgx;

    move-result-object v0

    sput-object v0, Ldef/cgr;->ebh:Ldef/cgx;

    :goto_2
    return-void
.end method

.method public static aWT()Ljava/lang/String;
    .locals 1

    .line 157
    sget-object v0, Ldef/cgr;->ebh:Ldef/cgx;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private aWU()Ljava/util/Stack;
    .locals 1

    .line 67
    iget-object v0, p0, Ldef/cgr;->ebj:Ldef/cgw;

    invoke-interface {v0}, Ldef/cgw;->aWU()Ljava/util/Stack;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public aTc()V
    .locals 1

    .line 84
    invoke-direct {p0}, Ldef/cgr;->aWU()Ljava/util/Stack;

    move-result-object v0

    .line 85
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 86
    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Ldef/cgr;->ebj:Ldef/cgw;

    invoke-interface {v0}, Ldef/cgw;->aXc()V

    :cond_0
    return-void
.end method

.method public aWV()Ljava/lang/Object;
    .locals 1

    .line 103
    invoke-virtual {p0}, Ldef/cgr;->aWW()Ldef/cgn;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0}, Ldef/cgn;->aWK()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 105
    :cond_0
    new-instance v0, Ldef/cfs;

    invoke-direct {v0}, Ldef/cfs;-><init>()V

    throw v0
.end method

.method public aWW()Ldef/cgn;
    .locals 2

    .line 109
    invoke-direct {p0}, Ldef/cgr;->aWU()Ljava/util/Stack;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 111
    :cond_0
    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/cgn;

    return-object v0
.end method

.method public aWX()Ldef/cgn;
    .locals 2

    .line 115
    invoke-direct {p0}, Ldef/cgr;->aWU()Ljava/util/Stack;

    move-result-object v0

    .line 116
    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 117
    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/cgn;

    return-object v0
.end method

.method public aj([Ljava/lang/Object;)V
    .locals 2

    .line 80
    invoke-direct {p0}, Ldef/cgr;->aWU()Ljava/util/Stack;

    move-result-object v0

    new-instance v1, Ldef/cgq;

    invoke-direct {v1, p1}, Ldef/cgq;-><init>([Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public dJ(Ljava/lang/Object;)V
    .locals 2

    .line 76
    invoke-direct {p0}, Ldef/cgr;->aWU()Ljava/util/Stack;

    move-result-object v0

    new-instance v1, Ldef/cgn;

    invoke-direct {v1, p1}, Ldef/cgn;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public get(I)Ljava/lang/Object;
    .locals 1

    .line 98
    invoke-virtual {p0}, Ldef/cgr;->aWW()Ldef/cgn;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 99
    :cond_0
    invoke-virtual {v0, p1}, Ldef/cgn;->get(I)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public isValid()Z
    .locals 1

    .line 121
    invoke-direct {p0}, Ldef/cgr;->aWU()Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public peek()Ljava/lang/Object;
    .locals 2

    .line 92
    invoke-direct {p0}, Ldef/cgr;->aWU()Ljava/util/Stack;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 94
    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 93
    :cond_0
    new-instance v0, Ldef/cfs;

    invoke-direct {v0}, Ldef/cfs;-><init>()V

    throw v0
.end method

.method public push(Ljava/lang/Object;)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ldef/cgr;->aWU()Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
