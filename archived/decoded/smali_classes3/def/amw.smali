.class public Ldef/amw;
.super Ljava/lang/Object;
.source "FileDownloadList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/amw$a;
    }
.end annotation


# instance fields
.field private final bvH:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/amm$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    return-void
.end method

.method synthetic constructor <init>(Ldef/amw$1;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ldef/amw;-><init>()V

    return-void
.end method

.method public static SA()Ldef/amw;
    .locals 1

    .line 38
    invoke-static {}, Ldef/amw$a;->SC()Ldef/amw;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method SB()[Ldef/amm$b;
    .locals 3

    .line 148
    iget-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v0

    .line 150
    :try_start_0
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ldef/amm$b;

    .line 151
    iget-object v2, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ldef/amm$b;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 152
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method V(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/amm$b;",
            ">;)V"
        }
    .end annotation

    .line 161
    iget-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v0

    .line 162
    :try_start_0
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/amm$b;

    .line 163
    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 164
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 167
    :cond_1
    iget-object p1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 168
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method a(ILdef/amx;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ldef/amx;",
            ")",
            "Ljava/util/List<",
            "Ldef/amm$b;",
            ">;"
        }
    .end annotation

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 135
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v1

    .line 137
    :try_start_0
    iget-object v2, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/amm$b;

    .line 138
    invoke-interface {v3}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v4

    invoke-interface {v4}, Ldef/amm;->RF()Ldef/amx;

    move-result-object v4

    if-ne v4, p2, :cond_0

    invoke-interface {v3}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v4

    invoke-interface {v4}, Ldef/amm;->Rz()Z

    move-result v4

    if-nez v4, :cond_0

    .line 139
    invoke-interface {v3, p1}, Ldef/amm$b;->hN(I)V

    .line 140
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 143
    :cond_1
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception p1

    .line 144
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method a(Ldef/amm$b;)Z
    .locals 1

    .line 116
    iget-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public a(Ldef/amm$b;Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Z
    .locals 8

    .line 176
    invoke-virtual {p2}, Lcom/liulishuo/filedownloader/message/MessageSnapshot;->RN()B

    move-result v0

    .line 178
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v1

    .line 179
    :try_start_0
    iget-object v2, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 180
    iget-object v4, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-nez v4, :cond_0

    .line 181
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v4

    invoke-virtual {v4}, Ldef/and;->SU()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 182
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v4

    invoke-virtual {v4, v3}, Ldef/anh;->stopForeground(Z)V

    .line 185
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 186
    sget-boolean v1, Ldef/apc;->bBo:Z

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    .line 187
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "remove %s left %d %d"

    const/4 v6, 0x3

    .line 188
    new-array v6, v6, [Ljava/lang/Object;

    aput-object p1, v6, v5

    .line 189
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    aput-object v7, v6, v3

    iget-object v7, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v4

    .line 188
    invoke-static {p0, v1, v6}, Ldef/apc;->e(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    if-eqz v2, :cond_2

    .line 194
    invoke-interface {p1}, Ldef/amm$b;->Sa()Ldef/ann$a;

    move-result-object p1

    .line 195
    invoke-interface {p1}, Ldef/ann$a;->Ss()Ldef/anj;

    move-result-object p1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 202
    :pswitch_0
    invoke-interface {p1, p2}, Ldef/anj;->m(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto :goto_0

    .line 205
    :pswitch_1
    invoke-interface {p1, p2}, Ldef/anj;->n(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto :goto_0

    .line 209
    :pswitch_2
    invoke-static {p2}, Lcom/liulishuo/filedownloader/message/d;->t(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)Lcom/liulishuo/filedownloader/message/MessageSnapshot;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/anj;->j(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto :goto_0

    .line 199
    :pswitch_3
    invoke-interface {p1, p2}, Ldef/anj;->l(Lcom/liulishuo/filedownloader/message/MessageSnapshot;)V

    goto :goto_0

    :cond_2
    const-string p2, "remove error, not exist: %s %d"

    .line 215
    new-array v1, v4, [Ljava/lang/Object;

    aput-object p1, v1, v5

    .line 216
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    aput-object p1, v1, v3

    .line 215
    invoke-static {p0, p2, v1}, Ldef/apc;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return v2

    :catchall_0
    move-exception p1

    .line 185
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    nop

    :pswitch_data_0
    .packed-switch -0x4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method b(Ldef/amm$b;)V
    .locals 1

    .line 223
    invoke-interface {p1}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm;->Rz()Z

    move-result v0

    if-nez v0, :cond_0

    .line 227
    invoke-interface {p1}, Ldef/amm$b;->Sd()V

    .line 230
    :cond_0
    invoke-interface {p1}, Ldef/amm$b;->Sa()Ldef/ann$a;

    move-result-object v0

    invoke-interface {v0}, Ldef/ann$a;->Ss()Ldef/anj;

    move-result-object v0

    invoke-interface {v0}, Ldef/anj;->SG()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 231
    invoke-virtual {p0, p1}, Ldef/amw;->c(Ldef/amm$b;)V

    :cond_1
    return-void
.end method

.method c(Ldef/amm$b;)V
    .locals 5

    .line 241
    invoke-interface {p1}, Ldef/amm$b;->Se()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 245
    :cond_0
    iget-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v0

    .line 246
    :try_start_0
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    const-string v1, "already has %s"

    .line 247
    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    invoke-static {p0, v1, v3}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 249
    :cond_1
    invoke-interface {p1}, Ldef/amm$b;->Sf()V

    .line 250
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_2

    const-string v1, "add list in all %s %d %d"

    const/4 v4, 0x3

    .line 252
    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v2

    .line 253
    invoke-interface {p1}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object p1

    invoke-interface {p1}, Ldef/amm;->RN()B

    move-result p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    aput-object p1, v4, v3

    const/4 p1, 0x2

    iget-object v2, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, p1

    .line 252
    invoke-static {p0, v1, v4}, Ldef/apc;->e(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 256
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method d(Ldef/amx;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/amx;",
            ")",
            "Ljava/util/List<",
            "Ldef/amm$b;",
            ">;"
        }
    .end annotation

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 121
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v1

    .line 123
    :try_start_0
    iget-object v2, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/amm$b;

    .line 124
    invoke-interface {v3, p1}, Ldef/amm$b;->b(Ldef/amx;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 125
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 128
    :cond_1
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception p1

    .line 129
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method hR(I)I
    .locals 4

    .line 61
    iget-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v0

    .line 62
    :try_start_0
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/amm$b;

    .line 63
    invoke-interface {v3, p1}, Ldef/amm$b;->hM(I)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 67
    :cond_1
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public hS(I)Ldef/amm$b;
    .locals 4

    .line 72
    iget-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v0

    .line 73
    :try_start_0
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/amm$b;

    .line 75
    invoke-interface {v2, p1}, Ldef/amm$b;->hM(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 76
    monitor-exit v0

    return-object v2

    .line 79
    :cond_1
    monitor-exit v0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method hT(I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ldef/amm$b;",
            ">;"
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 85
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v1

    .line 86
    :try_start_0
    iget-object v2, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/amm$b;

    .line 87
    invoke-interface {v3, p1}, Ldef/amm$b;->hM(I)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ldef/amm$b;->Sb()Z

    move-result v4

    if-nez v4, :cond_0

    .line 89
    invoke-interface {v3}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v4

    invoke-interface {v4}, Ldef/amm;->RN()B

    move-result v4

    if-eqz v4, :cond_0

    const/16 v5, 0xa

    if-eq v4, v5, :cond_0

    .line 92
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 96
    :cond_1
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method hU(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ldef/amm$b;",
            ">;"
        }
    .end annotation

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 103
    iget-object v1, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    monitor-enter v1

    .line 104
    :try_start_0
    iget-object v2, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/amm$b;

    .line 105
    invoke-interface {v3, p1}, Ldef/amm$b;->hM(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 106
    invoke-interface {v3}, Ldef/amm$b;->Sb()Z

    move-result v4

    if-nez v4, :cond_0

    .line 107
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 110
    :cond_1
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method isEmpty()Z
    .locals 1

    .line 48
    iget-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    return v0
.end method

.method size()I
    .locals 1

    .line 52
    iget-object v0, p0, Ldef/amw;->bvH:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method
