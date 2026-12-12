.class public Ldef/buu;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x6

.field public static final b:I = 0x7

.field public static final c:I = 0x8

.field public static final d:I = 0x9

.field public static final e:I = 0xa

.field public static final f:I = 0xb

.field public static final g:I = 0xb

.field public static final h:I = -0x77777778

.field public static final i:I = 0x0

.field public static final j:I = 0x17

.field public static final k:I = 0x21


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(I)V
    .locals 4

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "FileFormat1 :: not implemented classNo : %d\n"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    return-void
.end method

.method public static rf(I)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x28

    if-ge p0, v1, :cond_0

    invoke-static {p0}, Ldef/buu;->a(I)V

    return-object v0

    :cond_0
    const/16 v1, 0x32

    if-ge p0, v1, :cond_1

    invoke-static {p0}, Ldef/buu;->a(I)V

    return-object v0

    :cond_1
    const/16 v1, 0x3c

    if-ge p0, v1, :cond_2

    invoke-static {p0}, Ldef/buu;->a(I)V

    return-object v0

    :cond_2
    const/16 v1, 0x64

    if-ge p0, v1, :cond_3

    packed-switch p0, :pswitch_data_0

    invoke-static {p0}, Ldef/buu;->a(I)V

    return-object v0

    :pswitch_0
    new-instance p0, Ldef/bul;

    invoke-direct {p0}, Ldef/bul;-><init>()V

    return-object p0

    :pswitch_1
    new-instance p0, Ldef/bud;

    invoke-direct {p0}, Ldef/bud;-><init>()V

    return-object p0

    :pswitch_2
    new-instance p0, Ldef/bue;

    invoke-direct {p0}, Ldef/bue;-><init>()V

    return-object p0

    :pswitch_3
    new-instance p0, Ldef/bva;

    invoke-direct {p0}, Ldef/bva;-><init>()V

    return-object p0

    :pswitch_4
    new-instance p0, Ldef/bvb;

    invoke-direct {p0}, Ldef/bvb;-><init>()V

    return-object p0

    :pswitch_5
    new-instance p0, Ldef/buf;

    invoke-direct {p0}, Ldef/buf;-><init>()V

    return-object p0

    :cond_3
    const/16 v1, 0x96

    if-ge p0, v1, :cond_7

    const/16 v1, 0x83

    if-eq p0, v1, :cond_6

    const/16 v1, 0x85

    if-eq p0, v1, :cond_5

    const/16 v1, 0x8e

    if-eq p0, v1, :cond_4

    packed-switch p0, :pswitch_data_1

    goto :goto_0

    :pswitch_6
    new-instance p0, Ldef/buz;

    invoke-direct {p0}, Ldef/buz;-><init>()V

    return-object p0

    :pswitch_7
    new-instance p0, Ldef/buw;

    invoke-direct {p0}, Ldef/buw;-><init>()V

    return-object p0

    :cond_4
    new-instance p0, Ldef/btv;

    invoke-direct {p0}, Ldef/btv;-><init>()V

    return-object p0

    :cond_5
    new-instance p0, Ldef/bux;

    invoke-direct {p0}, Ldef/bux;-><init>()V

    return-object p0

    :cond_6
    new-instance p0, Ldef/buy;

    invoke-direct {p0}, Ldef/buy;-><init>()V

    return-object p0

    :cond_7
    :goto_0
    invoke-static {p0}, Ldef/buu;->a(I)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x41
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x88
        :pswitch_7
        :pswitch_6
    .end packed-switch
.end method
