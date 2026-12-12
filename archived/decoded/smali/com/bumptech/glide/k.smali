.class public Lcom/bumptech/glide/k;
.super Ljava/lang/Object;
.source "RequestBuilder.java"

# interfaces
.implements Lcom/bumptech/glide/h;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<TranscodeType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/bumptech/glide/h<",
        "Lcom/bumptech/glide/k<",
        "TTranscodeType;>;>;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# static fields
.field protected static final avn:Lcom/bumptech/glide/request/g;


# instance fields
.field private final auE:Lcom/bumptech/glide/request/g;

.field private final auM:Lcom/bumptech/glide/l;

.field private final aul:Lcom/bumptech/glide/d;

.field private final aur:Lcom/bumptech/glide/f;

.field private final avo:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TTranscodeType;>;"
        }
    .end annotation
.end field

.field protected avp:Lcom/bumptech/glide/request/g;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private avq:Lcom/bumptech/glide/m;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/m<",
            "*-TTranscodeType;>;"
        }
    .end annotation
.end field

.field private avr:Ljava/lang/Object;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private avs:Lcom/bumptech/glide/request/f;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/request/f<",
            "TTranscodeType;>;"
        }
    .end annotation
.end field

.field private avt:Lcom/bumptech/glide/k;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation
.end field

.field private avu:Lcom/bumptech/glide/k;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation
.end field

.field private avv:Ljava/lang/Float;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private avw:Z

.field private avx:Z

.field private avy:Z

.field private final context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 49
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    sget-object v1, Lcom/bumptech/glide/load/engine/h;->azK:Lcom/bumptech/glide/load/engine/h;

    .line 50
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Lcom/bumptech/glide/Priority;->LOW:Lcom/bumptech/glide/Priority;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    const/4 v1, 0x1

    .line 51
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->bn(Z)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sput-object v0, Lcom/bumptech/glide/k;->avn:Lcom/bumptech/glide/request/g;

    return-void
.end method

.method protected constructor <init>(Lcom/bumptech/glide/d;Lcom/bumptech/glide/l;Ljava/lang/Class;Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/d;",
            "Lcom/bumptech/glide/l;",
            "Ljava/lang/Class<",
            "TTranscodeType;>;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/bumptech/glide/k;->avw:Z

    .line 79
    iput-object p1, p0, Lcom/bumptech/glide/k;->aul:Lcom/bumptech/glide/d;

    .line 80
    iput-object p2, p0, Lcom/bumptech/glide/k;->auM:Lcom/bumptech/glide/l;

    .line 81
    iput-object p3, p0, Lcom/bumptech/glide/k;->avo:Ljava/lang/Class;

    .line 82
    invoke-virtual {p2}, Lcom/bumptech/glide/l;->vP()Lcom/bumptech/glide/request/g;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/k;->auE:Lcom/bumptech/glide/request/g;

    .line 83
    iput-object p4, p0, Lcom/bumptech/glide/k;->context:Landroid/content/Context;

    .line 84
    invoke-virtual {p2, p3}, Lcom/bumptech/glide/l;->q(Ljava/lang/Class;)Lcom/bumptech/glide/m;

    move-result-object p2

    iput-object p2, p0, Lcom/bumptech/glide/k;->avq:Lcom/bumptech/glide/m;

    .line 85
    iget-object p2, p0, Lcom/bumptech/glide/k;->auE:Lcom/bumptech/glide/request/g;

    iput-object p2, p0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    .line 86
    invoke-virtual {p1}, Lcom/bumptech/glide/d;->vK()Lcom/bumptech/glide/f;

    move-result-object p1

    iput-object p1, p0, Lcom/bumptech/glide/k;->aur:Lcom/bumptech/glide/f;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/Class;Lcom/bumptech/glide/k;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/k<",
            "*>;)V"
        }
    .end annotation

    .line 90
    iget-object v0, p2, Lcom/bumptech/glide/k;->aul:Lcom/bumptech/glide/d;

    iget-object v1, p2, Lcom/bumptech/glide/k;->auM:Lcom/bumptech/glide/l;

    iget-object v2, p2, Lcom/bumptech/glide/k;->context:Landroid/content/Context;

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/bumptech/glide/k;-><init>(Lcom/bumptech/glide/d;Lcom/bumptech/glide/l;Ljava/lang/Class;Landroid/content/Context;)V

    .line 91
    iget-object p1, p2, Lcom/bumptech/glide/k;->avr:Ljava/lang/Object;

    iput-object p1, p0, Lcom/bumptech/glide/k;->avr:Ljava/lang/Object;

    .line 92
    iget-boolean p1, p2, Lcom/bumptech/glide/k;->avx:Z

    iput-boolean p1, p0, Lcom/bumptech/glide/k;->avx:Z

    .line 93
    iget-object p1, p2, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    iput-object p1, p0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    return-void
