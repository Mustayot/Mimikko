.class public Ldef/bnb;
.super Ldef/aal;
.source "TierBitRateBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "tibr"

.field private static final synthetic aKA:Ldef/cfr$b;

.field private static final synthetic aKB:Ldef/cfr$b;

.field private static final synthetic aKH:Ldef/cfr$b;

.field private static final synthetic aKo:Ldef/cfr$b;

.field private static final synthetic aKp:Ldef/cfr$b;

.field private static final synthetic aKq:Ldef/cfr$b;

.field private static final synthetic aKr:Ldef/cfr$b;

.field private static final synthetic aKs:Ldef/cfr$b;

.field private static final synthetic aKt:Ldef/cfr$b;

.field private static final synthetic aKu:Ldef/cfr$b;

.field private static final synthetic aLf:Ldef/cfr$b;

.field private static final synthetic aLg:Ldef/cfr$b;


# instance fields
.field bbT:J

.field bbU:J

.field dzm:J

.field dzn:J

.field dzo:J

.field dzp:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/bnb;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "tibr"

    .line 23
    invoke-direct {p0, v0}, Ldef/aal;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "TierBitRateBox.java"

    const-class v1, Ldef/bnb;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getBaseBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x34

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKo:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setBaseBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, "long"

    const-string v5, "baseBitRate"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x38

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKp:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getTierAvgBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x5c

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aLf:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setTierAvgBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, "long"

    const-string v5, "tierAvgBitRate"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x60

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aLg:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getMaxBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x3c

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKq:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setMaxBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, "long"

    const-string v5, "maxBitRate"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x40

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKr:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getAvgBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x44

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKs:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setAvgBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, "long"

    const-string v5, "avgBitRate"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x48

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKt:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getTierBaseBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x4c

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKu:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setTierBaseBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, "long"

    const-string v5, "tierBaseBitRate"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x50

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKA:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getTierMaxBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x54

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKB:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setTierMaxBitRate"

    const-string v3, "com.mp4parser.iso14496.part15.TierBitRateBox"

    const-string v4, "long"

    const-string v5, "tierMaxBitRate"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x58

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/bnb;->aKH:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method protected A(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 44
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bnb;->dzm:J

    .line 45
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bnb;->bbT:J

    .line 46
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bnb;->bbU:J

    .line 47
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bnb;->dzn:J

    .line 48
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bnb;->dzo:J

    .line 49
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bnb;->dzp:J

    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 33
    iget-wide v0, p0, Ldef/bnb;->dzm:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 34
    iget-wide v0, p0, Ldef/bnb;->bbT:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 35
    iget-wide v0, p0, Ldef/bnb;->bbU:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 36
    iget-wide v0, p0, Ldef/bnb;->dzn:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 37
    iget-wide v0, p0, Ldef/bnb;->dzo:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 38
    iget-wide v0, p0, Ldef/bnb;->dzp:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    return-void
.end method

.method protected BS()J
    .locals 2

    const-wide/16 v0, 0x18

    return-wide v0
.end method

.method public KV()J
    .locals 2

    sget-object v0, Ldef/bnb;->aKs:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 69
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/bnb;->bbU:J

    return-wide v0
.end method

.method public KX()J
    .locals 2

    sget-object v0, Ldef/bnb;->aKq:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 61
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/bnb;->bbT:J

    return-wide v0
.end method

.method public aEn()J
    .locals 2

    sget-object v0, Ldef/bnb;->aKo:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 53
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/bnb;->dzm:J

    return-wide v0
.end method

.method public aEo()J
    .locals 2

    sget-object v0, Ldef/bnb;->aKu:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 77
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/bnb;->dzn:J

    return-wide v0
.end method

.method public aEp()J
    .locals 2

    sget-object v0, Ldef/bnb;->aKB:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 85
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/bnb;->dzo:J

    return-wide v0
.end method

.method public aEq()J
    .locals 2

    sget-object v0, Ldef/bnb;->aLf:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 93
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/bnb;->dzp:J

    return-wide v0
.end method

.method public bj(J)V
    .locals 2

    sget-object v0, Ldef/bnb;->aKt:Ldef/cfr$b;

    invoke-static {p1, p2}, Ldef/cgs;->dU(J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 73
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-wide p1, p0, Ldef/bnb;->bbU:J

    return-void
.end method

.method public bl(J)V
    .locals 2

    sget-object v0, Ldef/bnb;->aKr:Ldef/cfr$b;

    invoke-static {p1, p2}, Ldef/cgs;->dU(J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 65
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-wide p1, p0, Ldef/bnb;->bbT:J

    return-void
.end method

.method public cZ(J)V
    .locals 2

    sget-object v0, Ldef/bnb;->aKp:Ldef/cfr$b;

    invoke-static {p1, p2}, Ldef/cgs;->dU(J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 57
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-wide p1, p0, Ldef/bnb;->dzm:J

    return-void
.end method

.method public da(J)V
    .locals 2

    sget-object v0, Ldef/bnb;->aKA:Ldef/cfr$b;

    invoke-static {p1, p2}, Ldef/cgs;->dU(J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 81
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-wide p1, p0, Ldef/bnb;->dzn:J

    return-void
.end method

.method public db(J)V
    .locals 2

    sget-object v0, Ldef/bnb;->aKH:Ldef/cfr$b;

    invoke-static {p1, p2}, Ldef/cgs;->dU(J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 89
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-wide p1, p0, Ldef/bnb;->dzo:J

    return-void
.end method

.method public dc(J)V
    .locals 2

    sget-object v0, Ldef/bnb;->aLg:Ldef/cfr$b;

    invoke-static {p1, p2}, Ldef/cgs;->dU(J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 97
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-wide p1, p0, Ldef/bnb;->dzp:J

    return-void
.end method
