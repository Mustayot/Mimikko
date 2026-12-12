.class public Ldef/amq;
.super Ljava/lang/Object;
.source "DownloadTaskHunter.java"

# interfaces
.implements Ldef/amm$d;
.implements Ldef/ann;
.implements Ldef/ann$a;
.implements Ldef/ann$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/amq$a;
    }
.end annotation


# instance fields
.field private buP:J

.field private final bvh:Ljava/lang/Object;

.field private bvl:Ldef/anj;

.field private final bvm:Ldef/amq$a;

.field private volatile bvn:B

.field private bvo:Ljava/lang/Throwable;

.field private final bvp:Ldef/ani$b;

.field private final bvq:Ldef/ani$a;

.field private bvr:J

.field private bvs:I

.field private bvt:Z

.field private bvu:Z

.field private bvv:Ljava/lang/String;

.field private bvw:Z


# direct methods
.method constructor <init>(Ldef/amq$a;Ljava/lang/Object;)V
    .locals 2

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 322
    iput-byte v0, p0, Ldef/amq;->bvn:B

    const/4 v1, 0x0

    .line 323
    iput-object v1, p0, Ldef/amq;->bvo:Ljava/lang/Throwable;

    .line 338
    iput-boolean v0, p0, Ldef/amq;->bvw:Z

    .line 341
    iput-object p2, p0, Ldef/amq;->bvh:Ljava/lang/Object;

    .line 342
    iput-object p1, p0, Ldef/amq;->bvm:Ldef/amq$a;

    .line 343
    new-instance p2, Ldef/amo;

    invoke-direct {p2}, Ldef/amo;-><init>()V

    .line 344
    iput-object p2, p0, Ldef/amq;->bvp:Ldef/ani$b;

    .line 345
    iput-object p2, p0, Ldef/amq;->bvq:Ldef/ani$a;

    .line 346
    new-instance p2, Ldef/amz;

    invoke-interface {p1}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ldef/amz;-><init>(Ldef/amm$b;Ldef/amm$d;)V

    iput-object p2, p0, Ldef/amq;->bvl:Ldef/anj;

    return-void
.end method