.end method

.method private D(Ljava/lang/Object;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 335
    iput-object p1, p0, Lcom/bumptech/glide/k;->avr:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 336
    iput-boolean p1, p0, Lcom/bumptech/glide/k;->avx:Z

    return-object p0
.end method

.method private a(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/Priority;
    .locals 2
    .param p1    # Lcom/bumptech/glide/Priority;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 838
    sget-object v0, Lcom/bumptech/glide/k$2;->avB:[I

    invoke-virtual {p1}, Lcom/bumptech/glide/Priority;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    .line 847
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unknown priority: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v1}, Lcom/bumptech/glide/request/g;->xl()Lcom/bumptech/glide/Priority;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 845
    :pswitch_0
    sget-object p1, Lcom/bumptech/glide/Priority;->IMMEDIATE:Lcom/bumptech/glide/Priority;

    return-object p1

    .line 842
    :pswitch_1
    sget-object p1, Lcom/bumptech/glide/Priority;->HIGH:Lcom/bumptech/glide/Priority;

    return-object p1

    .line 840
    :pswitch_2
    sget-object p1, Lcom/bumptech/glide/Priority;->NORMAL:Lcom/bumptech/glide/Priority;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;IILcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/c;
    .locals 19
    .param p2    # Lcom/bumptech/glide/request/f;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Lcom/bumptech/glide/request/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/qw<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/request/f<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/request/d;",
            "Lcom/bumptech/glide/m<",
            "*-TTranscodeType;>;",
            "Lcom/bumptech/glide/Priority;",
            "II",
            "Lcom/bumptech/glide/request/g;",
            ")",
            "Lcom/bumptech/glide/request/c;"
        }
    .end annotation

    move-object/from16 v9, p0

    .line 878
    iget-object v0, v9, Lcom/bumptech/glide/k;->avu:Lcom/bumptech/glide/k;

    if-eqz v0, :cond_0

    .line 879
    new-instance v0, Lcom/bumptech/glide/request/a;

    move-object/from16 v1, p3

    invoke-direct {v0, v1}, Lcom/bumptech/glide/request/a;-><init>(Lcom/bumptech/glide/request/d;)V

    move-object v3, v0

    move-object v15, v3

    goto :goto_0

    :cond_0
    move-object/from16 v1, p3

    const/4 v0, 0x0

    move-object v15, v0

    move-object v3, v1

    :goto_0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    .line 884
    invoke-direct/range {v0 .. v8}, Lcom/bumptech/glide/k;->b(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;IILcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/c;

    move-result-object v0

    if-nez v15, :cond_1

    return-object v0

    .line 898
    :cond_1
    iget-object v1, v9, Lcom/bumptech/glide/k;->avu:Lcom/bumptech/glide/k;

    iget-object v1, v1, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v1}, Lcom/bumptech/glide/request/g;->AU()I

    move-result v1

    .line 899
    iget-object v2, v9, Lcom/bumptech/glide/k;->avu:Lcom/bumptech/glide/k;

    iget-object v2, v2, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v2}, Lcom/bumptech/glide/request/g;->AW()I

    move-result v2

    .line 900
    invoke-static/range {p6 .. p7}, Ldef/rz;->ay(II)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v9, Lcom/bumptech/glide/k;->avu:Lcom/bumptech/glide/k;

    iget-object v3, v3, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    .line 901
    invoke-virtual {v3}, Lcom/bumptech/glide/request/g;->AV()Z

    move-result v3

    if-nez v3, :cond_2

    .line 902
    invoke-virtual/range {p8 .. p8}, Lcom/bumptech/glide/request/g;->AU()I

    move-result v1

    .line 903
    invoke-virtual/range {p8 .. p8}, Lcom/bumptech/glide/request/g;->AW()I

    move-result v2

    :cond_2
    move/from16 v16, v1

    move/from16 v17, v2

    .line 906
    iget-object v10, v9, Lcom/bumptech/glide/k;->avu:Lcom/bumptech/glide/k;

    iget-object v1, v9, Lcom/bumptech/glide/k;->avu:Lcom/bumptech/glide/k;

    iget-object v14, v1, Lcom/bumptech/glide/k;->avq:Lcom/bumptech/glide/m;

    iget-object v1, v9, Lcom/bumptech/glide/k;->avu:Lcom/bumptech/glide/k;

    iget-object v1, v1, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    .line 911
    invoke-virtual {v1}, Lcom/bumptech/glide/request/g;->xl()Lcom/bumptech/glide/Priority;

    move-result-object v1

    iget-object v2, v9, Lcom/bumptech/glide/k;->avu:Lcom/bumptech/glide/k;

    iget-object v2, v2, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object v13, v15

    move-object v3, v15

    move-object v15, v1

    move-object/from16 v18, v2

    .line 906
    invoke-direct/range {v10 .. v18}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;IILcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/c;

    move-result-object v1

    .line 915
    invoke-virtual {v3, v0, v1}, Lcom/bumptech/glide/request/a;->a(Lcom/bumptech/glide/request/c;Lcom/bumptech/glide/request/c;)V

    return-object v3
