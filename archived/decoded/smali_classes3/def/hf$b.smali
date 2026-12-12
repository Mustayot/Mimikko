.class public final Ldef/hf$b;
.super Ldef/aah;
.source "LauncherDumpProto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/hf$b$a;
    }
.end annotation


# static fields
.field private static volatile afk:[Ldef/hf$b;


# instance fields
.field public afl:I

.field public afm:I

.field public afn:I

.field public afo:Ljava/lang/String;

.field public afp:Ljava/lang/String;

.field public afq:I

.field public containerType:I

.field public packageName:Ljava/lang/String;

.field public spanX:I

.field public spanY:I

.field public type:I

.field public ze:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 90
    invoke-direct {p0}, Ldef/aah;-><init>()V

    .line 91
    invoke-virtual {p0}, Ldef/hf$b;->rJ()Ldef/hf$b;

    return-void
.end method

.method public static b(Ldef/zy;)Ldef/hf$b;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 311
    new-instance v0, Ldef/hf$b;

    invoke-direct {v0}, Ldef/hf$b;-><init>()V

    invoke-virtual {v0, p0}, Ldef/hf$b;->a(Ldef/zy;)Ldef/hf$b;

    move-result-object p0

    return-object p0
.end method

.method public static h([B)Ldef/hf$b;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 305
    new-instance v0, Ldef/hf$b;

    invoke-direct {v0}, Ldef/hf$b;-><init>()V

    invoke-static {v0, p0}, Ldef/aah;->a(Ldef/aah;[B)Ldef/aah;

    move-result-object p0

    check-cast p0, Ldef/hf$b;

    return-object p0
.end method

.method public static rI()[Ldef/hf$b;
    .locals 2

    .line 43
    sget-object v0, Ldef/hf$b;->afk:[Ldef/hf$b;

    if-nez v0, :cond_1

    .line 44
    sget-object v0, Ldef/aae;->aZP:Ljava/lang/Object;

    monitor-enter v0

    .line 46
    :try_start_0
    sget-object v1, Ldef/hf$b;->afk:[Ldef/hf$b;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 47
    new-array v1, v1, [Ldef/hf$b;

    sput-object v1, Ldef/hf$b;->afk:[Ldef/hf$b;

    .line 49
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 51
    :cond_1
    :goto_0
    sget-object v0, Ldef/hf$b;->afk:[Ldef/hf$b;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/zy;)Ldef/hf$b;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ldef/zy;->IR()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 217
    invoke-static {p1, v0}, Ldef/aak;->b(Ldef/zy;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 290
    :sswitch_0
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 294
    :pswitch_0
    iput v0, p0, Ldef/hf$b;->afq:I

    goto :goto_0

    .line 286
    :sswitch_1
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hf$b;->spanY:I

    goto :goto_0

    .line 282
    :sswitch_2
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hf$b;->spanX:I

    goto :goto_0

    .line 278
    :sswitch_3
    invoke-virtual {p1}, Ldef/zy;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/hf$b;->afp:Ljava/lang/String;

    goto :goto_0

    .line 274
    :sswitch_4
    invoke-virtual {p1}, Ldef/zy;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/hf$b;->afo:Ljava/lang/String;

    goto :goto_0

    .line 270
    :sswitch_5
    invoke-virtual {p1}, Ldef/zy;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/hf$b;->packageName:Ljava/lang/String;

    goto :goto_0

    .line 258
    :sswitch_6
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    goto :goto_0

    .line 264
    :pswitch_1
    iput v0, p0, Ldef/hf$b;->ze:I

    goto :goto_0

    .line 246
    :sswitch_7
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_2

    goto :goto_0

    .line 252
    :pswitch_2
    iput v0, p0, Ldef/hf$b;->containerType:I

    goto :goto_0

    .line 242
    :sswitch_8
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hf$b;->afn:I

    goto :goto_0

    .line 238
    :sswitch_9
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hf$b;->afm:I

    goto :goto_0

    .line 234
    :sswitch_a
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    iput v0, p0, Ldef/hf$b;->afl:I

    goto :goto_0

    .line 223
    :sswitch_b
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_3

    goto :goto_0

    .line 228
    :pswitch_3
    iput v0, p0, Ldef/hf$b;->type:I

    goto :goto_0

    :sswitch_c
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_c
        0x8 -> :sswitch_b
        0x10 -> :sswitch_a
        0x18 -> :sswitch_9
        0x20 -> :sswitch_8
        0x28 -> :sswitch_7
        0x30 -> :sswitch_6
        0x3a -> :sswitch_5
        0x42 -> :sswitch_4
        0x4a -> :sswitch_3
        0x50 -> :sswitch_2
        0x58 -> :sswitch_1
        0x60 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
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
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method public a(Ldef/zz;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    iget v0, p0, Ldef/hf$b;->type:I

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 115
    iget v0, p0, Ldef/hf$b;->type:I

    invoke-virtual {p1, v1, v0}, Ldef/zz;->aD(II)V

    .line 117
    :cond_0
    iget v0, p0, Ldef/hf$b;->afl:I

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 118
    iget v2, p0, Ldef/hf$b;->afl:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 120
    :cond_1
    iget v0, p0, Ldef/hf$b;->afm:I

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    .line 121
    iget v2, p0, Ldef/hf$b;->afm:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 123
    :cond_2
    iget v0, p0, Ldef/hf$b;->afn:I

    if-eqz v0, :cond_3

    const/4 v0, 0x4

    .line 124
    iget v2, p0, Ldef/hf$b;->afn:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 126
    :cond_3
    iget v0, p0, Ldef/hf$b;->containerType:I

    if-eqz v0, :cond_4

    const/4 v0, 0x5

    .line 127
    iget v2, p0, Ldef/hf$b;->containerType:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 129
    :cond_4
    iget v0, p0, Ldef/hf$b;->ze:I

    if-eqz v0, :cond_5

    const/4 v0, 0x6

    .line 130
    iget v2, p0, Ldef/hf$b;->ze:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 132
    :cond_5
    iget-object v0, p0, Ldef/hf$b;->packageName:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const/4 v0, 0x7

    .line 133
    iget-object v2, p0, Ldef/hf$b;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Ldef/zz;->g(ILjava/lang/String;)V

    .line 135
    :cond_6
    iget-object v0, p0, Ldef/hf$b;->afo:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const/16 v0, 0x8

    .line 136
    iget-object v2, p0, Ldef/hf$b;->afo:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Ldef/zz;->g(ILjava/lang/String;)V

    .line 138
    :cond_7
    iget-object v0, p0, Ldef/hf$b;->afp:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const/16 v0, 0x9

    .line 139
    iget-object v2, p0, Ldef/hf$b;->afp:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Ldef/zz;->g(ILjava/lang/String;)V

    .line 141
    :cond_8
    iget v0, p0, Ldef/hf$b;->spanX:I

    if-eq v0, v1, :cond_9

    const/16 v0, 0xa

    .line 142
    iget v2, p0, Ldef/hf$b;->spanX:I

    invoke-virtual {p1, v0, v2}, Ldef/zz;->aD(II)V

    .line 144
    :cond_9
    iget v0, p0, Ldef/hf$b;->spanY:I

    if-eq v0, v1, :cond_a

    const/16 v0, 0xb

    .line 145
    iget v1, p0, Ldef/hf$b;->spanY:I

    invoke-virtual {p1, v0, v1}, Ldef/zz;->aD(II)V

    .line 147
    :cond_a
    iget v0, p0, Ldef/hf$b;->afq:I

    if-eqz v0, :cond_b

    const/16 v0, 0xc

    .line 148
    iget v1, p0, Ldef/hf$b;->afq:I

    invoke-virtual {p1, v0, v1}, Ldef/zz;->aD(II)V

    .line 150
    :cond_b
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

    .line 30
    invoke-virtual {p0, p1}, Ldef/hf$b;->a(Ldef/zy;)Ldef/hf$b;

    move-result-object p1

    return-object p1
.end method

.method public rJ()Ldef/hf$b;
    .locals 2

    const/4 v0, 0x0

    .line 95
    iput v0, p0, Ldef/hf$b;->type:I

    .line 96
    iput v0, p0, Ldef/hf$b;->afl:I

    .line 97
    iput v0, p0, Ldef/hf$b;->afm:I

    .line 98
    iput v0, p0, Ldef/hf$b;->afn:I

    .line 99
    iput v0, p0, Ldef/hf$b;->containerType:I

    .line 100
    iput v0, p0, Ldef/hf$b;->ze:I

    const-string v1, ""

    .line 101
    iput-object v1, p0, Ldef/hf$b;->packageName:Ljava/lang/String;

    const-string v1, ""

    .line 102
    iput-object v1, p0, Ldef/hf$b;->afo:Ljava/lang/String;

    const-string v1, ""

    .line 103
    iput-object v1, p0, Ldef/hf$b;->afp:Ljava/lang/String;

    const/4 v1, 0x1

    .line 104
    iput v1, p0, Ldef/hf$b;->spanX:I

    .line 105
    iput v1, p0, Ldef/hf$b;->spanY:I

    .line 106
    iput v0, p0, Ldef/hf$b;->afq:I

    const/4 v0, -0x1

    .line 107
    iput v0, p0, Ldef/hf$b;->aZR:I

    return-object p0
.end method

.method protected rK()I
    .locals 4

    .line 155
    invoke-super {p0}, Ldef/aah;->rK()I

    move-result v0

    .line 156
    iget v1, p0, Ldef/hf$b;->type:I

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 157
    iget v1, p0, Ldef/hf$b;->type:I

    .line 158
    invoke-static {v2, v1}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 160
    :cond_0
    iget v1, p0, Ldef/hf$b;->afl:I

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    .line 161
    iget v3, p0, Ldef/hf$b;->afl:I

    .line 162
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 164
    :cond_1
    iget v1, p0, Ldef/hf$b;->afm:I

    if-eqz v1, :cond_2

    const/4 v1, 0x3

    .line 165
    iget v3, p0, Ldef/hf$b;->afm:I

    .line 166
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 168
    :cond_2
    iget v1, p0, Ldef/hf$b;->afn:I

    if-eqz v1, :cond_3

    const/4 v1, 0x4

    .line 169
    iget v3, p0, Ldef/hf$b;->afn:I

    .line 170
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 172
    :cond_3
    iget v1, p0, Ldef/hf$b;->containerType:I

    if-eqz v1, :cond_4

    const/4 v1, 0x5

    .line 173
    iget v3, p0, Ldef/hf$b;->containerType:I

    .line 174
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 176
    :cond_4
    iget v1, p0, Ldef/hf$b;->ze:I

    if-eqz v1, :cond_5

    const/4 v1, 0x6

    .line 177
    iget v3, p0, Ldef/hf$b;->ze:I

    .line 178
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 180
    :cond_5
    iget-object v1, p0, Ldef/hf$b;->packageName:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const/4 v1, 0x7

    .line 181
    iget-object v3, p0, Ldef/hf$b;->packageName:Ljava/lang/String;

    .line 182
    invoke-static {v1, v3}, Ldef/zz;->h(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 184
    :cond_6
    iget-object v1, p0, Ldef/hf$b;->afo:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const/16 v1, 0x8

    .line 185
    iget-object v3, p0, Ldef/hf$b;->afo:Ljava/lang/String;

    .line 186
    invoke-static {v1, v3}, Ldef/zz;->h(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 188
    :cond_7
    iget-object v1, p0, Ldef/hf$b;->afp:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    const/16 v1, 0x9

    .line 189
    iget-object v3, p0, Ldef/hf$b;->afp:Ljava/lang/String;

    .line 190
    invoke-static {v1, v3}, Ldef/zz;->h(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 192
    :cond_8
    iget v1, p0, Ldef/hf$b;->spanX:I

    if-eq v1, v2, :cond_9

    const/16 v1, 0xa

    .line 193
    iget v3, p0, Ldef/hf$b;->spanX:I

    .line 194
    invoke-static {v1, v3}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 196
    :cond_9
    iget v1, p0, Ldef/hf$b;->spanY:I

    if-eq v1, v2, :cond_a

    const/16 v1, 0xb

    .line 197
    iget v2, p0, Ldef/hf$b;->spanY:I

    .line 198
    invoke-static {v1, v2}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 200
    :cond_a
    iget v1, p0, Ldef/hf$b;->afq:I

    if-eqz v1, :cond_b

    const/16 v1, 0xc

    .line 201
    iget v2, p0, Ldef/hf$b;->afq:I

    .line 202
    invoke-static {v1, v2}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    :cond_b
    return v0
.end method
