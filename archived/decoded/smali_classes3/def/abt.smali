.class public Ldef/abt;
.super Lcom/googlecode/mp4parser/authoring/tracks/c;
.source "H265TrackImpl.java"

# interfaces
.implements Ldef/abv;


# instance fields
.field bcu:Ldef/uk;

.field bfY:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field bfZ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field bga:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field bgb:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/aap;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/c;-><init>(Ldef/aap;)V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/abt;->bfY:Ljava/util/ArrayList;

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/abt;->bfZ:Ljava/util/ArrayList;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/abt;->bga:Ljava/util/ArrayList;

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/abt;->bgb:Ljava/util/ArrayList;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 46
    new-instance v1, Lcom/googlecode/mp4parser/authoring/tracks/c$a;

    invoke-direct {v1, p1}, Lcom/googlecode/mp4parser/authoring/tracks/c$a;-><init>(Ldef/aap;)V

    const/4 p1, 0x1

    .line 48
    new-array v2, p1, [Z

    .line 49
    new-array v3, p1, [Z

    const/4 v4, 0x0

    aput-boolean p1, v3, v4

    .line 52
    :goto_0
    invoke-virtual {p0, v1}, Ldef/abt;->a(Lcom/googlecode/mp4parser/authoring/tracks/c$a;)Ljava/nio/ByteBuffer;

    move-result-object v5

    if-nez v5, :cond_0

    .line 142
    invoke-direct {p0}, Ldef/abt;->KG()Ldef/uk;

    move-result-object p1

    iput-object p1, p0, Ldef/abt;->bcu:Ldef/uk;

    .line 143
    iget-object p1, p0, Ldef/abt;->bgb:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [J

    iput-object p1, p0, Ldef/abt;->baP:[J

    .line 144
    invoke-virtual {p0}, Ldef/abt;->Ka()Ldef/abg;

    move-result-object p1

    const-wide/16 v0, 0x19

    invoke-virtual {p1, v0, v1}, Ldef/abg;->ai(J)V

    .line 145
    iget-object p1, p0, Ldef/abt;->baP:[J

    const-wide/16 v0, 0x1

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->fill([JJ)V

    return-void

    .line 54
    :cond_0
    invoke-virtual {p0, v5}, Ldef/abt;->R(Ljava/nio/ByteBuffer;)Ldef/abu;

    move-result-object v6

    .line 56
    aget-boolean v7, v2, v4

    const/4 v8, 0x2

    if-eqz v7, :cond_2

    .line 58
    invoke-virtual {p0, v6}, Ldef/abt;->a(Ldef/abu;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 59
    invoke-virtual {v5, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    and-int/lit8 v7, v7, -0x80

    if-eqz v7, :cond_2

    .line 60
    invoke-virtual {p0, v0, v2, v3}, Ldef/abt;->a(Ljava/util/List;[Z[Z)V

    goto :goto_1

    .line 63
    :cond_1
    iget v7, v6, Ldef/abu;->bfu:I

    packed-switch v7, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 84
    :pswitch_1
    invoke-virtual {p0, v0, v2, v3}, Ldef/abt;->a(Ljava/util/List;[Z[Z)V

    .line 90
    :cond_2
    :goto_1
    iget v7, v6, Ldef/abu;->bfu:I

    const/16 v9, 0x27

    if-eq v7, v9, :cond_3

    packed-switch v7, :pswitch_data_1

    goto :goto_2

    .line 92
    :pswitch_2
    invoke-virtual {v5, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 93
    iget-object v7, p0, Ldef/abt;->bfZ:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    sget-object v7, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v8, "Stored PPS"

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 102
    :pswitch_3
    invoke-virtual {v5, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 103
    iget-object v7, p0, Ldef/abt;->bfY:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    invoke-virtual {v5, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 105
    new-instance v7, Ldef/aby;

    new-instance v8, Ldef/agu;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-direct {v8, v9}, Ldef/agu;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-static {v8}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v8

    invoke-direct {v7, v8}, Ldef/aby;-><init>(Ljava/io/InputStream;)V

    .line 106
    sget-object v7, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v8, "Stored SPS"

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 97
    :pswitch_4
    invoke-virtual {v5, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 98
    iget-object v7, p0, Ldef/abt;->bga:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    sget-object v7, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v8, "Stored VPS"

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 109
    :cond_3
    new-instance v7, Ldef/abx;

    new-instance v8, Ldef/aev;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-direct {v8, v9}, Ldef/aev;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-direct {v7, v8}, Ldef/abx;-><init>(Ldef/aev;)V

    .line 114
    :goto_2
    iget v7, v6, Ldef/abu;->bfu:I

    packed-switch v7, :pswitch_data_2

    .line 125
    sget-object v7, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Adding "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v9, v6, Ldef/abu;->bfu:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 126
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    :pswitch_5
    invoke-virtual {p0, v6}, Ldef/abt;->a(Ldef/abu;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 129
    iget v5, v6, Ldef/abu;->bfu:I

    packed-switch v5, :pswitch_data_3

    aput-boolean v4, v3, v4

    goto :goto_3

    .line 132
    :pswitch_6
    aget-boolean v5, v3, v4

    and-int/2addr v5, p1

    aput-boolean v5, v3, v4

    .line 139
    :cond_4
    :goto_3
    aget-boolean v5, v2, v4

    invoke-virtual {p0, v6}, Ldef/abt;->a(Ldef/abu;)Z

    move-result v6

    or-int/2addr v5, v6

    aput-boolean v5, v2, v4

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x20
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x20
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x20
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x13
        :pswitch_6
        :pswitch_6
    .end packed-switch
.end method

.method private KG()Ldef/uk;
    .locals 9

    .line 150
    new-instance v0, Ldef/uk;

    invoke-direct {v0}, Ldef/uk;-><init>()V

    iput-object v0, p0, Ldef/abt;->bcu:Ldef/uk;

    .line 151
    new-instance v0, Ldef/wl;

    const-string v1, "hvc1"

    invoke-direct {v0, v1}, Ldef/wl;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 152
    invoke-virtual {v0, v1}, Ldef/wl;->eh(I)V

    const/16 v2, 0x18

    .line 153
    invoke-virtual {v0, v2}, Ldef/wl;->eq(I)V

    .line 154
    invoke-virtual {v0, v1}, Ldef/wl;->ep(I)V

    const-wide/high16 v2, 0x4052000000000000L    # 72.0

    .line 155
    invoke-virtual {v0, v2, v3}, Ldef/wl;->n(D)V

    .line 156
    invoke-virtual {v0, v2, v3}, Ldef/wl;->o(D)V

    const/16 v2, 0x280

    .line 157
    invoke-virtual {v0, v2}, Ldef/wl;->setWidth(I)V

    const/16 v2, 0x1e0

    .line 158
    invoke-virtual {v0, v2}, Ldef/wl;->setHeight(I)V

    const-string v2, "HEVC Coding"

    .line 159
    invoke-virtual {v0, v2}, Ldef/wl;->bC(Ljava/lang/String;)V

    .line 161
    new-instance v2, Ldef/bmu;

    invoke-direct {v2}, Ldef/bmu;-><init>()V

    .line 163
    new-instance v3, Ldef/bmv$a;

    invoke-direct {v3}, Ldef/bmv$a;-><init>()V

    .line 164
    iput-boolean v1, v3, Ldef/bmv$a;->dyV:Z

    const/16 v4, 0x21

    .line 165
    iput v4, v3, Ldef/bmv$a;->dyX:I

    .line 166
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v3, Ldef/bmv$a;->dyY:Ljava/util/List;

    .line 167
    iget-object v4, p0, Ldef/abt;->bfY:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    .line 171
    new-instance v5, Ldef/bmv$a;

    invoke-direct {v5}, Ldef/bmv$a;-><init>()V

    .line 172
    iput-boolean v1, v5, Ldef/bmv$a;->dyV:Z

    const/16 v6, 0x22

    .line 173
    iput v6, v5, Ldef/bmv$a;->dyX:I

    .line 174
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v5, Ldef/bmv$a;->dyY:Ljava/util/List;

    .line 175
    iget-object v4, p0, Ldef/abt;->bfZ:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 179
    new-instance v4, Ldef/bmv$a;

    invoke-direct {v4}, Ldef/bmv$a;-><init>()V

    .line 180
    iput-boolean v1, v4, Ldef/bmv$a;->dyV:Z

    .line 181
    iput v6, v4, Ldef/bmv$a;->dyX:I

    .line 182
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v4, Ldef/bmv$a;->dyY:Ljava/util/List;

    .line 183
    iget-object v6, p0, Ldef/abt;->bga:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_0

    .line 187
    invoke-virtual {v2}, Ldef/bmu;->KB()Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x3

    new-array v7, v7, [Ldef/bmv$a;

    const/4 v8, 0x0

    aput-object v3, v7, v8

    aput-object v4, v7, v1

    const/4 v1, 0x2

    aput-object v5, v7, v1

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v6, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 189
    invoke-virtual {v0, v2}, Ldef/wl;->b(Ldef/sv;)V

    .line 190
    iget-object v1, p0, Ldef/abt;->bcu:Ldef/uk;

    invoke-virtual {v1, v0}, Ldef/uk;->b(Ldef/sv;)V

    .line 192
    iget-object v0, p0, Ldef/abt;->bcu:Ldef/uk;

    return-object v0

    .line 183
    :cond_0
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/nio/ByteBuffer;

    .line 184
    iget-object v7, v4, Ldef/bmv$a;->dyY:Ljava/util/List;

    invoke-static {v6}, Ldef/abt;->M(Ljava/nio/ByteBuffer;)[B

    move-result-object v6

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 175
    :cond_1
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    .line 176
    iget-object v8, v5, Ldef/bmv$a;->dyY:Ljava/util/List;

    invoke-static {v4}, Ldef/abt;->M(Ljava/nio/ByteBuffer;)[B

    move-result-object v4

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 167
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 168
    iget-object v6, v3, Ldef/bmv$a;->dyY:Ljava/util/List;

    invoke-static {v5}, Ldef/abt;->M(Ljava/nio/ByteBuffer;)[B

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 244
    new-instance p0, Ldef/abt;

    new-instance v0, Ldef/aar;

    const-string v1, "c:\\content\\test-UHD-HEVC_01_FMV_Med_track1.hvc"

    invoke-direct {v0, v1}, Ldef/aar;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Ldef/abt;-><init>(Ldef/aap;)V

    .line 245
    new-instance v0, Ldef/abb;

    invoke-direct {v0}, Ldef/abb;-><init>()V

    .line 246
    invoke-virtual {v0, p0}, Ldef/abb;->a(Ldef/abf;)V

    .line 247
    new-instance p0, Ldef/abj;

    invoke-direct {p0}, Ldef/abj;-><init>()V

    .line 248
    invoke-virtual {p0, v0}, Ldef/abj;->a(Ldef/abb;)Ldef/tb;

    move-result-object p0

    .line 249
    new-instance v0, Ljava/io/FileOutputStream;

    const-string v1, "output.mp4"

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-interface {p0, v0}, Ldef/tb;->b(Ljava/nio/channels/WritableByteChannel;)V

    return-void
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 221
    iget-object v0, p0, Ldef/abt;->bgb:Ljava/util/ArrayList;

    return-object v0
.end method

.method public R(Ljava/nio/ByteBuffer;)Ldef/abu;
    .locals 2

    const/4 v0, 0x0

    .line 230
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 231
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    .line 234
    new-instance v0, Ldef/abu;

    invoke-direct {v0}, Ldef/abu;-><init>()V

    const v1, 0x8000

    and-int/2addr v1, p1

    shr-int/lit8 v1, v1, 0xf

    .line 235
    iput v1, v0, Ldef/abu;->bft:I

    and-int/lit16 v1, p1, 0x7e00

    shr-int/lit8 v1, v1, 0x9

    .line 236
    iput v1, v0, Ldef/abu;->bfu:I

    and-int/lit16 v1, p1, 0x1f8

    shr-int/lit8 v1, v1, 0x3

    .line 237
    iput v1, v0, Ldef/abu;->bfv:I

    and-int/lit8 p1, p1, 0x7

    .line 238
    iput p1, v0, Ldef/abu;->bfw:I

    return-object v0
.end method

.method public a(Ljava/util/List;[Z[Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;[Z[Z)V"
        }
    .end annotation

    .line 198
    iget-object v0, p0, Ldef/abt;->bgb:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ldef/abt;->Q(Ljava/util/List;)Ldef/abd;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 199
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Create AU from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " NALs"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 200
    aget-boolean v1, p3, v0

    if-eqz v1, :cond_0

    .line 201
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v2, "  IDR"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 203
    :cond_0
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1}, Ljava/io/PrintStream;->println()V

    .line 205
    :goto_0
    aput-boolean v0, p2, v0

    const/4 p2, 0x1

    .line 206
    aput-boolean p2, p3, v0

    .line 207
    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method

.method a(Ldef/abu;)Z
    .locals 1

    .line 226
    iget v0, p1, Ldef/abu;->bfu:I

    if-ltz v0, :cond_0

    iget p1, p1, Ldef/abu;->bfu:I

    const/16 v0, 0x1f

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    const-string v0, "vide"

    return-object v0
.end method
