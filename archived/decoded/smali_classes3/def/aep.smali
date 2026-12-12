.class public Ldef/aep;
.super Ldef/aal;
.source "XtraBox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aep$a;,
        Ldef/aep$b;
    }
.end annotation


# static fields
.field public static final TYPE:Ljava/lang/String; = "Xtra"

.field private static final synthetic aKA:Ldef/cfr$b; = null

.field private static final synthetic aKB:Ldef/cfr$b; = null

.field private static final synthetic aKH:Ldef/cfr$b; = null

.field private static final synthetic aKo:Ldef/cfr$b; = null

.field private static final synthetic aKp:Ldef/cfr$b; = null

.field private static final synthetic aKq:Ldef/cfr$b; = null

.field private static final synthetic aKr:Ldef/cfr$b; = null

.field private static final synthetic aKs:Ldef/cfr$b; = null

.field private static final synthetic aKt:Ldef/cfr$b; = null

.field private static final synthetic aKu:Ldef/cfr$b; = null

.field private static final synthetic aLf:Ldef/cfr$b; = null

.field public static final bjp:I = 0x8

.field public static final bjq:I = 0x13

.field public static final bjr:I = 0x15

.field public static final bjs:I = 0x48

.field private static final bjv:J = 0xa9730b66800L

.field private static final bjw:J = 0x2710L


# instance fields
.field aET:Ljava/nio/ByteBuffer;

.field private bjt:Z

