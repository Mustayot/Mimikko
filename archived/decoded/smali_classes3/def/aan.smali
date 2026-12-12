.class public abstract Ldef/aan;
.super Ldef/aal;
.source "AbstractFullBox.java"

# interfaces
.implements Ldef/tn;


# static fields
.field private static final synthetic aKo:Ldef/cfr$b;

.field private static final synthetic aKp:Ldef/cfr$b;


# instance fields
.field private flags:I

.field private version:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/aan;->BT()V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Ldef/aal;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;[B)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2}, Ldef/aal;-><init>(Ljava/lang/String;[B)V

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "AbstractFullBox.java"

    const-class v1, Ldef/aan;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setVersion"

    const-string v3, "com.googlecode.mp4parser.AbstractFullBox"

    const-string v4, "int"

    const-string v5, "version"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x33

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aan;->aKo:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setFlags"

    const-string v3, "com.googlecode.mp4parser.AbstractFullBox"

    const-string v4, "int"

    const-string v5, "flags"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x40

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aan;->aKp:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method protected final F(Ljava/nio/ByteBuffer;)J
    .locals 2

    .line 76
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/aan;->version:I

    .line 77
    invoke-static {p1}, Ldef/sm;->o(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/aan;->flags:I

    const-wide/16 v0, 0x4

    return-wide v0
.end method

.method protected final G(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 82
    iget v0, p0, Ldef/aan;->version:I

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 83
    iget v0, p0, Ldef/aan;->flags:I

    invoke-static {p1, v0}, Ldef/so;->c(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method public getFlags()I
    .locals 1
    .annotation runtime Ldef/aaw;
    .end annotation

    .line 58
    iget-boolean v0, p0, Ldef/aan;->baj:Z

    if-nez v0, :cond_0

    .line 59
    invoke-virtual {p0}, Ldef/aan;->Jz()V

    .line 61
    :cond_0
    iget v0, p0, Ldef/aan;->flags:I

    return v0
.end method

.method public getVersion()I
    .locals 1
    .annotation runtime Ldef/aaw;
    .end annotation

    .line 45
    iget-boolean v0, p0, Ldef/aan;->baj:Z

    if-nez v0, :cond_0

    .line 46
    invoke-virtual {p0}, Ldef/aan;->Jz()V

    .line 48
    :cond_0
    iget v0, p0, Ldef/aan;->version:I

    return v0
.end method

.method public setFlags(I)V
    .locals 2

    sget-object v0, Ldef/aan;->aKp:Ldef/cfr$b;

    invoke-static {p1}, Ldef/cgs;->sL(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 65
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput p1, p0, Ldef/aan;->flags:I

    return-void
.end method

.method public setVersion(I)V
    .locals 2

    sget-object v0, Ldef/aan;->aKo:Ldef/cfr$b;

    invoke-static {p1}, Ldef/cgs;->sL(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 52
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput p1, p0, Ldef/aan;->version:I

    return-void
.end method
