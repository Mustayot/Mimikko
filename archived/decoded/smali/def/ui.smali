.class public Ldef/ui;
.super Ldef/aan;
.source "RecordingYearBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "yrrc"

.field private static final synthetic aKo:Ldef/cfr$b;

.field private static final synthetic aKp:Ldef/cfr$b;


# instance fields
.field aMd:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/ui;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "yrrc"

    .line 34
    invoke-direct {p0, v0}, Ldef/aan;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "RecordingYearBox.java"

    const-class v1, Ldef/ui;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getRecordingYear"

    const-string v3, "com.coremedia.iso.boxes.RecordingYearBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "int"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x2a

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/ui;->aKo:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setRecordingYear"

    const-string v3, "com.coremedia.iso.boxes.RecordingYearBox"

    const-string v4, "int"

    const-string v5, "recordingYear"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x2e

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/ui;->aKp:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method public A(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 53
    invoke-virtual {p0, p1}, Ldef/ui;->F(Ljava/nio/ByteBuffer;)J

    .line 54
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/ui;->aMd:I

    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 59
    invoke-virtual {p0, p1}, Ldef/ui;->G(Ljava/nio/ByteBuffer;)V

    .line 60
    iget v0, p0, Ldef/ui;->aMd:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method protected BS()J
    .locals 2

    const-wide/16 v0, 0x6

    return-wide v0
.end method

.method public Dc()I
    .locals 2

    sget-object v0, Ldef/ui;->aKo:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 43
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget v0, p0, Ldef/ui;->aMd:I

    return v0
.end method

.method public dy(I)V
    .locals 2

    sget-object v0, Ldef/ui;->aKp:Ldef/cfr$b;

    invoke-static {p1}, Ldef/cgs;->sL(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 47
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput p1, p0, Ldef/ui;->aMd:I

    return-void
.end method