.field bju:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ldef/aep$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/aep;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "Xtra"

    .line 62
    invoke-direct {p0, v0}, Ldef/aal;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Ldef/aep;->bjt:Z

    .line 57
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Ldef/aep;->bju:Ljava/util/Vector;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Ldef/aal;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p0, Ldef/aep;->bjt:Z

    .line 57
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Ldef/aep;->bju:Ljava/util/Vector;

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "XtraBox.java"

    const-class v1, Ldef/aep;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "toString"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x58

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKo:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getAllTagNames"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "[Ljava.lang.String;"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x97

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKp:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setTagValue"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, "java.lang.String:long"

    const-string v5, "name:value"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x121

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aLf:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getFirstStringValue"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, "java.lang.String"

    const-string v5, "name"

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xa6

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKq:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getFirstDateValue"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, "java.lang.String"

    const-string v5, "name"

    const-string v6, ""

    const-string v7, "java.util.Date"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xb7

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKr:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getFirstLongValue"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, "java.lang.String"

    const-string v5, "name"

    const-string v6, ""

    const-string v7, "java.lang.Long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xc8

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKs:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getValues"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, "java.lang.String"

    const-string v5, "name"

    const-string v6, ""

    const-string v7, "[Ljava.lang.Object;"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xd8

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKt:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "removeTag"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, "java.lang.String"

    const-string v5, "name"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xec

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKu:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setTagValues"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, "java.lang.String:[Ljava.lang.String;"

    const-string v5, "name:values"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xf9

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKA:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setTagValue"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, "java.lang.String:java.lang.String"

    const-string v5, "name:value"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x109

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKB:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setTagValue"

    const-string v3, "com.googlecode.mp4parser.boxes.microsoft.XtraBox"

    const-string v4, "java.lang.String:java.util.Date"

    const-string v5, "name:date"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x114

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/aep;->aKH:Ldef/cfr$b;

    return-void
.end method

.method private ME()I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 81
    :goto_0
    iget-object v2, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    return v1

    .line 82
    :cond_0
    iget-object v2, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/aep$a;

    invoke-static {v2}, Ldef/aep$a;->a(Ldef/aep$a;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static bq(J)J
    .locals 2

    const-wide/16 v0, 0x2710

    .line 515
    div-long/2addr p0, v0

    const-wide v0, 0xa9730b66800L

    sub-long/2addr p0, v0

    return-wide p0
.end method

.method private static br(J)J
    .locals 2

    const-wide v0, 0xa9730b66800L

    add-long/2addr p0, v0

    const-wide/16 v0, 0x2710

    mul-long p0, p0, v0

    return-wide p0
.end method

.method static synthetic bs(J)J
    .locals 0

    .line 514
    invoke-static {p0, p1}, Ldef/aep;->bq(J)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic bt(J)J
    .locals 0

    .line 518
    invoke-static {p0, p1}, Ldef/aep;->br(J)J

    move-result-wide p0

    return-wide p0
.end method

.method private cX(Ljava/lang/String;)Ldef/aep$a;
    .locals 3

    .line 297
    iget-object v0, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 p1, 0x0

    return-object p1

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/aep$a;

    .line 298
    invoke-static {v1}, Ldef/aep$a;->c(Ldef/aep$a;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1
.end method

.method private static e(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    .locals 1

    :try_start_0
    const-string v0, "US-ASCII"

    .line 524
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 526
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Shouldn\'t happen"

    invoke-direct {p1, v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static f(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    .locals 3

    .line 551
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 552
    :goto_0
    array-length v2, p1

    if-lt v1, v2, :cond_0

    .line 555
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putChar(C)Ljava/nio/ByteBuffer;

    return-void

    .line 553
    :cond_0
    aget-char v2, p1, v1

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->putChar(C)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private static g(Ljava/nio/ByteBuffer;I)Ljava/lang/String;
    .locals 1

    .line 531
    new-array p1, p1, [B

    .line 532
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 534
    :try_start_0
    new-instance p0, Ljava/lang/String;

    const-string v0, "US-ASCII"

    invoke-direct {p0, p1, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 536
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Shouldn\'t happen"

    invoke-direct {p1, v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method static synthetic g(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    .locals 0

    .line 522
    invoke-static {p0, p1}, Ldef/aep;->e(Ljava/nio/ByteBuffer;Ljava/lang/String;)V

    return-void
.end method

.method private static h(Ljava/nio/ByteBuffer;I)Ljava/lang/String;
    .locals 3

    .line 542
    div-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, -0x1

    new-array v0, p1, [C

    const/4 v1, 0x0

    :goto_0
    if-lt v1, p1, :cond_0

    .line 546
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getChar()C

    .line 547
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0

    .line 544
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getChar()C

    move-result v2

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method static synthetic h(Ljava/nio/ByteBuffer;Ljava/lang/String;)V
    .locals 0

    .line 550
    invoke-static {p0, p1}, Ldef/aep;->f(Ljava/nio/ByteBuffer;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic i(Ljava/nio/ByteBuffer;I)Ljava/lang/String;
    .locals 0

    .line 530
    invoke-static {p0, p1}, Ldef/aep;->g(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic j(Ljava/nio/ByteBuffer;I)Ljava/lang/String;
    .locals 0

    .line 541
    invoke-static {p0, p1}, Ldef/aep;->h(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public A(Ljava/nio/ByteBuffer;)V
    .locals 6

    .line 109
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 110
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Ldef/aep;->aET:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 111
    iput-boolean v1, p0, Ldef/aep;->bjt:Z

    .line 113
    :try_start_0
    iget-object v2, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->clear()V

    .line 114
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-gtz v2, :cond_1

    .line 119
    invoke-direct {p0}, Ldef/aep;->ME()I

    move-result v2

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    .line 123
    iput-boolean v0, p0, Ldef/aep;->bjt:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    :goto_1
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    goto :goto_2

    .line 121
    :cond_0
    :try_start_1
    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Improperly handled Xtra tag: Calculated sizes don\'t match ( "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 115
    :cond_1
    new-instance v2, Ldef/aep$a;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ldef/aep$a;-><init>(Ldef/aep$a;)V

    .line 116
    invoke-static {v2, p1}, Ldef/aep$a;->a(Ldef/aep$a;Ljava/nio/ByteBuffer;)V

    .line 117
    iget-object v3, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 125
    :try_start_2
    iput-boolean v1, p0, Ldef/aep;->bjt:Z

    .line 126
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Malformed Xtra Tag detected: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 127
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 128
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :goto_2
    return-void

    .line 130
    :goto_3
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 131
    throw v0
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 136
    iget-boolean v0, p0, Ldef/aep;->bjt:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 137
    :goto_0
    iget-object v1, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_1

    .line 138
    :cond_0
    iget-object v1, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/aep$a;

    invoke-static {v1, p1}, Ldef/aep$a;->b(Ldef/aep$a;Ljava/nio/ByteBuffer;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 141
    :cond_1
    iget-object v0, p0, Ldef/aep;->aET:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 142
    iget-object v0, p0, Ldef/aep;->aET:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    :goto_1
    return-void
.end method

.method protected BS()J
    .locals 2

    .line 72
    iget-boolean v0, p0, Ldef/aep;->bjt:Z

    if-eqz v0, :cond_0

    .line 73
    invoke-direct {p0}, Ldef/aep;->ME()I

    move-result v0

    int-to-long v0, v0

    return-wide v0

    .line 75
    :cond_0
    iget-object v0, p0, Ldef/aep;->aET:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public E(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Ldef/aep;->aKB:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1, p2}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 266
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-virtual {p0, p1, v0}, Ldef/aep;->c(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public MF()[Ljava/lang/String;
    .locals 3

    sget-object v0, Ldef/aep;->aKp:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 152
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-object v0, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 153
    :goto_0
    iget-object v2, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    return-object v0

    .line 154
    :cond_0
    iget-object v2, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/aep$a;

    .line 155
    invoke-static {v2}, Ldef/aep$a;->c(Ldef/aep$a;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public a(Ljava/lang/String;Ljava/util/Date;)V
    .locals 3

    sget-object v0, Ldef/aep;->aKH:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1, p2}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 277
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    invoke-virtual {p0, p1}, Ldef/aep;->cW(Ljava/lang/String;)V

    .line 278
    new-instance v0, Ldef/aep$a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ldef/aep$a;-><init>(Ljava/lang/String;Ldef/aep$a;)V

    .line 279
    invoke-static {v0}, Ldef/aep$a;->b(Ldef/aep$a;)Ljava/util/Vector;

    move-result-object p1

    new-instance v2, Ldef/aep$b;

    invoke-direct {v2, p2, v1}, Ldef/aep$b;-><init>(Ljava/util/Date;Ldef/aep$b;)V

    invoke-virtual {p1, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 280
    iget-object p1, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {p1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public c(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 5

    sget-object v0, Ldef/aep;->aKA:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1, p2}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 250
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    invoke-virtual {p0, p1}, Ldef/aep;->cW(Ljava/lang/String;)V

    .line 251
    new-instance v0, Ldef/aep$a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ldef/aep$a;-><init>(Ljava/lang/String;Ldef/aep$a;)V

    const/4 p1, 0x0

    .line 252
    :goto_0
    array-length v2, p2

    if-lt p1, v2, :cond_0

    .line 255
    iget-object p1, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {p1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void

    .line 253
    :cond_0
    invoke-static {v0}, Ldef/aep$a;->b(Ldef/aep$a;)Ljava/util/Vector;

    move-result-object v2

    new-instance v3, Ldef/aep$b;

    aget-object v4, p2, p1

    invoke-direct {v3, v4, v1}, Ldef/aep$b;-><init>(Ljava/lang/String;Ldef/aep$b;)V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0
.end method

.method public cS(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    sget-object v0, Ldef/aep;->aKq:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 167
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    invoke-virtual {p0, p1}, Ldef/aep;->cV(Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object p1

    .line 168
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    aget-object v2, p1, v1

    .line 169
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 170
    check-cast v2, Ljava/lang/String;

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public cT(Ljava/lang/String;)Ljava/util/Date;
    .locals 4

    sget-object v0, Ldef/aep;->aKr:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 184
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    invoke-virtual {p0, p1}, Ldef/aep;->cV(Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object p1

    .line 185
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    aget-object v2, p1, v1

    .line 186
    instance-of v3, v2, Ljava/util/Date;

    if-eqz v3, :cond_1

    .line 187
    check-cast v2, Ljava/util/Date;

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public cU(Ljava/lang/String;)Ljava/lang/Long;
    .locals 4

    sget-object v0, Ldef/aep;->aKs:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 201
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    invoke-virtual {p0, p1}, Ldef/aep;->cV(Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object p1

    .line 202
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    aget-object v2, p1, v1

    .line 203
    instance-of v3, v2, Ljava/lang/Long;

    if-eqz v3, :cond_1

    .line 204
    check-cast v2, Ljava/lang/Long;

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public cV(Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3

    sget-object v0, Ldef/aep;->aKt:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 217
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    invoke-direct {p0, p1}, Ldef/aep;->cX(Ljava/lang/String;)Ldef/aep$a;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 220
    invoke-static {p1}, Ldef/aep$a;->b(Ldef/aep$a;)Ljava/util/Vector;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Object;

    .line 221
    :goto_0
    invoke-static {p1}, Ldef/aep$a;->b(Ldef/aep$a;)Ljava/util/Vector;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    goto :goto_1

    .line 222
    :cond_0
    invoke-static {p1}, Ldef/aep$a;->b(Ldef/aep$a;)Ljava/util/Vector;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/aep$b;

    invoke-static {v2}, Ldef/aep$b;->b(Ldef/aep$b;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 225
    :cond_1
    new-array v1, v0, [Ljava/lang/Object;

    :goto_1
    return-object v1
.end method

.method public cW(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Ldef/aep;->aKu:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 237
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    invoke-direct {p0, p1}, Ldef/aep;->cX(Ljava/lang/String;)Ldef/aep$a;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 239
    iget-object v0, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public d(Ljava/lang/String;J)V
    .locals 3

    sget-object v0, Ldef/aep;->aLf:Ldef/cfr$b;

    invoke-static {p2, p3}, Ldef/cgs;->dU(J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, p1, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 290
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    invoke-virtual {p0, p1}, Ldef/aep;->cW(Ljava/lang/String;)V

    .line 291
    new-instance v0, Ldef/aep$a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ldef/aep$a;-><init>(Ljava/lang/String;Ldef/aep$a;)V

    .line 292
    invoke-static {v0}, Ldef/aep$a;->b(Ldef/aep$a;)Ljava/util/Vector;

    move-result-object p1

    new-instance v2, Ldef/aep$b;

    invoke-direct {v2, p2, p3, v1}, Ldef/aep$b;-><init>(JLdef/aep$b;)V

    invoke-virtual {p1, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 293
    iget-object p1, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {p1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    sget-object v0, Ldef/aep;->aKo:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 89
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    invoke-virtual {p0}, Ldef/aep;->JB()Z

    move-result v0

    if-nez v0, :cond_0

    .line 90
    invoke-virtual {p0}, Ldef/aep;->Jz()V

    .line 92
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "XtraBox["

    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 94
    iget-object v1, p0, Ldef/aep;->bju:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v1, "]"

    .line 102
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 103
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 94
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/aep$a;

    .line 95
    invoke-static {v2}, Ldef/aep$a;->b(Ldef/aep$a;)Ljava/util/Vector;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/aep$b;

    .line 96
    invoke-static {v2}, Ldef/aep$a;->c(Ldef/aep$a;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v5, "="

    .line 97
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 98
    invoke-virtual {v4}, Ldef/aep$b;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v4, ";"

    .line 99
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1
.end method