.end method

.method private a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;II)Lcom/bumptech/glide/request/c;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/qw<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/request/f<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/request/g;",
            "Lcom/bumptech/glide/request/d;",
            "Lcom/bumptech/glide/m<",
            "*-TTranscodeType;>;",
            "Lcom/bumptech/glide/Priority;",
            "II)",
            "Lcom/bumptech/glide/request/c;"
        }
    .end annotation

    move-object v0, p0

    .line 1033
    iget-object v1, v0, Lcom/bumptech/glide/k;->context:Landroid/content/Context;

    iget-object v2, v0, Lcom/bumptech/glide/k;->aur:Lcom/bumptech/glide/f;

    iget-object v3, v0, Lcom/bumptech/glide/k;->avr:Ljava/lang/Object;

    iget-object v4, v0, Lcom/bumptech/glide/k;->avo:Ljava/lang/Class;

    iget-object v11, v0, Lcom/bumptech/glide/k;->avs:Lcom/bumptech/glide/request/f;

    iget-object v5, v0, Lcom/bumptech/glide/k;->aur:Lcom/bumptech/glide/f;

    .line 1046
    invoke-virtual {v5}, Lcom/bumptech/glide/f;->vR()Lcom/bumptech/glide/load/engine/i;

    move-result-object v13

    .line 1047
    invoke-virtual/range {p5 .. p5}, Lcom/bumptech/glide/m;->wk()Ldef/rf;

    move-result-object v14

    move-object/from16 v5, p3

    move/from16 v6, p7

    move/from16 v7, p8

    move-object/from16 v8, p6

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v12, p4

    .line 1033
    invoke-static/range {v1 .. v14}, Lcom/bumptech/glide/request/SingleRequest;->a(Landroid/content/Context;Lcom/bumptech/glide/f;Ljava/lang/Object;Ljava/lang/Class;Lcom/bumptech/glide/request/g;IILcom/bumptech/glide/Priority;Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/load/engine/i;Ldef/rf;)Lcom/bumptech/glide/request/SingleRequest;

    move-result-object v1

    return-object v1
.end method

