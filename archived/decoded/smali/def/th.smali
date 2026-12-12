.class public Ldef/th;
.super Ldef/aan;
.source "DescriptionBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "dscp"

.field private static final synthetic aKo:Ldef/cfr$b;

.field private static final synthetic aKp:Ldef/cfr$b;

.field private static final synthetic aKq:Ldef/cfr$b;

.field private static final synthetic aKr:Ldef/cfr$b;

.field private static final synthetic aKs:Ldef/cfr$b;


# instance fields
.field private description:Ljava/lang/String;

.field private language:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/th;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "dscp"

    .line 37
    invoke-direct {p0, v0}, Ldef/aan;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "DescriptionBox.java"

    const-class v1, Ldef/th;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getLanguage"

    const-string v3, "com.coremedia.iso.boxes.DescriptionBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x28

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/th;->aKo:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getDescription"

    const-string v3, "com.coremedia.iso.boxes.DescriptionBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x2c

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/th;->aKp:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "toString"

    const-string v3, "com.coremedia.iso.boxes.DescriptionBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x43

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/th;->aKq:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setLanguage"

    const-string v3, "com.coremedia.iso.boxes.DescriptionBox"

    const-string v4, "java.lang.String"

    const-string v5, "language"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x47

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/th;->aKr:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setDescription"

    const-string v3, "com.coremedia.iso.boxes.DescriptionBox"

    const-string v4, "java.lang.String"

    const-string v5, "description"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x4b

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/th;->aKs:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method public A(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 54
    invoke-virtual {p0, p1}, Ldef/th;->F(Ljava/nio/ByteBuffer;)J

    .line 55
    invoke-static {p1}, Ldef/sm;->x(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/th;->language:Ljava/lang/String;

    .line 56
    invoke-static {p1}, Ldef/sm;->s(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/th;->description:Ljava/lang/String;

    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 61
    invoke-virtual {p0, p1}, Ldef/th;->G(Ljava/nio/ByteBuffer;)V

    .line 62
    iget-object v0, p0, Ldef/th;->language:Ljava/lang/String;

    invoke-static {p1, v0}, Ldef/so;->a(Ljava/nio/ByteBuffer;Ljava/lang/String;)V

    .line 63
    iget-object v0, p0, Ldef/th;->description:Ljava/lang/String;

    invoke-static {v0}, Ldef/sr;->bi(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    .line 64
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method protected BS()J
    .locals 2

    .line 49
    iget-object v0, p0, Ldef/th;->description:Ljava/lang/String;

    invoke-static {v0}, Ldef/sr;->bl(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x7

    int-to-long v0, v0

    return-wide v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 2

    sget-object v0, Ldef/th;->aKp:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 45
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-object v0, p0, Ldef/th;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 2

    sget-object v0, Ldef/th;->aKo:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 41
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-object v0, p0, Ldef/th;->language:Ljava/lang/String;

    return-object v0
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Ldef/th;->aKs:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 76
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-object p1, p0, Ldef/th;->description:Ljava/lang/String;

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Ldef/th;->aKr:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 72
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-object p1, p0, Ldef/th;->language:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Ldef/th;->aKq:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 68
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DescriptionBox[language="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ldef/th;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/th;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