.method private e(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V
    .locals 8

    .line 128
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    .line 129
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->RN()B

    move-result v1

    .line 131
    iput-byte v1, p0, Ldef/amq;->bvn:B

    .line 132
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->RX()Z

    move-result v2

    iput-boolean v2, p0, Ldef/amq;->bvt:Z

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_1

    .line 144
    :pswitch_1
    iget-object v0, p0, Ldef/amq;->bvl:Ldef/anj;

    invoke-interface {v0, p1}, Ldef/anj;->g(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto/16 :goto_1

    .line 179
    :pswitch_2
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->Uz()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amq;->bvr:J

    .line 180
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->getThrowable()Ljava/lang/Throwable;

    move-result-object v0

    iput-object v0, p0, Ldef/amq;->bvo:Ljava/lang/Throwable;

    .line 181
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->RV()I

    move-result v0

    iput v0, p0, Ldef/amq;->bvs:I

    .line 183
    iget-object v0, p0, Ldef/amq;->bvp:Ldef/ani$b;

    invoke-interface {v0}, Ldef/ani$b;->reset()V

    .line 186
    iget-object v0, p0, Ldef/amq;->bvl:Ldef/anj;

    invoke-interface {v0, p1}, Ldef/anj;->k(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto/16 :goto_1

    .line 167
    :pswitch_3
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->Uz()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amq;->bvr:J

    .line 168
    iget-object v0, p0, Ldef/amq;->bvp:Ldef/ani$b;

    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->Uz()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Ldef/ani$b;->bG(J)V

    .line 171
    iget-object v0, p0, Ldef/amq;->bvl:Ldef/anj;

    invoke-interface {v0, p1}, Ldef/anj;->i(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto/16 :goto_1

    .line 147
    :pswitch_4
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->UA()J

    move-result-wide v5

    iput-wide v5, p0, Ldef/amq;->buP:J

    .line 148
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->RT()Z

    move-result v1

    iput-boolean v1, p0, Ldef/amq;->bvu:Z

    .line 149
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->getEtag()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ldef/amq;->bvv:Ljava/lang/String;

    .line 151
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->getFileName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 153
    invoke-interface {v0}, Ldef/amm;->RE()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    const-string v5, "already has mFilename[%s], but assign mFilename[%s] again"

    .line 154
    new-array v2, v2, [Ljava/lang/Object;

    .line 156
    invoke-interface {v0}, Ldef/amm;->RE()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    aput-object v1, v2, v4

    .line 154
    invoke-static {p0, v5, v2}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 158
    :cond_0
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0, v1}, Ldef/amq$a;->dr(Ljava/lang/String;)V

    .line 161
    :cond_1
    iget-object v0, p0, Ldef/amq;->bvp:Ldef/ani$b;

    iget-wide v1, p0, Ldef/amq;->bvr:J

    invoke-interface {v0, v1, v2}, Ldef/ani$b;->bE(J)V

    .line 164
    iget-object v0, p0, Ldef/amq;->bvl:Ldef/anj;

    invoke-interface {v0, p1}, Ldef/anj;->h(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto/16 :goto_1

    .line 136
    :pswitch_5
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->Uz()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amq;->bvr:J

    .line 137
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->UA()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amq;->buP:J

    .line 140
    iget-object v0, p0, Ldef/amq;->bvl:Ldef/anj;

    invoke-interface {v0, p1}, Ldef/anj;->f(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto/16 :goto_1

    .line 189
    :pswitch_6
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->getThrowable()Ljava/lang/Throwable;

    move-result-object v0

    iput-object v0, p0, Ldef/amq;->bvo:Ljava/lang/Throwable;

    .line 190
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->Uz()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amq;->bvr:J

    .line 193
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    iget-object v1, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v1}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ldef/amw;->a(Ldef/amm$b;Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z

    goto/16 :goto_1

    .line 202
    :pswitch_7
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->UD()Z

    move-result v0

    iput-boolean v0, p0, Ldef/amq;->bvw:Z

    .line 204
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->UA()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amq;->bvr:J

    .line 205
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->UA()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amq;->buP:J

    .line 208
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    iget-object v1, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v1}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ldef/amw;->a(Ldef/amm$b;Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z

    goto/16 :goto_1

    .line 212
    :pswitch_8
    iget-object v1, p0, Ldef/amq;->bvp:Ldef/ani$b;

    invoke-interface {v1}, Ldef/ani$b;->reset()V

    .line 214
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v1

    invoke-interface {v0}, Ldef/amm;->getId()I

    move-result v5

    invoke-virtual {v1, v5}, Ldef/amw;->hR(I)I

    move-result v1

    if-gt v1, v4, :cond_2

    .line 218
    invoke-interface {v0}, Ldef/amm;->RD()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 219
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v5

    .line 220
    invoke-interface {v0}, Ldef/amm;->getUrl()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0}, Ldef/amm;->getTargetFilePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Ldef/apf;->M(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 219
    invoke-virtual {v5, v6}, Ldef/amw;->hR(I)I

    move-result v5

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :goto_0
    add-int/2addr v1, v5

    if-gt v1, v4, :cond_3

    .line 230
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v1

    .line 231
    invoke-interface {v0}, Ldef/amm;->getId()I

    move-result v5

    invoke-virtual {v1, v5}, Ldef/and;->ib(I)B

    move-result v1

    const-string v5, "warn, but no mListener to receive, switch to pending %d %d"

    .line 232
    new-array v2, v2, [Ljava/lang/Object;

    .line 233
    invoke-interface {v0}, Ldef/amm;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v4

    .line 232
    invoke-static {p0, v5, v2}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 236
    invoke-static {v1}, Lcom/liulishuo/filedownloader/model/b;->iH(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 240
    iput-byte v4, p0, Ldef/amq;->bvn:B

    .line 241
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->UA()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amq;->buP:J

    .line 242
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->Uz()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/amq;->bvr:J

    .line 244
    iget-object v0, p0, Ldef/amq;->bvp:Ldef/ani$b;

    iget-wide v1, p0, Ldef/amq;->bvr:J

    invoke-interface {v0, v1, v2}, Ldef/ani$b;->bE(J)V

    .line 246
    iget-object v0, p0, Ldef/amq;->bvl:Ldef/anj;

    check-cast p1, Lcom/liulishuo/filedownloader/message/MessageSnapshot$a;

    .line 248
    invoke-interface {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot$a;->UE()Lcom/liulishuo/filedownloader/message/MessageSnapshot;

    move-result-object p1

    .line 247
    invoke-interface {v0, p1}, Ldef/anj;->f(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto :goto_1

    .line 257
    :cond_3
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    iget-object v1, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v1}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ldef/amw;->a(Ldef/amm$b;Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z

    :goto_1
    :pswitch_9
    return-void

    :pswitch_data_0
    .packed-switch -0x4
        :pswitch_8
        :pswitch_7
        :pswitch_9
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private getId()I
    .locals 1

    .line 562
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm;->getId()I

    move-result v0

    return v0
.end method

.method private prepare()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 527
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v0

    .line 528
    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    .line 530
    invoke-interface {v0}, Ldef/amm;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    .line 531
    invoke-interface {v0}, Ldef/amm;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/apf;->dN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/amm;->do(Ljava/lang/String;)Ldef/amm;

    .line 532
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_0

    const-string v1, "save Path is null to %s"

    .line 533
    new-array v4, v3, [Ljava/lang/Object;

    invoke-interface {v0}, Ldef/amm;->getPath()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {p0, v1, v4}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 538
    :cond_0
    invoke-interface {v0}, Ldef/amm;->RD()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 539
    new-instance v1, Ljava/io/File;

    invoke-interface {v0}, Ldef/amm;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    goto :goto_0

    .line 541
    :cond_1
    invoke-interface {v0}, Ldef/amm;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/apf;->dW(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 547
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 550
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_3

    .line 551
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 552
    :cond_2
    new-instance v1, Ljava/io/IOException;

    new-array v3, v3, [Ljava/lang/Object;

    .line 556
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    const-string v0, "Create parent directory failed, please make sure you have permission to create file or directory on the path: %s"

    .line 553
    invoke-static {v0, v3}, Ldef/apf;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_1
    return-void

    .line 543
    :cond_4
    new-instance v1, Ljava/security/InvalidParameterException;

    new-array v3, v3, [Ljava/lang/Object;

    .line 545
    invoke-interface {v0}, Ldef/amm;->getPath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    const-string v0, "the provided mPath[%s] is invalid, can\'t find its directory"

    .line 544
    invoke-static {v0, v3}, Ldef/apf;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public RM()I
    .locals 1

    .line 475
    iget-object v0, p0, Ldef/amq;->bvq:Ldef/ani$a;

    invoke-interface {v0}, Ldef/ani$a;->RM()I

    move-result v0

    return v0
.end method

.method public RN()B
    .locals 1

    .line 440
    iget-byte v0, p0, Ldef/amq;->bvn:B

    return v0
.end method

.method public RQ()Ljava/lang/Throwable;
    .locals 1

    .line 490
    iget-object v0, p0, Ldef/amq;->bvo:Ljava/lang/Throwable;

    return-object v0
.end method

.method public RR()Z
    .locals 1

    .line 500
    iget-boolean v0, p0, Ldef/amq;->bvw:Z

    return v0
.end method

.method public RT()Z
    .locals 1

    .line 505
    iget-boolean v0, p0, Ldef/amq;->bvu:Z

    return v0
.end method

.method public RV()I
    .locals 1

    .line 495
    iget v0, p0, Ldef/amq;->bvs:I

    return v0
.end method

.method public RX()Z
    .locals 1

    .line 515
    iget-boolean v0, p0, Ldef/amq;->bvt:Z

    return v0
.end method

.method public Sl()V
    .locals 2

    .line 278
    invoke-static {}, Ldef/ana;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    .line 279
    invoke-static {}, Ldef/ana;->SM()Ldef/ana$a;

    move-result-object v0

    iget-object v1, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v1}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v1

    invoke-interface {v1}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/ana$a;->h(Ldef/amm;)V

    :cond_0
    return-void
.end method

.method public Sm()V
    .locals 6

    .line 285
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    .line 287
    invoke-static {}, Ldef/ana;->isValid()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 288
    invoke-static {}, Ldef/ana;->SM()Ldef/ana$a;

    move-result-object v1

    invoke-interface {v1, v0}, Ldef/ana$a;->i(Ldef/amm;)V

    .line 291
    :cond_0
    sget-boolean v1, Ldef/apc;->bBo:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const-string v1, "filedownloader:lifecycle:over %s by %d "

    const/4 v3, 0x2

    .line 292
    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    .line 293
    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v4

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    .line 292
    invoke-static {p0, v1, v3}, Ldef/apc;->e(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 296
    :cond_1
    iget-object v1, p0, Ldef/amq;->bvp:Ldef/ani$b;

    iget-wide v3, p0, Ldef/amq;->bvr:J

    invoke-interface {v1, v3, v4}, Ldef/ani$b;->bF(J)V

    .line 297
    iget-object v1, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v1}, Ldef/amq$a;->Sr()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 299
    iget-object v1, p0, Ldef/amq;->bvm:Ldef/amq$a;

    .line 300
    invoke-interface {v1}, Ldef/amq$a;->Sr()Ljava/util/ArrayList;

    move-result-object v1

    .line 301
    invoke-virtual {v1}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 302
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_0
    if-ge v2, v3, :cond_2

    .line 304
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/amm$a;

    invoke-interface {v4, v0}, Ldef/amm$a;->a(Ldef/amm;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 308
    :cond_2
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/anh;->To()Ldef/anl;

    move-result-object v0

    iget-object v1, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v1}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/anl;->e(Ldef/amm$b;)V

    return-void
.end method

.method public Ss()Ldef/anj;
    .locals 1

    .line 116
    iget-object v0, p0, Ldef/amq;->bvl:Ldef/anj;

    return-object v0
.end method

.method public St()V
    .locals 8

    .line 351
    iget-object v0, p0, Ldef/amq;->bvh:Ljava/lang/Object;

    monitor-enter v0

    .line 352
    :try_start_0
    iget-byte v1, p0, Ldef/amq;->bvn:B

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    const-string v1, "High concurrent cause, this task %d will not input to launch pool, because of the status isn\'t idle : %d"

    .line 353
    new-array v2, v2, [Ljava/lang/Object;

    .line 355
    invoke-direct {p0}, Ldef/amq;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v4

    iget-byte v4, p0, Ldef/amq;->bvn:B

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v2, v3

    .line 353
    invoke-static {p0, v1, v2}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 356
    monitor-exit v0

    return-void

    :cond_0
    const/16 v1, 0xa

    .line 359
    iput-byte v1, p0, Ldef/amq;->bvn:B

    .line 360
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 362
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v0

    .line 363
    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v1

    .line 365
    invoke-static {}, Ldef/ana;->isValid()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 366
    invoke-static {}, Ldef/ana;->SM()Ldef/ana$a;

    move-result-object v5

    invoke-interface {v5, v1}, Ldef/ana$a;->f(Ldef/amm;)V

    .line 369
    :cond_1
    sget-boolean v5, Ldef/apc;->bBo:Z

    if-eqz v5, :cond_2

    const-string v5, "call start Url[%s], Path[%s] Listener[%s], Tag[%s]"

    const/4 v6, 0x4

    .line 370
    new-array v6, v6, [Ljava/lang/Object;

    .line 372
    invoke-interface {v1}, Ldef/amm;->getUrl()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    invoke-interface {v1}, Ldef/amm;->getPath()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v3

    invoke-interface {v1}, Ldef/amm;->RF()Ldef/amx;

    move-result-object v7

    aput-object v7, v6, v2

    const/4 v2, 0x3

    invoke-interface {v1}, Ldef/amm;->getTag()Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v6, v2

    .line 370
    invoke-static {p0, v5, v6}, Ldef/apc;->e(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 378
    :cond_2
    :try_start_1
    invoke-direct {p0}, Ldef/amq;->prepare()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 382
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v2

    invoke-virtual {v2, v0}, Ldef/amw;->b(Ldef/amm$b;)V

    .line 383
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v2

    invoke-virtual {p0, v1}, Ldef/amq;->n(Ljava/lang/Throwable;)Lcom/liulishuo/filedownloader/message/MessageSnapshot;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ldef/amw;->a(Ldef/amm$b;Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 387
    invoke-static {}, Ldef/ang;->SY()Ldef/ang;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/ang;->a(Ldef/ann$b;)V

    .line 390
    :cond_3
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_4

    const-string v0, "the task[%d] has been into the launch pool."

    .line 391
    new-array v1, v3, [Ljava/lang/Object;

    invoke-direct {p0}, Ldef/amq;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-static {p0, v0, v1}, Ldef/apc;->e(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    return-void

    :catchall_0
    move-exception v1

    .line 360
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public Su()J
    .locals 2

    .line 480
    iget-wide v0, p0, Ldef/amq;->bvr:J

    return-wide v0
.end method

.method public a(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z
    .locals 4

    .line 45
    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v0

    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->RN()B

    move-result v1

    invoke-static {v0, v1}, Lcom/liulishuo/filedownloader/model/b;->bd(II)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 46
    sget-boolean p1, Ldef/apc;->bBo:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const-string p1, "can\'t update mStatus change by keep ahead, %d, but the current mStatus is %d, %d"

    const/4 v2, 0x3

    .line 47
    new-array v2, v2, [Ljava/lang/Object;

    iget-byte v3, p0, Ldef/amq;->bvn:B

    .line 48
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    aput-object v3, v2, v0

    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v3

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v1, 0x2

    invoke-direct {p0}, Ldef/amq;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    .line 47
    invoke-static {p0, p1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return v0

    .line 53
    :cond_1
    invoke-direct {p0, p1}, Ldef/amq;->e(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    return v1
.end method

.method public b(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z
    .locals 5

    .line 59
    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v0

    .line 60
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->RN()B

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, -0x2

    if-ne v4, v0, :cond_1

    .line 62
    invoke-static {v1}, Lcom/liulishuo/filedownloader/model/b;->iH(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 63
    sget-boolean p1, Ldef/apc;->bBo:Z

    if-eqz p1, :cond_0

    const-string p1, "High concurrent cause, callback pending, but has already be paused %d"

    .line 70
    new-array v0, v3, [Ljava/lang/Object;

    .line 71
    invoke-direct {p0}, Ldef/amq;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    .line 70
    invoke-static {p0, p1, v0}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return v3

    .line 76
    :cond_1
    invoke-static {v0, v1}, Lcom/liulishuo/filedownloader/model/b;->be(II)Z

    move-result v0

    if-nez v0, :cond_3

    .line 77
    sget-boolean p1, Ldef/apc;->bBo:Z

    if-eqz p1, :cond_2

    const-string p1, "can\'t update mStatus change by keep flow, %d, but the current mStatus is %d, %d"

    const/4 v0, 0x3

    .line 78
    new-array v0, v0, [Ljava/lang/Object;

    iget-byte v1, p0, Ldef/amq;->bvn:B

    .line 79
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    aput-object v1, v0, v2

    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    invoke-direct {p0}, Ldef/amq;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    .line 78
    invoke-static {p0, p1, v0}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    return v2

    .line 85
    :cond_3
    invoke-direct {p0, p1}, Ldef/amq;->e(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    return v3
.end method

.method public c(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z
    .locals 1

    .line 91
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    invoke-static {v0}, Lcom/liulishuo/filedownloader/model/b;->k(Ldef/amm;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 95
    :cond_0
    invoke-direct {p0, p1}, Ldef/amq;->e(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    const/4 p1, 0x1

    return p1
.end method

.method public c(Ldef/amx;)Z
    .locals 1

    .line 661
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm;->RF()Ldef/amx;

    move-result-object v0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public d(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z
    .locals 3

    .line 101
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm;->RD()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 105
    :cond_0
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->RN()B

    move-result v0

    const/4 v2, -0x4

    if-ne v0, v2, :cond_2

    .line 106
    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 110
    :cond_1
    invoke-direct {p0, p1}, Ldef/amq;->e(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v1
.end method

.method public free()V
    .locals 5

    .line 520
    sget-boolean v0, Ldef/apc;->bBo:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "free the task %d, when the status is %d"

    const/4 v2, 0x2

    .line 521
    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {p0}, Ldef/amq;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v3, 0x1

    iget-byte v4, p0, Ldef/amq;->bvn:B

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {p0, v0, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 523
    :cond_0
    iput-byte v1, p0, Ldef/amq;->bvn:B

    return-void
.end method

.method public getEtag()Ljava/lang/String;
    .locals 1

    .line 510
    iget-object v0, p0, Ldef/amq;->bvv:Ljava/lang/String;

    return-object v0
.end method

.method public getTotalBytes()J
    .locals 2

    .line 485
    iget-wide v0, p0, Ldef/amq;->buP:J

    return-wide v0
.end method

.method public hO(I)V
    .locals 1

    .line 470
    iget-object v0, p0, Ldef/amq;->bvq:Ldef/ani$a;

    invoke-interface {v0, p1}, Ldef/ani$a;->hO(I)V

    return-void
.end method

.method public n(Ljava/lang/Throwable;)Lcom/liulishuo/filedownloader/message/MessageSnapshot;
    .locals 3

    const/4 v0, -0x1

    .line 121
    iput-byte v0, p0, Ldef/amq;->bvn:B

    .line 122
    iput-object p1, p0, Ldef/amq;->bvo:Ljava/lang/Throwable;

    .line 123
    invoke-direct {p0}, Ldef/amq;->getId()I

    move-result v0

    invoke-virtual {p0}, Ldef/amq;->Su()J

    move-result-wide v1

    invoke-static {v0, v1, v2, p1}, Lcom/liulishuo/filedownloader/message/d;->a(IJLjava/lang/Throwable;)Lcom/liulishuo/filedownloader/message/MessageSnapshot;

    move-result-object p1

    return-object p1
.end method

.method public onBegin()V
    .locals 4

    .line 266
    invoke-static {}, Ldef/ana;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 267
    invoke-static {}, Ldef/ana;->SM()Ldef/ana$a;

    move-result-object v0

    iget-object v1, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v1}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v1

    invoke-interface {v1}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/ana$a;->g(Ldef/amm;)V

    .line 270
    :cond_0
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_1

    const-string v0, "filedownloader:lifecycle:start %s by %d "

    const/4 v1, 0x2

    .line 271
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 272
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v3

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {p0, v0, v1}, Ldef/apc;->e(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public pause()Z
    .locals 7

    .line 397
    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v0

    invoke-static {v0}, Lcom/liulishuo/filedownloader/model/b;->iG(I)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 398
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_0

    const-string v0, "High concurrent cause, Already is over, can\'t pause again, %d %d"

    const/4 v3, 0x2

    .line 405
    new-array v3, v3, [Ljava/lang/Object;

    .line 406
    invoke-virtual {p0}, Ldef/amq;->RN()B

    move-result v4

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v3, v2

    iget-object v4, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v4}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v4

    invoke-interface {v4}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v4

    invoke-interface {v4}, Ldef/amm;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    .line 405
    invoke-static {p0, v0, v3}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return v2

    :cond_1
    const/4 v0, -0x2

    .line 410
    iput-byte v0, p0, Ldef/amq;->bvn:B

    .line 412
    iget-object v0, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v0

    .line 413
    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v3

    .line 415
    invoke-static {}, Ldef/ang;->SY()Ldef/ang;

    move-result-object v4

    invoke-virtual {v4, p0}, Ldef/ang;->b(Ldef/ann$b;)V

    .line 416
    sget-boolean v4, Ldef/apc;->bBo:Z

    if-eqz v4, :cond_2

    const-string v4, "the task[%d] has been expired from the launch pool."

    .line 417
    new-array v5, v1, [Ljava/lang/Object;

    invoke-direct {p0}, Ldef/amq;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-static {p0, v4, v5}, Ldef/apc;->e(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 420
    :cond_2
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v4

    invoke-virtual {v4}, Ldef/anh;->Tk()Z

    move-result v4

    if-nez v4, :cond_3

    .line 421
    sget-boolean v4, Ldef/apc;->bBo:Z

    if-eqz v4, :cond_4

    const-string v4, "request pause the task[%d] to the download service, but the download service isn\'t connected yet."

    .line 422
    new-array v5, v1, [Ljava/lang/Object;

    .line 423
    invoke-interface {v3}, Ldef/amm;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    .line 422
    invoke-static {p0, v4, v5}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 426
    :cond_3
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v2

    invoke-interface {v3}, Ldef/amm;->getId()I

    move-result v4

    invoke-virtual {v2, v4}, Ldef/and;->hZ(I)Z

    .line 430
    :cond_4
    :goto_0
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v2

    invoke-virtual {v2, v0}, Ldef/amw;->b(Ldef/amm$b;)V

    .line 431
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v2

    invoke-static {v3}, Lcom/liulishuo/filedownloader/message/d;->j(Ldef/amm;)Lcom/liulishuo/filedownloader/message/MessageSnapshot;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ldef/amw;->a(Ldef/amm$b;Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z

    .line 433
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v2

    invoke-virtual {v2}, Ldef/anh;->To()Ldef/anl;

    move-result-object v2

    invoke-interface {v2, v0}, Ldef/anl;->e(Ldef/amm$b;)V

    return v1
.end method

.method public reset()V
    .locals 3

    const/4 v0, 0x0

    .line 445
    iput-object v0, p0, Ldef/amq;->bvo:Ljava/lang/Throwable;

    .line 447
    iput-object v0, p0, Ldef/amq;->bvv:Ljava/lang/String;

    const/4 v0, 0x0

    .line 448
    iput-boolean v0, p0, Ldef/amq;->bvu:Z

    .line 449
    iput v0, p0, Ldef/amq;->bvs:I

    .line 450
    iput-boolean v0, p0, Ldef/amq;->bvw:Z

    .line 451
    iput-boolean v0, p0, Ldef/amq;->bvt:Z

    const-wide/16 v1, 0x0

    .line 453
    iput-wide v1, p0, Ldef/amq;->bvr:J

    .line 454
    iput-wide v1, p0, Ldef/amq;->buP:J

    .line 456
    iget-object v1, p0, Ldef/amq;->bvp:Ldef/ani$b;

    invoke-interface {v1}, Ldef/ani$b;->reset()V

    .line 458
    iget-byte v1, p0, Ldef/amq;->bvn:B

    invoke-static {v1}, Lcom/liulishuo/filedownloader/model/b;->iG(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 459
    iget-object v1, p0, Ldef/amq;->bvl:Ldef/anj;

    invoke-interface {v1}, Ldef/anj;->SK()V

    .line 460
    new-instance v1, Ldef/amz;

    iget-object v2, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v2}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Ldef/amz;-><init>(Ldef/amm$b;Ldef/amm$d;)V

    iput-object v1, p0, Ldef/amq;->bvl:Ldef/anj;

    goto :goto_0

    .line 462
    :cond_0
    iget-object v1, p0, Ldef/amq;->bvl:Ldef/anj;

    iget-object v2, p0, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v2}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v2

    invoke-interface {v1, v2, p0}, Ldef/anj;->b(Ldef/amm$b;Ldef/amm$d;)V

    .line 465
    :goto_0
    iput-byte v0, p0, Ldef/amq;->bvn:B

    return-void
.end method

.method public start()V
    .locals 18

    move-object/from16 v1, p0

    .line 568
    iget-byte v0, v1, Ldef/amq;->bvn:B

    const/4 v2, 0x2

    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v0, v3, :cond_0

    const-string v0, "High concurrent cause, this task %d will not start, because the of status isn\'t toLaunchPool: %d"

    .line 569
    new-array v2, v2, [Ljava/lang/Object;

    .line 571
    invoke-direct/range {p0 .. p0}, Ldef/amq;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    iget-byte v3, v1, Ldef/amq;->bvn:B

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    aput-object v3, v2, v5

    .line 569
    invoke-static {v1, v0, v2}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 575
    :cond_0
    iget-object v0, v1, Ldef/amq;->bvm:Ldef/amq$a;

    invoke-interface {v0}, Ldef/amq$a;->Sq()Ldef/amm$b;

    move-result-object v6

    .line 576
    invoke-interface {v6}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    .line 578
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v7

    .line 579
    invoke-virtual {v7}, Ldef/anh;->To()Ldef/anl;

    move-result-object v7

    .line 582
    :try_start_0
    invoke-interface {v7, v6}, Ldef/anl;->f(Ldef/amm$b;)Z

    move-result v8

    if-eqz v8, :cond_1

    return-void

    .line 586
    :cond_1
    iget-object v8, v1, Ldef/amq;->bvh:Ljava/lang/Object;

    monitor-enter v8
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 587
    :try_start_1
    iget-byte v9, v1, Ldef/amq;->bvn:B

    if-eq v9, v3, :cond_2

    const-string v0, "High concurrent cause, this task %d will not start, the status can\'t assign to toFileDownloadService, because the status isn\'t toLaunchPool: %d"

    .line 588
    new-array v2, v2, [Ljava/lang/Object;

    .line 591
    invoke-direct/range {p0 .. p0}, Ldef/amq;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    iget-byte v3, v1, Ldef/amq;->bvn:B

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    aput-object v3, v2, v5

    .line 588
    invoke-static {v1, v0, v2}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 592
    monitor-exit v8

    return-void

    :cond_2
    const/16 v2, 0xb

    .line 595
    iput-byte v2, v1, Ldef/amq;->bvn:B

    .line 596
    monitor-exit v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 598
    :try_start_2
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v2

    invoke-virtual {v2, v6}, Ldef/amw;->b(Ldef/amm$b;)V

    .line 600
    invoke-interface {v0}, Ldef/amm;->getId()I

    move-result v2

    invoke-interface {v0}, Ldef/amm;->getTargetFilePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0}, Ldef/amm;->RO()Z

    move-result v8

    .line 599
    invoke-static {v2, v3, v8, v5}, Ldef/apb;->a(ILjava/lang/String;ZZ)Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 606
    :cond_3
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v8

    .line 608
    invoke-interface {v0}, Ldef/amm;->getUrl()Ljava/lang/String;

    move-result-object v9

    .line 609
    invoke-interface {v0}, Ldef/amm;->getPath()Ljava/lang/String;

    move-result-object v10

    .line 610
    invoke-interface {v0}, Ldef/amm;->RD()Z

    move-result v11

    .line 611
    invoke-interface {v0}, Ldef/amm;->RB()I

    move-result v12

    .line 612
    invoke-interface {v0}, Ldef/amm;->RC()I

    move-result v13

    .line 613
    invoke-interface {v0}, Ldef/amm;->RU()I

    move-result v14

    .line 614
    invoke-interface {v0}, Ldef/amm;->RO()Z

    move-result v15

    iget-object v2, v1, Ldef/amq;->bvm:Ldef/amq$a;

    .line 615
    invoke-interface {v2}, Ldef/amq$a;->Sp()Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    move-result-object v16

    .line 616
    invoke-interface {v0}, Ldef/amm;->RY()Z

    move-result v17

    .line 607
    invoke-virtual/range {v8 .. v17}, Ldef/and;->a(Ljava/lang/String;Ljava/lang/String;ZIIIZLcom/liulishuo/filedownloader/model/FileDownloadHeader;Z)Z

    move-result v0

    .line 618
    iget-byte v2, v1, Ldef/amq;->bvn:B

    const/4 v3, -0x2

    if-ne v2, v3, :cond_5

    const-string v2, "High concurrent cause, this task %d will be paused,because of the status is paused, so the pause action must be applied"

    .line 619
    new-array v3, v5, [Ljava/lang/Object;

    .line 622
    invoke-direct/range {p0 .. p0}, Ldef/amq;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    .line 619
    invoke-static {v1, v2, v3}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_4

    .line 624
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-direct/range {p0 .. p0}, Ldef/amq;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ldef/and;->hZ(I)Z

    :cond_4
    return-void

    :cond_5
    if-nez v0, :cond_7

    .line 631
    invoke-interface {v7, v6}, Ldef/anl;->f(Ldef/amm$b;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 632
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "Occur Unknown Error, when request to start maybe some problem in binder, maybe the process was killed in unexpected."

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ldef/amq;->n(Ljava/lang/Throwable;)Lcom/liulishuo/filedownloader/message/MessageSnapshot;

    move-result-object v0

    .line 637
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v2

    invoke-virtual {v2, v6}, Ldef/amw;->a(Ldef/amm$b;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 638
    invoke-interface {v7, v6}, Ldef/anl;->e(Ldef/amm$b;)V

    .line 639
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v2

    invoke-virtual {v2, v6}, Ldef/amw;->b(Ldef/amm$b;)V

    .line 642
    :cond_6
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v2

    invoke-virtual {v2, v6, v0}, Ldef/amw;->a(Ldef/amm$b;Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z

    goto :goto_0

    .line 649
    :cond_7
    invoke-interface {v7, v6}, Ldef/anl;->e(Ldef/amm$b;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 596
    :try_start_3
    monitor-exit v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    .line 653
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 655
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v2

    invoke-virtual {v1, v0}, Ldef/amq;->n(Ljava/lang/Throwable;)Lcom/liulishuo/filedownloader/message/MessageSnapshot;

    move-result-object v0

    invoke-virtual {v2, v6, v0}, Ldef/amw;->a(Ldef/amm$b;Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z

    :cond_8
    :goto_0
    return-void
.end method
