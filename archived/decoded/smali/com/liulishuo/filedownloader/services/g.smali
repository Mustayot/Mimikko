.class Lcom/liulishuo/filedownloader/services/g;
.super Ljava/lang/Object;
.source "FileDownloadManager.java"

# interfaces
.implements Ldef/ano;


# instance fields
.field private final bAS:Ldef/any;

.field private final bAT:Lcom/liulishuo/filedownloader/services/h;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-static {}, Ldef/aof;->TO()Ldef/aof;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Ldef/aof;->TQ()Ldef/any;

    move-result-object v1

    iput-object v1, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    .line 55
    new-instance v1, Lcom/liulishuo/filedownloader/services/h;

    invoke-virtual {v0}, Ldef/aof;->TS()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/liulishuo/filedownloader/services/h;-><init>(I)V

    iput-object v1, p0, Lcom/liulishuo/filedownloader/services/g;->bAT:Lcom/liulishuo/filedownloader/services/h;

    return-void
.end method


# virtual methods
.method public I(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 205
    invoke-static {p1, p2}, Ldef/apf;->M(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/liulishuo/filedownloader/services/g;->iP(I)Z

    move-result p1

    return p1
.end method

.method public ST()V
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0}, Ldef/any;->clear()V

    return-void
.end method

.method public Tg()V
    .locals 5

    .line 231
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAT:Lcom/liulishuo/filedownloader/services/h;

    invoke-virtual {v0}, Lcom/liulishuo/filedownloader/services/h;->Vn()Ljava/util/List;

    move-result-object v0

    .line 233
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_0

    const-string v1, "pause all tasks %d"

    const/4 v2, 0x1

    .line 234
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {p0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 237
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 238
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/liulishuo/filedownloader/services/g;->hZ(I)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public a(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 293
    :cond_0
    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/g;->bAT:Lcom/liulishuo/filedownloader/services/h;

    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/liulishuo/filedownloader/services/h;->iQ(I)Z

    move-result v1

    .line 297
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->RN()B

    move-result v2

    invoke-static {v2}, Lcom/liulishuo/filedownloader/model/b;->iG(I)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-eqz v1, :cond_3

    :goto_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const-string v1, "%d status is[%s](not finish) & but not in the pool"

    const/4 v2, 0x2

    .line 318
    new-array v2, v2, [Ljava/lang/Object;

    .line 319
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v0

    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->RN()B

    move-result p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    aput-object p1, v2, v3

    .line 318
    invoke-static {p0, v1, v2}, Ldef/apc;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return v0
.end method

.method public declared-synchronized b(Ljava/lang/String;Ljava/lang/String;ZIIIZLcom/liulishuo/filedownloader/model/FileDownloadHeader;Z)V
    .locals 18

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    move-object/from16 v8, p2

    move/from16 v9, p3

    monitor-enter p0

    .line 65
    :try_start_0
    sget-boolean v1, Ldef/apc;->bBo:Z

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v1, :cond_0

    const-string v1, "request start the task with url(%s) path(%s) isDirectory(%B)"

    const/4 v2, 0x3

    .line 66
    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v11

    aput-object v8, v2, v12

    .line 67
    invoke-static/range {p3 .. p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, v10

    .line 66
    invoke-static {v7, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 72
    :cond_0
    invoke-static {}, Ldef/anr;->Tu()V

    .line 74
    invoke-static/range {p1 .. p3}, Ldef/apf;->b(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v13

    .line 75
    iget-object v1, v7, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v1, v13}, Ldef/any;->ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v9, :cond_3

    if-nez v1, :cond_3

    .line 82
    invoke-static/range {p2 .. p2}, Ldef/apf;->dW(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v12}, Ldef/apf;->b(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v1

    .line 84
    iget-object v3, v7, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v3, v1}, Ldef/any;->ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 85
    invoke-virtual {v3}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getTargetFilePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 86
    sget-boolean v4, Ldef/apc;->bBo:Z

    if-eqz v4, :cond_1

    const-string v4, "task[%d] find model by dirCaseId[%d]"

    .line 87
    new-array v5, v10, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v12

    invoke-static {v7, v4, v5}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 90
    :cond_1
    iget-object v4, v7, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v4, v1}, Ldef/any;->iq(I)Ljava/util/List;

    move-result-object v1

    move-object v15, v1

    goto :goto_0

    :cond_2
    move-object v15, v2

    :goto_0
    move-object v14, v3

    goto :goto_1

    :cond_3
    move-object v14, v1

    move-object v15, v2

    .line 94
    :goto_1
    invoke-static {v13, v14, v7, v12}, Ldef/apb;->a(ILcom/liulishuo/filedownloader/model/FileDownloadModel;Ldef/ano;Z)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 95
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_4

    const-string v0, "has already started download %d"

    .line 96
    new-array v1, v12, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v11

    invoke-static {v7, v0, v1}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    :cond_4
    monitor-exit p0

    return-void

    :cond_5
    if-eqz v14, :cond_6

    .line 101
    :try_start_1
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getTargetFilePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 102
    :cond_6
    invoke-static {v8, v9, v2}, Ldef/apf;->a(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_2
    move/from16 v6, p7

    move-object v5, v1

    .line 103
    invoke-static {v13, v5, v6, v12}, Ldef/apb;->a(ILjava/lang/String;ZZ)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 105
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_7

    const-string v0, "has already completed downloading %d"

    .line 106
    new-array v1, v12, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v11

    invoke-static {v7, v0, v1}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 108
    :cond_7
    monitor-exit p0

    return-void

    :cond_8
    const-wide/16 v2, 0x0

    if-eqz v14, :cond_9

    .line 111
    :try_start_2
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->UK()J

    move-result-wide v16

    goto :goto_3

    :cond_9
    move-wide/from16 v16, v2

    :goto_3
    if-eqz v14, :cond_a

    .line 112
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->Ug()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    .line 113
    :cond_a
    invoke-static {v5}, Ldef/apf;->dQ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_4
    move-object v4, v1

    move v1, v13

    move-wide/from16 v2, v16

    move-object/from16 v16, v5

    move-object/from16 v6, p0

    .line 114
    invoke-static/range {v1 .. v6}, Ldef/apb;->a(IJLjava/lang/String;Ljava/lang/String;Ldef/ano;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 116
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_b

    const-string v0, "there is an another task with the same target-file-path %d %s"

    .line 117
    new-array v1, v10, [Ljava/lang/Object;

    .line 119
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v11

    aput-object v16, v1, v12

    .line 118
    invoke-static {v7, v0, v1}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_b
    if-eqz v14, :cond_c

    .line 124
    iget-object v0, v7, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0, v13}, Ldef/any;->remove(I)Z

    .line 125
    iget-object v0, v7, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0, v13}, Ldef/any;->ir(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 127
    :cond_c
    monitor-exit p0

    return-void

    :cond_d
    if-eqz v14, :cond_11

    .line 134
    :try_start_3
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->RN()B

    move-result v1

    const/4 v2, -0x2

    if-eq v1, v2, :cond_e

    .line 135
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->RN()B

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_e

    .line 136
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->RN()B

    move-result v1

    if-eq v1, v12, :cond_e

    .line 137
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->RN()B

    move-result v1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_e

    .line 138
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->RN()B

    move-result v1

    if-ne v1, v10, :cond_11

    .line 141
    :cond_e
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v1

    if-eq v1, v13, :cond_f

    .line 143
    iget-object v0, v7, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v1

    invoke-interface {v0, v1}, Ldef/any;->remove(I)Z

    .line 144
    iget-object v0, v7, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getId()I

    move-result v1

    invoke-interface {v0, v1}, Ldef/any;->ir(I)V

    .line 146
    invoke-virtual {v14, v13}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->setId(I)V

    .line 147
    invoke-virtual {v14, v8, v9}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->f(Ljava/lang/String;Z)V

    if-eqz v15, :cond_13

    .line 149
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/liulishuo/filedownloader/model/a;

    .line 150
    invoke-virtual {v1, v13}, Lcom/liulishuo/filedownloader/model/a;->setId(I)V

    .line 151
    iget-object v2, v7, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v2, v1}, Ldef/any;->a(Lcom/liulishuo/filedownloader/model/a;)V

    goto :goto_5

    .line 157
    :cond_f
    invoke-virtual {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 160
    invoke-virtual {v14, v0}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->setUrl(Ljava/lang/String;)V

    goto :goto_6

    :cond_10
    const/4 v12, 0x0

    goto :goto_6

    :cond_11
    if-nez v14, :cond_12

    .line 168
    new-instance v14, Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    invoke-direct {v14}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;-><init>()V

    .line 170
    :cond_12
    invoke-virtual {v14, v0}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->setUrl(Ljava/lang/String;)V

    .line 171
    invoke-virtual {v14, v8, v9}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->f(Ljava/lang/String;Z)V

    .line 173
    invoke-virtual {v14, v13}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->setId(I)V

    const-wide/16 v0, 0x0

    .line 174
    invoke-virtual {v14, v0, v1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->bP(J)V

    .line 175
    invoke-virtual {v14, v0, v1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->bR(J)V

    .line 176
    invoke-virtual {v14, v12}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->n(B)V

    .line 177
    invoke-virtual {v14, v12}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->iE(I)V

    :cond_13
    :goto_6
    if-eqz v12, :cond_14

    .line 183
    iget-object v0, v7, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0, v14}, Ldef/any;->c(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)V

    .line 186
    :cond_14
    new-instance v0, Ldef/aog$a;

    invoke-direct {v0}, Ldef/aog$a;-><init>()V

    .line 189
    invoke-virtual {v0, v14}, Ldef/aog$a;->f(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)Ldef/aog$a;

    move-result-object v0

    move-object/from16 v1, p8

    .line 190
    invoke-virtual {v0, v1}, Ldef/aog$a;->b(Lcom/liulishuo/filedownloader/model/FileDownloadHeader;)Ldef/aog$a;

    move-result-object v0

    .line 191
    invoke-virtual {v0, v7}, Ldef/aog$a;->a(Ldef/ano;)Ldef/aog$a;

    move-result-object v0

    .line 192
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aog$a;->h(Ljava/lang/Integer;)Ldef/aog$a;

    move-result-object v0

    .line 193
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aog$a;->i(Ljava/lang/Integer;)Ldef/aog$a;

    move-result-object v0

    .line 194
    invoke-static/range {p7 .. p7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aog$a;->d(Ljava/lang/Boolean;)Ldef/aog$a;

    move-result-object v0

    .line 195
    invoke-static/range {p9 .. p9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aog$a;->e(Ljava/lang/Boolean;)Ldef/aog$a;

    move-result-object v0

    .line 196
    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aog$a;->j(Ljava/lang/Integer;)Ldef/aog$a;

    move-result-object v0

    .line 197
    invoke-virtual {v0}, Ldef/aog$a;->Uh()Ldef/aog;

    move-result-object v0

    .line 200
    iget-object v1, v7, Lcom/liulishuo/filedownloader/services/g;->bAT:Lcom/liulishuo/filedownloader/services/h;

    invoke-virtual {v1, v0}, Lcom/liulishuo/filedownloader/services/h;->a(Ldef/aog;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 202
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 64
    monitor-exit p0

    throw v0
.end method

.method public hP(I)J
    .locals 5

    .line 243
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0, p1}, Ldef/any;->ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    .line 248
    :cond_0
    invoke-virtual {v0}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->UM()I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_1

    .line 250
    invoke-virtual {v0}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->UK()J

    move-result-wide v0

    return-wide v0

    .line 252
    :cond_1
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0, p1}, Ldef/any;->iq(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 253
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eq v0, v3, :cond_2

    goto :goto_0

    .line 256
    :cond_2
    invoke-static {p1}, Lcom/liulishuo/filedownloader/model/a;->ac(Ljava/util/List;)J

    move-result-wide v0

    return-wide v0

    :cond_3
    :goto_0
    return-wide v1
.end method

.method public hQ(I)J
    .locals 2

    .line 262
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0, p1}, Ldef/any;->ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    move-result-object p1

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 267
    :cond_0
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->getTotal()J

    move-result-wide v0

    return-wide v0
.end method

.method public hZ(I)Z
    .locals 5

    .line 213
    sget-boolean v0, Ldef/apc;->bBo:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const-string v0, "request pause the task %d"

    .line 214
    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {p0, v0, v3}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 217
    :cond_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0, p1}, Ldef/any;->ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 v1, -0x2

    .line 222
    invoke-virtual {v0, v1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->n(B)V

    .line 223
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAT:Lcom/liulishuo/filedownloader/services/h;

    invoke-virtual {v0, p1}, Lcom/liulishuo/filedownloader/services/h;->cancel(I)V

    return v2
.end method

.method public iP(I)Z
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0, p1}, Ldef/any;->ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/liulishuo/filedownloader/services/g;->a(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)Z

    move-result p1

    return p1
.end method

.method public ib(I)B
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v0, p1}, Ldef/any;->ip(I)Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 276
    :cond_0
    invoke-virtual {p1}, Lcom/liulishuo/filedownloader/model/FileDownloadModel;->RN()B

    move-result p1

    return p1
.end method

.method public declared-synchronized ic(I)Z
    .locals 1

    monitor-enter p0

    .line 284
    :try_start_0
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAT:Lcom/liulishuo/filedownloader/services/h;

    invoke-virtual {v0, p1}, Lcom/liulishuo/filedownloader/services/h;->ic(I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public id(I)Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const-string v2, "The task[%d] id is invalid, can\'t clear it."

    .line 337
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    invoke-static {p0, v2, v0}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    .line 341
    :cond_0
    invoke-virtual {p0, p1}, Lcom/liulishuo/filedownloader/services/g;->iP(I)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "The task[%d] is downloading, can\'t clear it."

    .line 342
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    invoke-static {p0, v2, v0}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    .line 346
    :cond_1
    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v1, p1}, Ldef/any;->remove(I)Z

    .line 347
    iget-object v1, p0, Lcom/liulishuo/filedownloader/services/g;->bAS:Ldef/any;

    invoke-interface {v1, p1}, Ldef/any;->ir(I)V

    return v0
.end method

.method public isIdle()Z
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAT:Lcom/liulishuo/filedownloader/services/h;

    invoke-virtual {v0}, Lcom/liulishuo/filedownloader/services/h;->Vm()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public n(Ljava/lang/String;I)I
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/liulishuo/filedownloader/services/g;->bAT:Lcom/liulishuo/filedownloader/services/h;

    invoke-virtual {v0, p1, p2}, Lcom/liulishuo/filedownloader/services/h;->n(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method
