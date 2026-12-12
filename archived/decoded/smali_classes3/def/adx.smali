.class public Ldef/adx;
.super Ldef/aan;
.source "CleanApertureAtom.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "clef"

.field private static final synthetic aKo:Ldef/cfr$b;

.field private static final synthetic aKp:Ldef/cfr$b;

.field private static final synthetic aKq:Ldef/cfr$b;

.field private static final synthetic aKr:Ldef/cfr$b;


# instance fields
.field aMB:D

.field ix:D


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/adx;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "clef"

    .line 22
    invoke-direct {p0, v0}, Ldef/aan;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "CleanApertureAtom.java"

    const-class v1, Ldef/adx;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getWidth"

    const-string v3, "com.googlecode.mp4parser.boxes.apple.CleanApertureAtom"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "double"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x2d

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/adx;->aKo:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setWidth"

    const-string v3, "com.googlecode.mp4parser.boxes.apple.CleanApertureAtom"

    const-string v4, "double"

    const-string v5, "width"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x31

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/adx;->aKp:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getHeight"

    const-string v3, "com.googlecode.mp4parser.boxes.apple.CleanApertureAtom"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "double"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x35

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/adx;->aKq:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setHeight"

    const-string v3, "com.googlecode.mp4parser.boxes.apple.CleanApertureAtom"

    const-string v4, "double"

    const-string v5, "height"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x39

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/adx;->aKr:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method protected A(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 40
    invoke-virtual {p0, p1}, Ldef/adx;->F(Ljava/nio/ByteBuffer;)J

    .line 41
    invoke-static {p1}, Ldef/sm;->u(Ljava/nio/ByteBuffer;)D

    move-result-wide v0

    iput-wide v0, p0, Ldef/adx;->ix:D

    .line 42
    invoke-static {p1}, Ldef/sm;->u(Ljava/nio/ByteBuffer;)D

    move-result-wide v0

    iput-wide v0, p0, Ldef/adx;->aMB:D

    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 33
    invoke-virtual {p0, p1}, Ldef/adx;->G(Ljava/nio/ByteBuffer;)V

    .line 34
    iget-wide v0, p0, Ldef/adx;->ix:D

    invoke-static {p1, v0, v1}, Ldef/so;->a(Ljava/nio/ByteBuffer;D)V

    .line 35
    iget-wide v0, p0, Ldef/adx;->aMB:D

    invoke-static {p1, v0, v1}, Ldef/so;->a(Ljava/nio/ByteBuffer;D)V

    return-void
.end method

.method protected BS()J
    .locals 2

    const-wide/16 v0, 0xc

    return-wide v0
.end method

.method public DM()D
    .locals 2

    sget-object v0, Ldef/adx;->aKq:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 54
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/adx;->aMB:D

    return-wide v0
.end method

.method public cw()D
    .locals 2

    sget-object v0, Ldef/adx;->aKo:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 46
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/adx;->ix:D

    return-wide v0
.end method

.method public l(D)V
    .locals 2

    sget-object v0, Ldef/adx;->aKp:Ldef/cfr$b;

    invoke-static {p1, p2}, Ldef/cgs;->ab(D)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 50
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-wide p1, p0, Ldef/adx;->ix:D

    return-void
.end method

.method public m(D)V
    .locals 2

    sget-object v0, Ldef/adx;->aKr:Ldef/cfr$b;

    invoke-static {p1, p2}, Ldef/cgs;->ab(D)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 58
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-wide p1, p0, Ldef/adx;->aMB:D

    return-void
.end method
