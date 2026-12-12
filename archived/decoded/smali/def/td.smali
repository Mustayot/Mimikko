.class public Ldef/td;
.super Ldef/aan;
.source "DataEntryUrlBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "url "

.field private static final synthetic aKo:Ldef/cfr$b;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/td;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "url "

    .line 33
    invoke-direct {p0, v0}, Ldef/aan;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "DataEntryUrlBox.java"

    const-class v1, Ldef/td;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "toString"

    const-string v3, "com.coremedia.iso.boxes.DataEntryUrlBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x33

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/td;->aKo:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method public A(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 38
    invoke-virtual {p0, p1}, Ldef/td;->F(Ljava/nio/ByteBuffer;)J

    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Ldef/td;->G(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method protected BS()J
    .locals 2

    const-wide/16 v0, 0x4

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Ldef/td;->aKo:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 52
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    const-string v0, "DataEntryUrlBox[]"

    return-object v0
.end method