.method private a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;)Ldef/qw;
    .locals 2
    .param p1    # Ldef/qw;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/request/f;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Lcom/bumptech/glide/request/g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Y::",
            "Ldef/qw<",
            "TTranscodeType;>;>(TY;",
            "Lcom/bumptech/glide/request/f<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/request/g;",
            ")TY;"
        }
    .end annotation

    .line 594
    invoke-static {}, Ldef/rz;->BF()V

    .line 595
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    iget-boolean v0, p0, Lcom/bumptech/glide/k;->avx:Z

    if-eqz v0, :cond_2

    .line 600
    invoke-virtual {p3}, Lcom/bumptech/glide/request/g;->AF()Lcom/bumptech/glide/request/g;

    move-result-object p3

    .line 601
    invoke-direct {p0, p1, p2, p3}, Lcom/bumptech/glide/k;->b(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/c;

    move-result-object p2

    .line 603
    invoke-interface {p1}, Ldef/qw;->Ai()Lcom/bumptech/glide/request/c;

    move-result-object v0

    .line 604
    invoke-interface {p2, v0}, Lcom/bumptech/glide/request/c;->d(Lcom/bumptech/glide/request/c;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 605
    invoke-direct {p0, p3, v0}, Lcom/bumptech/glide/k;->a(Lcom/bumptech/glide/request/g;Lcom/bumptech/glide/request/c;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 606
    invoke-interface {p2}, Lcom/bumptech/glide/request/c;->recycle()V

    .line 611
    invoke-static {v0}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bumptech/glide/request/c;

    invoke-interface {p2}, Lcom/bumptech/glide/request/c;->isRunning()Z

    move-result p2

    if-nez p2, :cond_0

    .line 615
    invoke-interface {v0}, Lcom/bumptech/glide/request/c;->begin()V

    :cond_0
    return-object p1

    .line 620
    :cond_1
    iget-object p3, p0, Lcom/bumptech/glide/k;->auM:Lcom/bumptech/glide/l;

    invoke-virtual {p3, p1}, Lcom/bumptech/glide/l;->d(Ldef/qw;)V

    .line 621
    invoke-interface {p1, p2}, Ldef/qw;->k(Lcom/bumptech/glide/request/c;)V

    .line 622
    iget-object p3, p0, Lcom/bumptech/glide/k;->auM:Lcom/bumptech/glide/l;

    invoke-virtual {p3, p1, p2}, Lcom/bumptech/glide/l;->a(Ldef/qw;Lcom/bumptech/glide/request/c;)V

    return-object p1

    .line 597
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "You must call #load() before calling #into()"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Lcom/bumptech/glide/request/g;Lcom/bumptech/glide/request/c;)Z
    .locals 0

    .line 634
    invoke-virtual {p1}, Lcom/bumptech/glide/request/g;->AS()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-interface {p2}, Lcom/bumptech/glide/request/c;->isComplete()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private b(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;IILcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/c;
    .locals 19
    .param p3    # Lcom/bumptech/glide/request/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/qw<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/request/f<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/request/d;",
            "Lcom/bumptech/glide/m<",
            "*-TTranscodeType;>;",
            "Lcom/bumptech/glide/Priority;",
            "II",
            "Lcom/bumptech/glide/request/g;",
            ")",
            "Lcom/bumptech/glide/request/c;"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v4, p3

    move-object/from16 v10, p5

    .line 928
    iget-object v0, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    if-eqz v0, :cond_4

    .line 930
    iget-boolean v0, v9, Lcom/bumptech/glide/k;->avy:Z

    if-nez v0, :cond_3

    .line 935
    iget-object v0, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    iget-object v0, v0, Lcom/bumptech/glide/k;->avq:Lcom/bumptech/glide/m;

    .line 940
    iget-object v1, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    iget-boolean v1, v1, Lcom/bumptech/glide/k;->avw:Z

    if-eqz v1, :cond_0

    move-object/from16 v14, p4

    goto :goto_0

    :cond_0
    move-object v14, v0

    .line 944
    :goto_0
    iget-object v0, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    iget-object v0, v0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AT()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 945
    iget-object v0, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    iget-object v0, v0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->xl()Lcom/bumptech/glide/Priority;

    move-result-object v0

    :goto_1
    move-object v15, v0

    goto :goto_2

    :cond_1
    invoke-direct {v9, v10}, Lcom/bumptech/glide/k;->a(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/Priority;

    move-result-object v0

    goto :goto_1

    .line 947
    :goto_2
    iget-object v0, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    iget-object v0, v0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AU()I

    move-result v0

    .line 948
    iget-object v1, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    iget-object v1, v1, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v1}, Lcom/bumptech/glide/request/g;->AW()I

    move-result v1

    .line 949
    invoke-static/range {p6 .. p7}, Ldef/rz;->ay(II)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    iget-object v2, v2, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    .line 950
    invoke-virtual {v2}, Lcom/bumptech/glide/request/g;->AV()Z

    move-result v2

    if-nez v2, :cond_2

    .line 951
    invoke-virtual/range {p8 .. p8}, Lcom/bumptech/glide/request/g;->AU()I

    move-result v0

    .line 952
    invoke-virtual/range {p8 .. p8}, Lcom/bumptech/glide/request/g;->AW()I

    move-result v1

    :cond_2
    move/from16 v16, v0

    move/from16 v17, v1

    .line 955
    new-instance v13, Lcom/bumptech/glide/request/i;

    invoke-direct {v13, v4}, Lcom/bumptech/glide/request/i;-><init>(Lcom/bumptech/glide/request/d;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p8

    move-object v4, v13

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    .line 957
    invoke-direct/range {v0 .. v8}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;II)Lcom/bumptech/glide/request/c;

    move-result-object v0

    const/4 v1, 0x1

    .line 966
    iput-boolean v1, v9, Lcom/bumptech/glide/k;->avy:Z

    .line 968
    iget-object v10, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    iget-object v1, v9, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    iget-object v1, v1, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object v2, v13

    move-object/from16 v18, v1

    .line 969
    invoke-direct/range {v10 .. v18}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;IILcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/c;

    move-result-object v1

    const/4 v3, 0x0

    .line 978
    iput-boolean v3, v9, Lcom/bumptech/glide/k;->avy:Z

    .line 979
    invoke-virtual {v2, v0, v1}, Lcom/bumptech/glide/request/i;->a(Lcom/bumptech/glide/request/c;Lcom/bumptech/glide/request/c;)V

    return-object v2

    .line 931
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot use a request as both the main request and a thumbnail, consider using clone() on the request(s) passed to thumbnail()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 981
    :cond_4
    iget-object v0, v9, Lcom/bumptech/glide/k;->avv:Ljava/lang/Float;

    if-eqz v0, :cond_5

    .line 983
    new-instance v11, Lcom/bumptech/glide/request/i;

    invoke-direct {v11, v4}, Lcom/bumptech/glide/request/i;-><init>(Lcom/bumptech/glide/request/d;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p8

    move-object v4, v11

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    .line 985
    invoke-direct/range {v0 .. v8}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;II)Lcom/bumptech/glide/request/c;

    move-result-object v12

    .line 994
    invoke-virtual/range {p8 .. p8}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    iget-object v1, v9, Lcom/bumptech/glide/k;->avv:Ljava/lang/Float;

    .line 995
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->ai(F)Lcom/bumptech/glide/request/g;

    move-result-object v3

    .line 1004
    invoke-direct {v9, v10}, Lcom/bumptech/glide/k;->a(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/Priority;

    move-result-object v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 998
    invoke-direct/range {v0 .. v8}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;II)Lcom/bumptech/glide/request/c;

    move-result-object v0

    .line 1008
    invoke-virtual {v11, v12, v0}, Lcom/bumptech/glide/request/i;->a(Lcom/bumptech/glide/request/c;Lcom/bumptech/glide/request/c;)V

    return-object v11

    :cond_5
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p8

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    .line 1012
    invoke-direct/range {v0 .. v8}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;II)Lcom/bumptech/glide/request/c;

    move-result-object v0

    return-object v0
.end method

.method private b(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/c;
    .locals 9
    .param p2    # Lcom/bumptech/glide/request/f;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/qw<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/request/f<",
            "TTranscodeType;>;",
            "Lcom/bumptech/glide/request/g;",
            ")",
            "Lcom/bumptech/glide/request/c;"
        }
    .end annotation

    .line 855
    iget-object v4, p0, Lcom/bumptech/glide/k;->avq:Lcom/bumptech/glide/m;

    .line 860
    invoke-virtual {p3}, Lcom/bumptech/glide/request/g;->xl()Lcom/bumptech/glide/Priority;

    move-result-object v5

    .line 861
    invoke-virtual {p3}, Lcom/bumptech/glide/request/g;->AU()I

    move-result v6

    .line 862
    invoke-virtual {p3}, Lcom/bumptech/glide/request/g;->AW()I

    move-result v7

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v8, p3

    .line 855
    invoke-direct/range {v0 .. v8}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/d;Lcom/bumptech/glide/m;Lcom/bumptech/glide/Priority;IILcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/c;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public C(Ljava/lang/Object;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 330
    invoke-direct {p0, p1}, Lcom/bumptech/glide/k;->D(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/bumptech/glide/k;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Lcom/bumptech/glide/k;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;)",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lcom/bumptech/glide/k;->avu:Lcom/bumptech/glide/k;

    return-object p0
.end method

.method public a(Lcom/bumptech/glide/m;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Lcom/bumptech/glide/m;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/m<",
            "*-TTranscodeType;>;)",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 137
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/m;

    iput-object p1, p0, Lcom/bumptech/glide/k;->avq:Lcom/bumptech/glide/m;

    const/4 p1, 0x0

    .line 138
    iput-boolean p1, p0, Lcom/bumptech/glide/k;->avw:Z

    return-object p0
.end method

.method public a(Lcom/bumptech/glide/request/f;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Lcom/bumptech/glide/request/f;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/request/f<",
            "TTranscodeType;>;)",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lcom/bumptech/glide/k;->avs:Lcom/bumptech/glide/request/f;

    return-object p0
.end method

.method public varargs a([Lcom/bumptech/glide/k;)Lcom/bumptech/glide/k;
    .locals 3
    .param p1    # [Lcom/bumptech/glide/k;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;)",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 249
    array-length v1, p1

    if-nez v1, :cond_0

    goto :goto_2

    .line 259
    :cond_0
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_3

    .line 260
    aget-object v2, p1, v1

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    if-nez v0, :cond_2

    move-object v0, v2

    goto :goto_1

    .line 271
    :cond_2
    invoke-virtual {v2, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/k;)Lcom/bumptech/glide/k;

    move-result-object v0

    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 274
    :cond_3
    invoke-virtual {p0, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/k;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1

    .line 250
    :cond_4
    :goto_2
    check-cast v0, Lcom/bumptech/glide/k;

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/k;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method a(Ldef/qw;Lcom/bumptech/glide/request/f;)Ldef/qw;
    .locals 1
    .param p1    # Ldef/qw;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/request/f;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Y::",
            "Ldef/qw<",
            "TTranscodeType;>;>(TY;",
            "Lcom/bumptech/glide/request/f<",
            "TTranscodeType;>;)TY;"
        }
    .end annotation

    .line 587
    invoke-virtual {p0}, Lcom/bumptech/glide/k;->vT()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;)Ldef/qw;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/widget/ImageView;)Ldef/qy;
    .locals 3
    .param p1    # Landroid/widget/ImageView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ImageView;",
            ")",
            "Ldef/qy<",
            "Landroid/widget/ImageView;",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 650
    invoke-static {}, Ldef/rz;->BF()V

    .line 651
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 653
    iget-object v0, p0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    .line 654
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->As()Z

    move-result v1

    if-nez v1, :cond_0

    .line 655
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Ar()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 656
    invoke-virtual {p1}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 660
    sget-object v1, Lcom/bumptech/glide/k$2;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    invoke-virtual {p1}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 673
    :pswitch_0
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Ay()Lcom/bumptech/glide/request/g;

    move-result-object v0

    goto :goto_0

    .line 670
    :pswitch_1
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Aw()Lcom/bumptech/glide/request/g;

    move-result-object v0

    goto :goto_0

    .line 665
    :pswitch_2
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Ay()Lcom/bumptech/glide/request/g;

    move-result-object v0

    goto :goto_0

    .line 662
    :pswitch_3
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Au()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 682
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/bumptech/glide/k;->aur:Lcom/bumptech/glide/f;

    iget-object v2, p0, Lcom/bumptech/glide/k;->avo:Ljava/lang/Class;

    .line 683
    invoke-virtual {v1, p1, v2}, Lcom/bumptech/glide/f;->a(Landroid/widget/ImageView;Ljava/lang/Class;)Ldef/qy;

    move-result-object p1

    const/4 v1, 0x0

    .line 682
    invoke-direct {p0, p1, v1, v0}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;Lcom/bumptech/glide/request/g;)Ldef/qw;

    move-result-object p1

    check-cast p1, Ldef/qy;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public synthetic a(Ljava/net/URL;)Ljava/lang/Object;
    .locals 0
    .param p1    # Ljava/net/URL;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->b(Ljava/net/URL;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic aO(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->aP(Ljava/lang/String;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public aP(Ljava/lang/String;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 416
    invoke-direct {p0, p1}, Lcom/bumptech/glide/k;->D(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public ab(F)Lcom/bumptech/glide/k;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_0

    .line 314
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/bumptech/glide/k;->avv:Ljava/lang/Float;

    return-object p0

    .line 312
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "sizeMultiplier must be between 0 and 1"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public al(II)Lcom/bumptech/glide/request/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lcom/bumptech/glide/request/b<",
            "TTranscodeType;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 705
    invoke-virtual {p0, p1, p2}, Lcom/bumptech/glide/k;->am(II)Lcom/bumptech/glide/request/b;

    move-result-object p1

    return-object p1
.end method

.method public am(II)Lcom/bumptech/glide/request/b;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lcom/bumptech/glide/request/b<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 739
    new-instance v0, Lcom/bumptech/glide/request/e;

    iget-object v1, p0, Lcom/bumptech/glide/k;->aur:Lcom/bumptech/glide/f;

    .line 740
    invoke-virtual {v1}, Lcom/bumptech/glide/f;->vQ()Landroid/os/Handler;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Lcom/bumptech/glide/request/e;-><init>(Landroid/os/Handler;II)V

    .line 742
    invoke-static {}, Ldef/rz;->BI()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 743
    iget-object p1, p0, Lcom/bumptech/glide/k;->aur:Lcom/bumptech/glide/f;

    invoke-virtual {p1}, Lcom/bumptech/glide/f;->vQ()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/bumptech/glide/k$1;

    invoke-direct {p2, p0, v0}, Lcom/bumptech/glide/k$1;-><init>(Lcom/bumptech/glide/k;Lcom/bumptech/glide/request/e;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 752
    :cond_0
    invoke-virtual {p0, v0, v0}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;)Ldef/qw;

    :goto_0
    return-object v0
.end method

.method public an(II)Ldef/qw;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ldef/qw<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 778
    iget-object v0, p0, Lcom/bumptech/glide/k;->auM:Lcom/bumptech/glide/l;

    invoke-static {v0, p1, p2}, Ldef/qt;->b(Lcom/bumptech/glide/l;II)Ldef/qt;

    move-result-object p1

    .line 779
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->b(Ldef/qw;)Ldef/qw;

    move-result-object p1

    return-object p1
.end method

.method public ao(II)Lcom/bumptech/glide/request/b;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lcom/bumptech/glide/request/b<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 827
    invoke-virtual {p0}, Lcom/bumptech/glide/k;->vX()Lcom/bumptech/glide/k;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bumptech/glide/k;->am(II)Lcom/bumptech/glide/request/b;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/bumptech/glide/k;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Lcom/bumptech/glide/k;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;)",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 211
    iput-object p1, p0, Lcom/bumptech/glide/k;->avt:Lcom/bumptech/glide/k;

    return-object p0
.end method

.method public b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;
    .locals 1
    .param p1    # Lcom/bumptech/glide/request/g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/request/g;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 110
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    invoke-virtual {p0}, Lcom/bumptech/glide/k;->vT()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->g(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    iput-object p1, p0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    return-object p0
.end method

.method public b(Ljava/net/URL;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Ljava/net/URL;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/URL;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 520
    invoke-direct {p0, p1}, Lcom/bumptech/glide/k;->D(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/qw;)Ldef/qw;
    .locals 1
    .param p1    # Ldef/qw;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Y::",
            "Ldef/qw<",
            "TTranscodeType;>;>(TY;)TY;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 580
    invoke-virtual {p0, p1, v0}, Lcom/bumptech/glide/k;->a(Ldef/qw;Lcom/bumptech/glide/request/f;)Ldef/qw;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Integer;)Ljava/lang/Object;
    .locals 0
    .param p1    # Ljava/lang/Integer;
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation

        .annotation build Landroid/support/annotation/Nullable;
        .end annotation

        .annotation build Landroid/support/annotation/RawRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->c(Ljava/lang/Integer;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Integer;)Lcom/bumptech/glide/k;
    .locals 1
    .param p1    # Ljava/lang/Integer;
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation

        .annotation build Landroid/support/annotation/Nullable;
        .end annotation

        .annotation build Landroid/support/annotation/RawRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 504
    invoke-direct {p0, p1}, Lcom/bumptech/glide/k;->D(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    iget-object v0, p0, Lcom/bumptech/glide/k;->context:Landroid/content/Context;

    invoke-static {v0}, Ldef/rk;->bl(Landroid/content/Context;)Lcom/bumptech/glide/load/d;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/request/g;->j(Lcom/bumptech/glide/load/d;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/qw;)Ldef/qw;
    .locals 1
    .param p1    # Ldef/qw;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Y::",
            "Ldef/qw<",
            "Ljava/io/File;",
            ">;>(TY;)TY;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 809
    invoke-virtual {p0}, Lcom/bumptech/glide/k;->vX()Lcom/bumptech/glide/k;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/k;->b(Ldef/qw;)Ldef/qw;

    move-result-object p1

    return-object p1
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Lcom/bumptech/glide/k;->vU()Lcom/bumptech/glide/k;

    move-result-object v0

    return-object v0
.end method

.method public synthetic f(Landroid/graphics/drawable/Drawable;)Ljava/lang/Object;
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->g(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic f(Landroid/net/Uri;)Ljava/lang/Object;
    .locals 0
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->g(Landroid/net/Uri;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public g(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/k;
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/drawable/Drawable;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 389
    invoke-direct {p0, p1}, Lcom/bumptech/glide/k;->D(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    sget-object v0, Lcom/bumptech/glide/load/engine/h;->azJ:Lcom/bumptech/glide/load/engine/h;

    .line 390
    invoke-static {v0}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public g(Landroid/net/Uri;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 441
    invoke-direct {p0, p1}, Lcom/bumptech/glide/k;->D(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic g(Ljava/io/File;)Ljava/lang/Object;
    .locals 0
    .param p1    # Ljava/io/File;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->h(Ljava/io/File;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public h(Ljava/io/File;)Lcom/bumptech/glide/k;
    .locals 0
    .param p1    # Ljava/io/File;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 465
    invoke-direct {p0, p1}, Lcom/bumptech/glide/k;->D(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Landroid/graphics/Bitmap;)Ljava/lang/Object;
    .locals 0
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->l(Landroid/graphics/Bitmap;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public l(Landroid/graphics/Bitmap;)Lcom/bumptech/glide/k;
    .locals 1
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            ")",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 362
    invoke-direct {p0, p1}, Lcom/bumptech/glide/k;->D(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    sget-object v0, Lcom/bumptech/glide/load/engine/h;->azJ:Lcom/bumptech/glide/load/engine/h;

    .line 363
    invoke-static {v0}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public synthetic o([B)Ljava/lang/Object;
    .locals 0
    .param p1    # [B
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->p([B)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method

.method public p([B)Lcom/bumptech/glide/k;
    .locals 1
    .param p1    # [B
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 535
    invoke-direct {p0, p1}, Lcom/bumptech/glide/k;->D(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    .line 536
    iget-object v0, p1, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AI()Z

    move-result v0

    if-nez v0, :cond_0

    .line 537
    sget-object v0, Lcom/bumptech/glide/load/engine/h;->azJ:Lcom/bumptech/glide/load/engine/h;

    invoke-static {v0}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    .line 539
    :cond_0
    iget-object v0, p1, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AJ()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 540
    invoke-static {v0}, Lcom/bumptech/glide/request/g;->bj(Z)Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method protected vT()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 120
    iget-object v0, p0, Lcom/bumptech/glide/k;->auE:Lcom/bumptech/glide/request/g;

    iget-object v1, p0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    if-ne v0, v1, :cond_0

    .line 121
    iget-object v0, p0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    :goto_0
    return-object v0
.end method

.method public vU()Lcom/bumptech/glide/k;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bumptech/glide/k<",
            "TTranscodeType;>;"
        }
    .end annotation

    .line 562
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/k;

    .line 563
    iget-object v1, v0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    invoke-virtual {v1}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v1

    iput-object v1, v0, Lcom/bumptech/glide/k;->avp:Lcom/bumptech/glide/request/g;

    .line 564
    iget-object v1, v0, Lcom/bumptech/glide/k;->avq:Lcom/bumptech/glide/m;

    invoke-virtual {v1}, Lcom/bumptech/glide/m;->wj()Lcom/bumptech/glide/m;

    move-result-object v1

    iput-object v1, v0, Lcom/bumptech/glide/k;->avq:Lcom/bumptech/glide/m;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 567
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public vV()Lcom/bumptech/glide/request/b;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bumptech/glide/request/b<",
            "TTranscodeType;>;"
        }
    .end annotation

    const/high16 v0, -0x80000000

    .line 722
    invoke-virtual {p0, v0, v0}, Lcom/bumptech/glide/k;->am(II)Lcom/bumptech/glide/request/b;

    move-result-object v0

    return-object v0
.end method

.method public vW()Ldef/qw;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/qw<",
            "TTranscodeType;>;"
        }
    .end annotation

    const/high16 v0, -0x80000000

    .line 793
    invoke-virtual {p0, v0, v0}, Lcom/bumptech/glide/k;->an(II)Ldef/qw;

    move-result-object v0

    return-object v0
.end method

.method protected vX()Lcom/bumptech/glide/k;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bumptech/glide/k<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 833
    new-instance v0, Lcom/bumptech/glide/k;

    const-class v1, Ljava/io/File;

    invoke-direct {v0, v1, p0}, Lcom/bumptech/glide/k;-><init>(Ljava/lang/Class;Lcom/bumptech/glide/k;)V

    sget-object v1, Lcom/bumptech/glide/k;->avn:Lcom/bumptech/glide/request/g;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object v0

    return-object v0
.end method

.method public synthetic y(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 45
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->C(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object p1

    return-object p1
.end method
