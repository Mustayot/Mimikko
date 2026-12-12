.class public Ldef/vg;
.super Ldef/aan;
.source "AppleDataRateBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "rmdr"

.field private static final synthetic aKo:Ldef/cfr$b;


# instance fields
.field private aMJ:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/vg;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "rmdr"

    .line 33
    invoke-direct {p0, v0}, Ldef/aan;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "AppleDataRateBox.java"

    const-class v1, Ldef/vg;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getDataRate"

    const-string v3, "com.coremedia.iso.boxes.apple.AppleDataRateBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x35

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/vg;->aKo:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method public A(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 42
    invoke-virtual {p0, p1}, Ldef/vg;->F(Ljava/nio/ByteBuffer;)J

    .line 43
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/vg;->aMJ:J

    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 48
    invoke-virtual {p0, p1}, Ldef/vg;->G(Ljava/nio/ByteBuffer;)V

    .line 49
    iget-wide v0, p0, Ldef/vg;->aMJ:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    return-void
.end method

.method protected BS()J
    .locals 2

    const-wide/16 v0, 0x8

    return-wide v0
.end method

.method public DU()J
    .locals 2

    sget-object v0, Ldef/vg;->aKo:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 54
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/vg;->aMJ:J

    return-wide v0
.end method
