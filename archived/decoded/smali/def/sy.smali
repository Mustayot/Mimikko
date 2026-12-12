.class public Ldef/sy;
.super Ldef/aan;
.source "ClassificationBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "clsf"

.field private static final synthetic aKA:Ldef/cfr$b;

.field private static final synthetic aKB:Ldef/cfr$b;

.field private static final synthetic aKo:Ldef/cfr$b;

.field private static final synthetic aKp:Ldef/cfr$b;

.field private static final synthetic aKq:Ldef/cfr$b;

.field private static final synthetic aKr:Ldef/cfr$b;

.field private static final synthetic aKs:Ldef/cfr$b;

.field private static final synthetic aKt:Ldef/cfr$b;

.field private static final synthetic aKu:Ldef/cfr$b;


# instance fields
.field private aKx:Ljava/lang/String;

.field private aKy:I

.field private aKz:Ljava/lang/String;

.field private language:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/sy;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "clsf"

    .line 41
    invoke-direct {p0, v0}, Ldef/aan;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "ClassificationBox.java"

    const-class v1, Ldef/sy;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getLanguage"

    const-string v3, "com.coremedia.iso.boxes.ClassificationBox"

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

    sput-object v0, Ldef/sy;->aKo:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getClassificationEntity"

    const-string v3, "com.coremedia.iso.boxes.ClassificationBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x30

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/sy;->aKp:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getClassificationTableIndex"

    const-string v3, "com.coremedia.iso.boxes.ClassificationBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "int"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x34

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/sy;->aKq:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getClassificationInfo"

    const-string v3, "com.coremedia.iso.boxes.ClassificationBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x38

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/sy;->aKr:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setClassificationEntity"

    const-string v3, "com.coremedia.iso.boxes.ClassificationBox"

    const-string v4, "java.lang.String"

    const-string v5, "classificationEntity"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x3c

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/sy;->aKs:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setClassificationTableIndex"

    const-string v3, "com.coremedia.iso.boxes.ClassificationBox"

    const-string v4, "int"

    const-string v5, "classificationTableIndex"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x40

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/sy;->aKt:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setLanguage"

    const-string v3, "com.coremedia.iso.boxes.ClassificationBox"

    const-string v4, "java.lang.String"

    const-string v5, "language"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x44

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/sy;->aKu:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setClassificationInfo"

    const-string v3, "com.coremedia.iso.boxes.ClassificationBox"

    const-string v4, "java.lang.String"

    const-string v5, "classificationInfo"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x48

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/sy;->aKA:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "toString"

    const-string v3, "com.coremedia.iso.boxes.ClassificationBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x65

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/sy;->aKB:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method public A(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 82
    invoke-virtual {p0, p1}, Ldef/sy;->F(Ljava/nio/ByteBuffer;)J

    const/4 v0, 0x4

    .line 83
    new-array v0, v0, [B

    .line 84
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 85
    invoke-static {v0}, Ldef/sl;->A([B)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/sy;->aKx:Ljava/lang/String;

    .line 86
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/sy;->aKy:I

    .line 87
    invoke-static {p1}, Ldef/sm;->x(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/sy;->language:Ljava/lang/String;

    .line 88
    invoke-static {p1}, Ldef/sm;->s(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/sy;->aKz:Ljava/lang/String;

    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 93
    iget-object v0, p0, Ldef/sy;->aKx:Ljava/lang/String;

    invoke-static {v0}, Ldef/sl;->bk(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 94
    iget v0, p0, Ldef/sy;->aKy:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 95
    iget-object v0, p0, Ldef/sy;->language:Ljava/lang/String;

    invoke-static {p1, v0}, Ldef/so;->a(Ljava/nio/ByteBuffer;Ljava/lang/String;)V

    .line 96
    iget-object v0, p0, Ldef/sy;->aKz:Ljava/lang/String;

    invoke-static {v0}, Ldef/sr;->bi(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    .line 97
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method protected BS()J
    .locals 2

    .line 77
    iget-object v0, p0, Ldef/sy;->aKz:Ljava/lang/String;

    invoke-static {v0}, Ldef/sr;->bl(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x1

    int-to-long v0, v0

    return-wide v0
.end method

.method public BY()Ljava/lang/String;
    .locals 2

    sget-object v0, Ldef/sy;->aKp:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 49
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-object v0, p0, Ldef/sy;->aKx:Ljava/lang/String;

    return-object v0
.end method

.method public BZ()I
    .locals 2

    sget-object v0, Ldef/sy;->aKq:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 53
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget v0, p0, Ldef/sy;->aKy:I

    return v0
.end method

.method public Ca()Ljava/lang/String;
    .locals 2

    sget-object v0, Ldef/sy;->aKr:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 57
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-object v0, p0, Ldef/sy;->aKz:Ljava/lang/String;

    return-object v0
.end method

.method public bo(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Ldef/sy;->aKs:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 61
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-object p1, p0, Ldef/sy;->aKx:Ljava/lang/String;

    return-void
.end method

.method public bp(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Ldef/sy;->aKA:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 73
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-object p1, p0, Ldef/sy;->aKz:Ljava/lang/String;

    return-void
.end method

.method public dg(I)V
    .locals 2

    sget-object v0, Ldef/sy;->aKt:Ldef/cfr$b;

    invoke-static {p1}, Ldef/cgs;->sL(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 65
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput p1, p0, Ldef/sy;->aKy:I

    return-void
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 2

    sget-object v0, Ldef/sy;->aKo:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 45
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-object v0, p0, Ldef/sy;->language:Ljava/lang/String;

    return-object v0
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Ldef/sy;->aKu:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 69
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-object p1, p0, Ldef/sy;->language:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Ldef/sy;->aKB:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 102
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ClassificationBox[language="

    .line 103
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/sy;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "classificationEntity="

    .line 104
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/sy;->BY()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";classificationTableIndex="

    .line 105
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/sy;->BZ()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";language="

    .line 106
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/sy;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";classificationInfo="

    .line 107
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/sy;->Ca()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    .line 108
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
