.class public final Ldef/hl$f;
.super Ldef/aah;
.source "LauncherLogProto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/hl$f$a;
    }
.end annotation


# static fields
.field private static volatile alF:[Ldef/hl$f;


# instance fields
.field public afm:I

.field public afn:I

.field public alG:I

.field public alH:I

.field public alI:I

.field public alJ:I

.field public alK:I

.field public alL:I

.field public alM:Ldef/hk$b;

.field public containerType:I

.field public controlType:I

.field public spanX:I

.field public spanY:I

.field public type:I

.field public ze:I

.field public zh:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 126
    invoke-direct {p0}, Ldef/aah;-><init>()V

    .line 127
    invoke-virtual {p0}, Ldef/hl$f;->sN()Ldef/hl$f;

    return-void
.end method

.method public static n([B)Ldef/hl$f;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 416
    new-instance v0, Ldef/hl$f;

    invoke-direct {v0}, Ldef/hl$f;-><init>()V

    invoke-static {v0, p0}, Ldef/aah;->a(Ldef/aah;[B)Ldef/aah;

    move-result-object p0

    check-cast p0, Ldef/hl$f;

    return-object p0
.end method

.method public static o(Ldef/zy;)Ldef/hl$f;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 422
    new-instance v0, Ldef/hl$f;

    invoke-direct {v0}, Ldef/hl$f;-><init>()V

    invoke-virtual {v0, p0}, Ldef/hl$f;->n(Ldef/zy;)Ldef/hl$f;

    move-result-object p0

    return-object p0
.end method

.method public static sM()[Ldef/hl$f;
    .locals 2

    .line 67
    sget-object v0, Ldef/hl$f;->alF:[Ldef/hl$f;

    if-nez v0, :cond_1

    .line 68
    sget-object v0, Ldef/aae;->aZP:Ljava/lang/Object;

    monitor-enter v0

    .line 70
    :try_start_0
    sget-object v1, Ldef/hl$f;->alF:[Ldef/hl$f;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 71
    new-array v1, v1, [Ldef/hl$f;

    sput-object v1, Ldef/hl$f;->alF:[Ldef/hl$f;

    .line 73
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 75
    :cond_1
    :goto_0
    sget-object v0, Ldef/hl$f;->alF:[Ldef/hl$f;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/zz;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 154
    iget v0, p0, Ldef/hl$f;->type:I

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 155
    iget v0, p0, Ldef/hl$f;->type:I

    invoke-virtual {p1, v1, v0}, Ldef/zz;->aD(II)V

    .line 157
    :cond_0
    iget v0, p0, Ldef/hl$f;->alG:I

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 158
    iget v2, p0, Ldef/hl$f;->alG:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 160
    :cond_1
    iget v0, p0, Ldef/hl$f;->zh:I

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    .line 161
    iget v2, p0, Ldef/hl$f;->zh:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 163
    :cond_2
    iget v0, p0, Ldef/hl$f;->afm:I

    if-eqz v0, :cond_3

    const/4 v0, 0x4

    .line 164
    iget v2, p0, Ldef/hl$f;->afm:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 166
    :cond_3
    iget v0, p0, Ldef/hl$f;->afn:I

    if-eqz v0, :cond_4

    const/4 v0, 0x5

    .line 167
    iget v2, p0, Ldef/hl$f;->afn:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 169
    :cond_4
    iget v0, p0, Ldef/hl$f;->containerType:I

    if-eqz v0, :cond_5

    const/4 v0, 0x6

    .line 170
    iget v2, p0, Ldef/hl$f;->containerType:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 172
    :cond_5
    iget v0, p0, Ldef/hl$f;->alH:I

    if-eqz v0, :cond_6

    const/4 v0, 0x7

    .line 173
    iget v2, p0, Ldef/hl$f;->alH:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 175
    :cond_6
    iget v0, p0, Ldef/hl$f;->controlType:I

    if-eqz v0, :cond_7

    const/16 v0, 0x8

    .line 176
    iget v2, p0, Ldef/hl$f;->controlType:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 178
    :cond_7
    iget v0, p0, Ldef/hl$f;->ze:I

    if-eqz v0, :cond_8

    const/16 v0, 0x9

    .line 179
    iget v2, p0, Ldef/hl$f;->ze:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 181
    :cond_8
    iget v0, p0, Ldef/hl$f;->alI:I

    if-eqz v0, :cond_9

    const/16 v0, 0xa

    .line 182
    iget v2, p0, Ldef/hl$f;->alI:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 184
    :cond_9
    iget v0, p0, Ldef/hl$f;->alJ:I

    if-eqz v0, :cond_a

    const/16 v0, 0xb

    .line 185
    iget v2, p0, Ldef/hl$f;->alJ:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 187
    :cond_a
    iget v0, p0, Ldef/hl$f;->alK:I

    if-eqz v0, :cond_b

    const/16 v0, 0xc

    .line 188
    iget v2, p0, Ldef/hl$f;->alK:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 190
    :cond_b
    iget v0, p0, Ldef/hl$f;->spanX:I

    if-eq v0, v1, :cond_c

    const/16 v0, 0xd

    .line 191
    iget v2, p0, Ldef/hl$f;->spanX:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 193
    :cond_c
    iget v0, p0, Ldef/hl$f;->spanY:I

    if-eq v0, v1, :cond_d

    const/16 v0, 0xe

    .line 194
    iget v1, p0, Ldef/hl$f;->spanY:I

    invoke-virtual {p1, v0, v1}, Ldef/zz;->aD(II)V

    .line 196
    :cond_d
    iget v0, p0, Ldef/hl$f;->alL:I

    if-eqz v0, :cond_e

    const/16 v0, 0xf

    .line 197
    iget v1, p0, Ldef/hl$f;->alL:I

    invoke-virtual {p1, v0, v1}, Ldef/zz;->aD(II)V

    .line 199
    :cond_e
    iget-object v0, p0, Ldef/hl$f;->alM:Ldef/hk$b;

    if-eqz v0, :cond_f

    const/16 v0, 0x10

    .line 200
    iget-object v1, p0, Ldef/hl$f;->alM:Ldef/hk$b;

    invoke-virtual {p1, v0, v1}, Ldef/zz;->b(ILdef/aah;)V

    .line 202
    :cond_f
    invoke-super {p0, p1}, Ldef/aah;->a(Ldef/zz;)V

    return-void
.end method

.method public synthetic c(Ldef/zy;)Ldef/aah;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0, p1}, Ldef/hl$f;->n(Ldef/zy;)Ldef/hl$f;

    move-result-object p1

    return-object p1
.end method

.method public n(Ldef/zy;)Ldef/hl$f;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ldef/zy;->IR()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 285
    invoke-static {p1, v0}, Ldef/aak;->b(Ldef/zy;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 404
    :sswitch_0
    iget-object v0, p0, Ldef/hl$f;->alM:Ldef/hk$b;

    if-nez v0, :cond_1

    .line 405
    new-instance v0, Ldef/hk$b;

    invoke-direct {v0}, Ldef/hk$b;-><init>()V

    iput-object v0, p0, Ldef/hl$f;->alM:Ldef/hk$b;

    .line 407
    :cond_1
    iget-object v0, p0, Ldef/hl$f;->alM:Ldef/hk$b;

    invoke-virtual {p1, v0}, Ldef/zy;->a(Ldef/aah;)V

    goto :goto_0

    .line 400
    :sswitch_1
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->alL:I

    goto :goto_0

    .line 396
    :sswitch_2
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->spanY:I

    goto :goto_0

    .line 392
    :sswitch_3
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->spanX:I

    goto :goto_0

    .line 388
    :sswitch_4
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->alK:I

    goto :goto_0

    .line 384
    :sswitch_5
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->alJ:I

    goto :goto_0

    .line 380
    :sswitch_6
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->alI:I

    goto :goto_0

    .line 363
    :sswitch_7
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 374
    :pswitch_0
    iput v0, p0, Ldef/hl$f;->ze:I

    goto :goto_0

    .line 343
    :sswitch_8
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    goto :goto_0

    .line 357
    :pswitch_1
    iput v0, p0, Ldef/hl$f;->controlType:I

    goto :goto_0

    .line 339
    :sswitch_9
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->alH:I

    goto :goto_0

    .line 319
    :sswitch_a
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_2

    goto :goto_0

    .line 333
    :pswitch_2
    iput v0, p0, Ldef/hl$f;->containerType:I

    goto :goto_0

    .line 315
    :sswitch_b
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->afn:I

    goto :goto_0

    .line 311
    :sswitch_c
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->afm:I

    goto :goto_0

    .line 307
    :sswitch_d
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->zh:I

    goto/16 :goto_0

    .line 303
    :sswitch_e
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hl$f;->alG:I

    goto/16 :goto_0

    .line 291
    :sswitch_f
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_3

    goto/16 :goto_0

    .line 297
    :pswitch_3
    iput v0, p0, Ldef/hl$f;->type:I

    goto/16 :goto_0

    :sswitch_10
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_10
        0x8 -> :sswitch_f
        0x10 -> :sswitch_e
        0x18 -> :sswitch_d
        0x20 -> :sswitch_c
        0x28 -> :sswitch_b
        0x30 -> :sswitch_a
        0x38 -> :sswitch_9
        0x40 -> :sswitch_8
        0x48 -> :sswitch_7
        0x50 -> :sswitch_6
        0x58 -> :sswitch_5
        0x60 -> :sswitch_4
        0x68 -> :sswitch_3
        0x70 -> :sswitch_2
        0x78 -> :sswitch_1
        0x82 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method protected rK()I
    .locals 4

    .line 207
    invoke-super {p0}, Ldef/aah;->rK()I

    move-result v0

    .line 208
    iget v1, p0, Ldef/hl$f;->type:I

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 209
    iget v1, p0, Ldef/hl$f;->type:I

    .line 210
    invoke-static {v2, v1}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 212
    :cond_0
    iget v1, p0, Ldef/hl$f;->alG:I

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    .line 213
    iget v3, p0, Ldef/hl$f;->alG:I

    .line 214
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 216
    :cond_1
    iget v1, p0, Ldef/hl$f;->zh:I

    if-eqz v1, :cond_2

    const/4 v1, 0x3

    .line 217
    iget v3, p0, Ldef/hl$f;->zh:I

    .line 218
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 220
    :cond_2
    iget v1, p0, Ldef/hl$f;->afm:I

    if-eqz v1, :cond_3

    const/4 v1, 0x4

    .line 221
    iget v3, p0, Ldef/hl$f;->afm:I

    .line 222
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 224
    :cond_3
    iget v1, p0, Ldef/hl$f;->afn:I

    if-eqz v1, :cond_4

    const/4 v1, 0x5

    .line 225
    iget v3, p0, Ldef/hl$f;->afn:I

    .line 226
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 228
    :cond_4
    iget v1, p0, Ldef/hl$f;->containerType:I

    if-eqz v1, :cond_5

    const/4 v1, 0x6

    .line 229
    iget v3, p0, Ldef/hl$f;->containerType:I

    .line 230
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 232
    :cond_5
    iget v1, p0, Ldef/hl$f;->alH:I

    if-eqz v1, :cond_6

    const/4 v1, 0x7

    .line 233
    iget v3, p0, Ldef/hl$f;->alH:I

    .line 234
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 236
    :cond_6
    iget v1, p0, Ldef/hl$f;->controlType:I

    if-eqz v1, :cond_7

    const/16 v1, 0x8

    .line 237
    iget v3, p0, Ldef/hl$f;->controlType:I

    .line 238
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 240
    :cond_7
    iget v1, p0, Ldef/hl$f;->ze:I

    if-eqz v1, :cond_8

    const/16 v1, 0x9

    .line 241
    iget v3, p0, Ldef/hl$f;->ze:I

    .line 242
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 244
    :cond_8
    iget v1, p0, Ldef/hl$f;->alI:I

    if-eqz v1, :cond_9

    const/16 v1, 0xa

    .line 245
    iget v3, p0, Ldef/hl$f;->alI:I

    .line 246
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 248
    :cond_9
    iget v1, p0, Ldef/hl$f;->alJ:I

    if-eqz v1, :cond_a

    const/16 v1, 0xb

    .line 249
    iget v3, p0, Ldef/hl$f;->alJ:I

    .line 250
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 252
    :cond_a
    iget v1, p0, Ldef/hl$f;->alK:I

    if-eqz v1, :cond_b

    const/16 v1, 0xc

    .line 253
    iget v3, p0, Ldef/hl$f;->alK:I

    .line 254
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 256
    :cond_b
    iget v1, p0, Ldef/hl$f;->spanX:I

    if-eq v1, v2, :cond_c

    const/16 v1, 0xd

    .line 257
    iget v3, p0, Ldef/hl$f;->spanX:I

    .line 258
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 260
    :cond_c
    iget v1, p0, Ldef/hl$f;->spanY:I

    if-eq v1, v2, :cond_d

    const/16 v1, 0xe

    .line 261
    iget v2, p0, Ldef/hl$f;->spanY:I

    .line 262
    invoke-static {v1, v2}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 264
    :cond_d
    iget v1, p0, Ldef/hl$f;->alL:I

    if-eqz v1, :cond_e

    const/16 v1, 0xf

    .line 265
    iget v2, p0, Ldef/hl$f;->alL:I

    .line 266
    invoke-static {v1, v2}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 268
    :cond_e
    iget-object v1, p0, Ldef/hl$f;->alM:Ldef/hk$b;

    if-eqz v1, :cond_f

    const/16 v1, 0x10

    .line 269
    iget-object v2, p0, Ldef/hl$f;->alM:Ldef/hk$b;

    .line 270
    invoke-static {v1, v2}, Ldef/zz;->d(ILdef/aah;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_f
    return v0
.end method

.method public sN()Ldef/hl$f;
    .locals 2

    const/4 v0, 0x0

    .line 131
    iput v0, p0, Ldef/hl$f;->type:I

    .line 132
    iput v0, p0, Ldef/hl$f;->alG:I

    .line 133
    iput v0, p0, Ldef/hl$f;->zh:I

    .line 134
    iput v0, p0, Ldef/hl$f;->afm:I

    .line 135
    iput v0, p0, Ldef/hl$f;->afn:I

    .line 136
    iput v0, p0, Ldef/hl$f;->containerType:I

    .line 137
    iput v0, p0, Ldef/hl$f;->alH:I

    .line 138
    iput v0, p0, Ldef/hl$f;->controlType:I

    .line 139
    iput v0, p0, Ldef/hl$f;->ze:I

    .line 140
    iput v0, p0, Ldef/hl$f;->alI:I

    .line 141
    iput v0, p0, Ldef/hl$f;->alJ:I

    .line 142
    iput v0, p0, Ldef/hl$f;->alK:I

    const/4 v1, 0x1

    .line 143
    iput v1, p0, Ldef/hl$f;->spanX:I

    .line 144
    iput v1, p0, Ldef/hl$f;->spanY:I

    .line 145
    iput v0, p0, Ldef/hl$f;->alL:I

    const/4 v0, 0x0

    .line 146
    iput-object v0, p0, Ldef/hl$f;->alM:Ldef/hk$b;

    const/4 v0, -0x1

    .line 147
    iput v0, p0, Ldef/hl$f;->aZR:I

    return-object p0
.end method
