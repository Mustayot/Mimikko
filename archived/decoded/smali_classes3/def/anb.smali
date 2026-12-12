.class public Ldef/anb;
.super Ljava/lang/Object;
.source "FileDownloadQueueSet.java"


# instance fields
.field private bwb:Ldef/amx;

.field private bwc:Z

.field private bwd:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/amm$a;",
            ">;"
        }
    .end annotation
.end field

.field private bwe:Ljava/lang/Integer;

.field private bwf:Ljava/lang/Boolean;

.field private bwg:Ljava/lang/Boolean;

.field private bwh:Ljava/lang/Boolean;

.field private bwi:Ljava/lang/Integer;

.field private bwj:Ljava/lang/Integer;

.field private bwk:Ljava/lang/String;

.field private bwl:[Ldef/amm;

.field private tag:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ldef/amx;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 54
    iput-object p1, p0, Ldef/anb;->bwb:Ldef/amx;

    return-void

    .line 51
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "create FileDownloadQueueSet must with valid target!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public SN()V
    .locals 4

    .line 106
    iget-object v0, p0, Ldef/anb;->bwl:[Ldef/amm;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 107
    invoke-interface {v3}, Ldef/amm;->Rx()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 109
    :cond_0
    invoke-virtual {p0}, Ldef/anb;->start()V

    return-void
.end method

.method public SO()Ldef/anb;
    .locals 1

    const/4 v0, -0x1

    .line 223
    invoke-virtual {p0, v0}, Ldef/anb;->hX(I)Ldef/anb;

    return-object p0
.end method

.method public SP()Ldef/anb;
    .locals 1

    const/4 v0, 0x0

    .line 231
    invoke-virtual {p0, v0}, Ldef/anb;->hX(I)Ldef/anb;

    move-result-object v0

    return-object v0
.end method

.method public W(Ljava/util/List;)Ldef/anb;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/amm;",
            ">;)",
            "Ldef/anb;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Ldef/anb;->bwc:Z

    .line 73
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ldef/amm;

    iput-object v0, p0, Ldef/anb;->bwl:[Ldef/amm;

    .line 74
    iget-object v0, p0, Ldef/anb;->bwl:[Ldef/amm;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-object p0
.end method

.method public X(Ljava/util/List;)Ldef/anb;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/amm;",
            ">;)",
            "Ldef/anb;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 94
    iput-boolean v0, p0, Ldef/anb;->bwc:Z

    .line 95
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ldef/amm;

    iput-object v0, p0, Ldef/anb;->bwl:[Ldef/amm;

    .line 96
    iget-object v0, p0, Ldef/anb;->bwl:[Ldef/amm;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-object p0
.end method

.method public varargs a([Ldef/amm;)Ldef/anb;
    .locals 1

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Ldef/anb;->bwc:Z

    .line 62
    iput-object p1, p0, Ldef/anb;->bwl:[Ldef/amm;

    return-object p0
.end method

.method public ah(Ljava/lang/Object;)Ldef/anb;
    .locals 0

    .line 238
    iput-object p1, p0, Ldef/anb;->tag:Ljava/lang/Object;

    return-object p0
.end method

.method public varargs b([Ldef/amm;)Ldef/anb;
    .locals 1

    const/4 v0, 0x1

    .line 84
    iput-boolean v0, p0, Ldef/anb;->bwc:Z

    .line 85
    iput-object p1, p0, Ldef/anb;->bwl:[Ldef/amm;

    return-object p0
.end method

.method public cj(Z)Ldef/anb;
    .locals 0

    .line 191
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Ldef/anb;->bwf:Ljava/lang/Boolean;

    return-object p0
.end method

.method public ck(Z)Ldef/anb;
    .locals 0

    .line 199
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Ldef/anb;->bwg:Ljava/lang/Boolean;

    return-object p0
.end method

.method public cl(Z)Ldef/anb;
    .locals 0

    .line 259
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Ldef/anb;->bwh:Ljava/lang/Boolean;

    return-object p0
.end method

.method public d(Ldef/amm$a;)Ldef/anb;
    .locals 1

    .line 247
    iget-object v0, p0, Ldef/anb;->bwd:Ljava/util/List;

    if-nez v0, :cond_0

    .line 248
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/anb;->bwd:Ljava/util/List;

    .line 251
    :cond_0
    iget-object v0, p0, Ldef/anb;->bwd:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public ds(Ljava/lang/String;)Ldef/anb;
    .locals 0

    .line 175
    iput-object p1, p0, Ldef/anb;->bwk:Ljava/lang/String;

    return-object p0
.end method

.method public hW(I)Ldef/anb;
    .locals 0

    .line 183
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/anb;->bwe:Ljava/lang/Integer;

    return-object p0
.end method

.method public hX(I)Ldef/anb;
    .locals 0

    .line 207
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/anb;->bwi:Ljava/lang/Integer;

    return-object p0
.end method

.method public hY(I)Ldef/anb;
    .locals 0

    .line 215
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/anb;->bwj:Ljava/lang/Integer;

    return-object p0
.end method

.method public start()V
    .locals 6

    .line 121
    iget-object v0, p0, Ldef/anb;->bwl:[Ldef/amm;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_9

    aget-object v3, v0, v2

    .line 122
    iget-object v4, p0, Ldef/anb;->bwb:Ldef/amx;

    invoke-interface {v3, v4}, Ldef/amm;->a(Ldef/amx;)Ldef/amm;

    .line 124
    iget-object v4, p0, Ldef/anb;->bwe:Ljava/lang/Integer;

    if-eqz v4, :cond_0

    .line 125
    iget-object v4, p0, Ldef/anb;->bwe:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v3, v4}, Ldef/amm;->hL(I)Ldef/amm;

    .line 128
    :cond_0
    iget-object v4, p0, Ldef/anb;->bwf:Ljava/lang/Boolean;

    if-eqz v4, :cond_1

    .line 129
    iget-object v4, p0, Ldef/anb;->bwf:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-interface {v3, v4}, Ldef/amm;->ch(Z)Ldef/amm;

    .line 132
    :cond_1
    iget-object v4, p0, Ldef/anb;->bwg:Ljava/lang/Boolean;

    if-eqz v4, :cond_2

    .line 133
    iget-object v4, p0, Ldef/anb;->bwg:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-interface {v3, v4}, Ldef/amm;->cg(Z)Ldef/amm;

    .line 136
    :cond_2
    iget-object v4, p0, Ldef/anb;->bwi:Ljava/lang/Integer;

    if-eqz v4, :cond_3

    .line 137
    iget-object v4, p0, Ldef/anb;->bwi:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v3, v4}, Ldef/amm;->hJ(I)Ldef/amm;

    .line 140
    :cond_3
    iget-object v4, p0, Ldef/anb;->bwj:Ljava/lang/Integer;

    if-eqz v4, :cond_4

    .line 141
    iget-object v4, p0, Ldef/anb;->bwj:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v3, v4}, Ldef/amm;->hK(I)Ldef/amm;

    .line 144
    :cond_4
    iget-object v4, p0, Ldef/anb;->tag:Ljava/lang/Object;

    if-eqz v4, :cond_5

    .line 145
    iget-object v4, p0, Ldef/anb;->tag:Ljava/lang/Object;

    invoke-interface {v3, v4}, Ldef/amm;->ag(Ljava/lang/Object;)Ldef/amm;

    .line 148
    :cond_5
    iget-object v4, p0, Ldef/anb;->bwd:Ljava/util/List;

    if-eqz v4, :cond_6

    .line 149
    iget-object v4, p0, Ldef/anb;->bwd:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/amm$a;

    .line 150
    invoke-interface {v3, v5}, Ldef/amm;->b(Ldef/amm$a;)Ldef/amm;

    goto :goto_1

    .line 154
    :cond_6
    iget-object v4, p0, Ldef/anb;->bwk:Ljava/lang/String;

    if-eqz v4, :cond_7

    .line 155
    iget-object v4, p0, Ldef/anb;->bwk:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-interface {v3, v4, v5}, Ldef/amm;->e(Ljava/lang/String;Z)Ldef/amm;

    .line 158
    :cond_7
    iget-object v4, p0, Ldef/anb;->bwh:Ljava/lang/Boolean;

    if-eqz v4, :cond_8

    .line 159
    iget-object v4, p0, Ldef/anb;->bwh:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-interface {v3, v4}, Ldef/amm;->ci(Z)Ldef/amm;

    .line 162
    :cond_8
    invoke-interface {v3}, Ldef/amm;->Rw()Ldef/amm$c;

    move-result-object v3

    invoke-interface {v3}, Ldef/amm$c;->Sk()I

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 165
    :cond_9
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    iget-object v1, p0, Ldef/anb;->bwb:Ldef/amx;

    iget-boolean v2, p0, Ldef/anb;->bwc:Z

    invoke-virtual {v0, v1, v2}, Ldef/anh;->a(Ldef/amx;Z)Z

    return-void
.end method
