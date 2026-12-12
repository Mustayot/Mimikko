.class public Ldef/wa;
.super Ldef/aan;
.source "TrackFragmentRandomAccessBox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/wa$a;
    }
.end annotation


# static fields
.field public static final TYPE:Ljava/lang/String; = "tfra"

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

.field private static final synthetic aLC:Ldef/cfr$b;

.field private static final synthetic aLf:Ldef/cfr$b;

.field private static final synthetic aLg:Ldef/cfr$b;


# instance fields
.field private aDZ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/wa$a;",
            ">;"
        }
    .end annotation
.end field

.field private aMy:J

.field private aNp:I

.field private aNq:I

.field private aNr:I

.field private aNs:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/wa;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "tfra"

    .line 66
    invoke-direct {p0, v0}, Ldef/aan;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 60
    iput v0, p0, Ldef/wa;->aNq:I

    .line 61
    iput v0, p0, Ldef/wa;->aNr:I

    .line 62
    iput v0, p0, Ldef/wa;->aNs:I

    .line 63
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ldef/wa;->aDZ:Ljava/util/List;

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "TrackFragmentRandomAccessBox.java"

    const-class v1, Ldef/wa;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setTrackId"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, "long"

    const-string v5, "trackId"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x91

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKo:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setLengthSizeOfTrafNum"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, "int"

    const-string v5, "lengthSizeOfTrafNum"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x95

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKp:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getEntries"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.util.List"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xb9

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aLf:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setEntries"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, "java.util.List"

    const-string v5, "entries"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xbd

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aLg:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "toString"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "java.lang.String"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x122

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aLC:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setLengthSizeOfTrunNum"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, "int"

    const-string v5, "lengthSizeOfTrunNum"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x99

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKq:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "setLengthSizeOfSampleNum"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, "int"

    const-string v5, "lengthSizeOfSampleNum"

    const-string v6, ""

    const-string v7, "void"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x9d

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKr:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getTrackId"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xa1

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKs:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getReserved"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "int"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xa5

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKt:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getLengthSizeOfTrafNum"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "int"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xa9

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKu:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getLengthSizeOfTrunNum"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "int"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xad

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKA:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getLengthSizeOfSampleNum"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "int"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xb1

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKB:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getNumberOfEntries"

    const-string v3, "com.coremedia.iso.boxes.fragment.TrackFragmentRandomAccessBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0xb5

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/wa;->aKH:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method public A(Ljava/nio/ByteBuffer;)V
    .locals 7

    .line 87
    invoke-virtual {p0, p1}, Ldef/wa;->F(Ljava/nio/ByteBuffer;)J

    .line 88
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/wa;->aMy:J

    .line 89
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    const/4 v2, 0x6

    shr-long v2, v0, v2

    long-to-int v2, v2

    .line 90
    iput v2, p0, Ldef/wa;->aNp:I

    const-wide/16 v2, 0x3f

    and-long/2addr v2, v0

    long-to-int v2, v2

    shr-int/lit8 v2, v2, 0x4

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 91
    iput v2, p0, Ldef/wa;->aNq:I

    const-wide/16 v4, 0xc

    and-long/2addr v4, v0

    long-to-int v2, v4

    shr-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v3

    .line 92
    iput v2, p0, Ldef/wa;->aNr:I

    const-wide/16 v4, 0x3

    and-long/2addr v0, v4

    long-to-int v0, v0

    add-int/2addr v0, v3

    .line 93
    iput v0, p0, Ldef/wa;->aNs:I

    .line 94
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    .line 96
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ldef/wa;->aDZ:Ljava/util/List;

    const/4 v2, 0x0

    :goto_0
    int-to-long v4, v2

    cmp-long v6, v4, v0

    if-ltz v6, :cond_0

    return-void

    .line 99
    :cond_0
    new-instance v4, Ldef/wa$a;

    invoke-direct {v4}, Ldef/wa$a;-><init>()V

    .line 100
    invoke-virtual {p0}, Ldef/wa;->getVersion()I

    move-result v5

    if-ne v5, v3, :cond_1

    .line 101
    invoke-static {p1}, Ldef/sm;->t(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    invoke-static {v4, v5, v6}, Ldef/wa$a;->a(Ldef/wa$a;J)V

    .line 102
    invoke-static {p1}, Ldef/sm;->t(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    invoke-static {v4, v5, v6}, Ldef/wa$a;->b(Ldef/wa$a;J)V

    goto :goto_1

    .line 104
    :cond_1
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    invoke-static {v4, v5, v6}, Ldef/wa$a;->a(Ldef/wa$a;J)V

    .line 105
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    invoke-static {v4, v5, v6}, Ldef/wa$a;->b(Ldef/wa$a;J)V

    .line 107
    :goto_1
    iget v5, p0, Ldef/wa;->aNq:I

    invoke-static {p1, v5}, Ldef/sn;->b(Ljava/nio/ByteBuffer;I)J

    move-result-wide v5

    invoke-static {v4, v5, v6}, Ldef/wa$a;->c(Ldef/wa$a;J)V

    .line 108
    iget v5, p0, Ldef/wa;->aNr:I

    invoke-static {p1, v5}, Ldef/sn;->b(Ljava/nio/ByteBuffer;I)J

    move-result-wide v5

    invoke-static {v4, v5, v6}, Ldef/wa$a;->d(Ldef/wa$a;J)V

    .line 109
    iget v5, p0, Ldef/wa;->aNs:I

    invoke-static {p1, v5}, Ldef/sn;->b(Ljava/nio/ByteBuffer;I)J

    move-result-wide v5

    invoke-static {v4, v5, v6}, Ldef/wa$a;->e(Ldef/wa$a;J)V

    .line 111
    iget-object v5, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 6

    .line 119
    invoke-virtual {p0, p1}, Ldef/wa;->G(Ljava/nio/ByteBuffer;)V

    .line 120
    iget-wide v0, p0, Ldef/wa;->aMy:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 122
    iget v0, p0, Ldef/wa;->aNp:I

    shl-int/lit8 v0, v0, 0x6

    int-to-long v0, v0

    .line 123
    iget v2, p0, Ldef/wa;->aNq:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    and-int/lit8 v2, v2, 0x3

    shl-int/lit8 v2, v2, 0x4

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 124
    iget v2, p0, Ldef/wa;->aNr:I

    sub-int/2addr v2, v3

    and-int/lit8 v2, v2, 0x3

    shl-int/lit8 v2, v2, 0x2

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 125
    iget v2, p0, Ldef/wa;->aNs:I

    sub-int/2addr v2, v3

    and-int/lit8 v2, v2, 0x3

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 126
    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 127
    iget-object v0, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 129
    iget-object v0, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/wa$a;

    .line 130
    invoke-virtual {p0}, Ldef/wa;->getVersion()I

    move-result v2

    if-ne v2, v3, :cond_1

    .line 131
    invoke-static {v1}, Ldef/wa$a;->a(Ldef/wa$a;)J

    move-result-wide v4

    invoke-static {p1, v4, v5}, Ldef/so;->a(Ljava/nio/ByteBuffer;J)V

    .line 132
    invoke-static {v1}, Ldef/wa$a;->b(Ldef/wa$a;)J

    move-result-wide v4

    invoke-static {p1, v4, v5}, Ldef/so;->a(Ljava/nio/ByteBuffer;J)V

    goto :goto_1

    .line 134
    :cond_1
    invoke-static {v1}, Ldef/wa$a;->a(Ldef/wa$a;)J

    move-result-wide v4

    invoke-static {p1, v4, v5}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 135
    invoke-static {v1}, Ldef/wa$a;->b(Ldef/wa$a;)J

    move-result-wide v4

    invoke-static {p1, v4, v5}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 137
    :goto_1
    invoke-static {v1}, Ldef/wa$a;->c(Ldef/wa$a;)J

    move-result-wide v4

    iget v2, p0, Ldef/wa;->aNq:I

    invoke-static {v4, v5, p1, v2}, Ldef/sp;->a(JLjava/nio/ByteBuffer;I)V

    .line 138
    invoke-static {v1}, Ldef/wa$a;->d(Ldef/wa$a;)J

    move-result-wide v4

    iget v2, p0, Ldef/wa;->aNr:I

    invoke-static {v4, v5, p1, v2}, Ldef/sp;->a(JLjava/nio/ByteBuffer;I)V

    .line 139
    invoke-static {v1}, Ldef/wa$a;->e(Ldef/wa$a;)J

    move-result-wide v1

    iget v4, p0, Ldef/wa;->aNs:I

    invoke-static {v1, v2, p1, v4}, Ldef/sp;->a(JLjava/nio/ByteBuffer;I)V

    goto :goto_0
.end method

.method protected BS()J
    .locals 5

    .line 73
    invoke-virtual {p0}, Ldef/wa;->getVersion()I

    move-result v0

    const-wide/16 v1, 0x10

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 74
    iget-object v0, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x10

    int-to-long v3, v0

    add-long/2addr v1, v3

    goto :goto_0

    .line 76
    :cond_0
    iget-object v0, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    int-to-long v3, v0

    add-long/2addr v1, v3

    .line 78
    :goto_0
    iget v0, p0, Ldef/wa;->aNq:I

    iget-object v3, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    mul-int v0, v0, v3

    int-to-long v3, v0

    add-long/2addr v1, v3

    .line 79
    iget v0, p0, Ldef/wa;->aNr:I

    iget-object v3, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    mul-int v0, v0, v3

    int-to-long v3, v0

    add-long/2addr v1, v3

    .line 80
    iget v0, p0, Ldef/wa;->aNs:I

    iget-object v3, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    mul-int v0, v0, v3

    int-to-long v3, v0

    add-long/2addr v1, v3

    return-wide v1
.end method

.method public Cg()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/wa$a;",
            ">;"
        }
    .end annotation

    sget-object v0, Ldef/wa;->aLf:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 186
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-object v0, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public D(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/wa$a;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Ldef/wa;->aLg:Ldef/cfr$b;

    invoke-static {v0, p0, p0, p1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 190
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-object p1, p0, Ldef/wa;->aDZ:Ljava/util/List;

    return-void
.end method

.method public DK()J
    .locals 2

    sget-object v0, Ldef/wa;->aKs:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 162
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/wa;->aMy:J

    return-wide v0
.end method

.method public Dd()I
    .locals 2

    sget-object v0, Ldef/wa;->aKt:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 166
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget v0, p0, Ldef/wa;->aNp:I

    return v0
.end method

.method public EJ()I
    .locals 2

    sget-object v0, Ldef/wa;->aKu:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 170
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget v0, p0, Ldef/wa;->aNq:I

    return v0
.end method

.method public EK()I
    .locals 2

    sget-object v0, Ldef/wa;->aKA:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 174
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget v0, p0, Ldef/wa;->aNr:I

    return v0
.end method

.method public EL()I
    .locals 2

    sget-object v0, Ldef/wa;->aKB:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 178
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget v0, p0, Ldef/wa;->aNs:I

    return v0
.end method

.method public EM()J
    .locals 2

    sget-object v0, Ldef/wa;->aKH:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 182
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-object v0, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public av(J)V
    .locals 2

    sget-object v0, Ldef/wa;->aKo:Ldef/cfr$b;

    invoke-static {p1, p2}, Ldef/cgs;->dU(J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 146
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput-wide p1, p0, Ldef/wa;->aMy:J

    return-void
.end method

.method public eb(I)V
    .locals 2

    sget-object v0, Ldef/wa;->aKp:Ldef/cfr$b;

    invoke-static {p1}, Ldef/cgs;->sL(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 150
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput p1, p0, Ldef/wa;->aNq:I

    return-void
.end method

.method public ec(I)V
    .locals 2

    sget-object v0, Ldef/wa;->aKq:Ldef/cfr$b;

    invoke-static {p1}, Ldef/cgs;->sL(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 154
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput p1, p0, Ldef/wa;->aNr:I

    return-void
.end method

.method public ed(I)V
    .locals 2

    sget-object v0, Ldef/wa;->aKr:Ldef/cfr$b;

    invoke-static {p1}, Ldef/cgs;->sL(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, p0, v1}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 158
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iput p1, p0, Ldef/wa;->aNs:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    sget-object v0, Ldef/wa;->aLC:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 291
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TrackFragmentRandomAccessBox{trackId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 292
    iget-wide v1, p0, Ldef/wa;->aMy:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", entries="

    .line 293
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/wa;->aDZ:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 294
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 291
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
