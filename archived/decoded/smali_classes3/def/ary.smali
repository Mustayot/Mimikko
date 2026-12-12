.class public final Ldef/ary;
.super Ljava/lang/Object;
.source "Req.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation


# instance fields
.field public A:Ljava/lang/String;

.field public B:Ljava/lang/String;

.field public E:Ljava/lang/String;

.field public F:Ljava/lang/String;

.field private G:Ljava/lang/String;

.field private H:Ljava/lang/String;

.field private I:Ljava/lang/String;

.field private J:Ljava/lang/String;

.field private M:I

.field public a:S

.field public b:Ljava/lang/String;

.field public bFc:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field public bFd:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/arc$a;",
            ">;"
        }
    .end annotation
.end field

.field private bFe:[B

.field private bFf:[B

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;

.field public m:Ljava/lang/String;

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;

.field public p:Ljava/lang/String;

.field public q:Ljava/lang/String;

.field public r:Ljava/lang/String;

.field public s:Ljava/lang/String;

.field public t:Ljava/lang/String;

.field public u:Ljava/lang/String;

.field public v:Ljava/lang/String;

.field public w:I

.field public x:Ljava/lang/String;

.field public y:Ljava/lang/String;

.field public z:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/ark;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "1"

    iput-object v0, p0, Ldef/ary;->G:Ljava/lang/String;

    const/4 v0, 0x0

    iput-short v0, p0, Ldef/ary;->a:S

    const/4 v1, 0x0

    iput-object v1, p0, Ldef/ary;->b:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->c:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->H:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->d:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->e:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->f:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->g:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->h:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->i:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->j:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->k:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->l:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->m:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->n:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->o:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->I:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->p:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->q:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->r:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->s:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->t:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->u:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->v:Ljava/lang/String;

    iput v0, p0, Ldef/ary;->w:I

    iput-object v1, p0, Ldef/ary;->x:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->y:Ljava/lang/String;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ldef/ary;->z:Ljava/util/ArrayList;

    iput-object v1, p0, Ldef/ary;->A:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->B:Ljava/lang/String;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ldef/ary;->bFc:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ldef/ary;->bFd:Ljava/util/ArrayList;

    iput-object v1, p0, Ldef/ary;->E:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->J:Ljava/lang/String;

    iput-object v1, p0, Ldef/ary;->bFe:[B

    iput-object v1, p0, Ldef/ary;->bFf:[B

    iput v0, p0, Ldef/ary;->M:I

    iput-object v1, p0, Ldef/ary;->F:Ljava/lang/String;

    return-void
.end method

.method private a(Ljava/lang/String;)[B
    .locals 6

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    new-array v2, v1, [B

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    array-length v4, v0

    if-eq v4, v1, :cond_1

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_3

    :cond_0
    :goto_0
    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    :goto_1
    array-length v4, v0

    if-ge v1, v4, :cond_1

    const-string v4, "0"

    aput-object v4, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_2
    array-length v4, v0

    if-ge v1, v4, :cond_3

    aget-object v4, v0, v1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-le v4, v5, :cond_2

    aget-object v4, v0, v1

    invoke-virtual {v4, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    :cond_2
    aget-object v4, v0, v1

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v2, v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :goto_3
    const-string v1, "Req"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getMacBa "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "00:00:00:00:00:00"

    invoke-direct {p0, p1}, Ldef/ary;->a(Ljava/lang/String;)[B

    move-result-object v2

    :cond_3
    return-object v2
.end method

.method private b(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Ldef/ary;->x:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "0"

    return-object p1

    :cond_0
    iget-object v0, p0, Ldef/ary;->x:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Ldef/ary;->x:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "</"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Ldef/ary;->x:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private o(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Ldef/ary;->y:Ljava/lang/String;

    const-string v1, "\\*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object p2, v0, p2

    const-string v0, ","

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    const-string v0, "lac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    aget-object p1, p2, p1

    return-object p1

    :cond_0
    const-string v0, "cellid"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    aget-object p1, p2, p1

    return-object p1

    :cond_1
    const-string v0, "signal"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x2

    aget-object p1, p2, p1

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public final a()[B
    .locals 19

    move-object/from16 v1, p0

    iget-object v0, v1, Ldef/ary;->G:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->G:Ljava/lang/String;

    :cond_0
    iget-object v0, v1, Ldef/ary;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->b:Ljava/lang/String;

    :cond_1
    iget-object v0, v1, Ldef/ary;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->c:Ljava/lang/String;

    :cond_2
    iget-object v0, v1, Ldef/ary;->H:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->H:Ljava/lang/String;

    :cond_3
    iget-object v0, v1, Ldef/ary;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->d:Ljava/lang/String;

    :cond_4
    iget-object v0, v1, Ldef/ary;->e:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->e:Ljava/lang/String;

    :cond_5
    iget-object v0, v1, Ldef/ary;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->f:Ljava/lang/String;

    :cond_6
    iget-object v0, v1, Ldef/ary;->g:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->g:Ljava/lang/String;

    :cond_7
    iget-object v0, v1, Ldef/ary;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    :goto_0
    const-string v0, "0"

    iput-object v0, v1, Ldef/ary;->h:Ljava/lang/String;

    goto :goto_1

    :cond_8
    iget-object v0, v1, Ldef/ary;->h:Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, v1, Ldef/ary;->h:Ljava/lang/String;

    const-string v2, "2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_0

    :cond_9
    :goto_1
    iget-object v0, v1, Ldef/ary;->i:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    :goto_2
    const-string v0, "0"

    iput-object v0, v1, Ldef/ary;->i:Ljava/lang/String;

    goto :goto_3

    :cond_a
    iget-object v0, v1, Ldef/ary;->i:Ljava/lang/String;

    const-string v2, "0"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, v1, Ldef/ary;->i:Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_2

    :cond_b
    :goto_3
    iget-object v0, v1, Ldef/ary;->j:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->j:Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Ldef/ary;->k:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->k:Ljava/lang/String;

    :cond_d
    iget-object v0, v1, Ldef/ary;->l:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->l:Ljava/lang/String;

    :cond_e
    iget-object v0, v1, Ldef/ary;->m:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->m:Ljava/lang/String;

    :cond_f
    iget-object v0, v1, Ldef/ary;->n:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->n:Ljava/lang/String;

    :cond_10
    iget-object v0, v1, Ldef/ary;->o:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->o:Ljava/lang/String;

    :cond_11
    iget-object v0, v1, Ldef/ary;->I:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->I:Ljava/lang/String;

    :cond_12
    iget-object v0, v1, Ldef/ary;->p:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->p:Ljava/lang/String;

    :cond_13
    iget-object v0, v1, Ldef/ary;->q:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->q:Ljava/lang/String;

    :cond_14
    iget-object v0, v1, Ldef/ary;->r:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->r:Ljava/lang/String;

    :cond_15
    iget-object v0, v1, Ldef/ary;->s:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->s:Ljava/lang/String;

    :cond_16
    iget-object v0, v1, Ldef/ary;->t:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->t:Ljava/lang/String;

    :cond_17
    iget-object v0, v1, Ldef/ary;->u:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->u:Ljava/lang/String;

    :cond_18
    iget-object v0, v1, Ldef/ary;->v:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    :goto_4
    const-string v0, "0"

    iput-object v0, v1, Ldef/ary;->v:Ljava/lang/String;

    goto :goto_5

    :cond_19
    iget-object v0, v1, Ldef/ary;->v:Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, v1, Ldef/ary;->v:Ljava/lang/String;

    const-string v2, "2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_4

    :cond_1a
    :goto_5
    iget v0, v1, Ldef/ary;->w:I

    const/16 v2, 0xf

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v0, :cond_1c

    if-le v0, v2, :cond_1b

    goto :goto_6

    :cond_1b
    const/4 v0, 0x1

    goto :goto_7

    :cond_1c
    :goto_6
    const/4 v0, 0x0

    :goto_7
    if-nez v0, :cond_1d

    iput v4, v1, Ldef/ary;->w:I

    :cond_1d
    iget-object v0, v1, Ldef/ary;->x:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->x:Ljava/lang/String;

    :cond_1e
    iget-object v0, v1, Ldef/ary;->y:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->y:Ljava/lang/String;

    :cond_1f
    iget-object v0, v1, Ldef/ary;->B:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_20

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->B:Ljava/lang/String;

    :cond_20
    iget-object v0, v1, Ldef/ary;->E:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->E:Ljava/lang/String;

    :cond_21
    iget-object v0, v1, Ldef/ary;->J:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->J:Ljava/lang/String;

    :cond_22
    iget-object v0, v1, Ldef/ary;->F:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_23

    const-string v0, ""

    iput-object v0, v1, Ldef/ary;->F:Ljava/lang/String;

    :cond_23
    iget-object v0, v1, Ldef/ary;->bFe:[B

    if-nez v0, :cond_24

    new-array v0, v4, [B

    iput-object v0, v1, Ldef/ary;->bFe:[B

    :cond_24
    const/4 v5, 0x2

    new-array v6, v5, [B

    const/4 v7, 0x4

    new-array v8, v7, [B

    iget-object v0, v1, Ldef/ary;->bFe:[B

    const/16 v9, 0x1000

    if-eqz v0, :cond_25

    iget-object v0, v1, Ldef/ary;->bFe:[B

    array-length v0, v0

    add-int/2addr v0, v3

    add-int/2addr v9, v0

    :cond_25
    iget-object v0, v1, Ldef/ary;->bFf:[B

    if-eqz v0, :cond_27

    iget v0, v1, Ldef/ary;->M:I

    if-le v9, v0, :cond_26

    goto :goto_8

    :cond_26
    iget-object v0, v1, Ldef/ary;->bFf:[B

    goto :goto_9

    :cond_27
    :goto_8
    new-array v0, v9, [B

    iput-object v0, v1, Ldef/ary;->bFf:[B

    iput v9, v1, Ldef/ary;->M:I

    :goto_9
    move-object v9, v0

    iget-object v0, v1, Ldef/ary;->G:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v0

    aput-byte v0, v9, v4

    iget-short v0, v1, Ldef/ary;->a:S

    const/4 v10, 0x0

    invoke-static {v0, v10}, Ldef/asf;->d(I[B)[B

    move-result-object v0

    array-length v11, v0

    invoke-static {v0, v4, v9, v3, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/lit8 v11, v0, 0x1

    :try_start_0
    iget-object v0, v1, Ldef/ary;->b:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    add-int/2addr v11, v0

    goto :goto_a

    :catch_0
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot2"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_a
    :try_start_1
    iget-object v0, v1, Ldef/ary;->c:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    add-int/2addr v11, v0

    goto :goto_b

    :catch_1
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot21"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_b
    :try_start_2
    iget-object v0, v1, Ldef/ary;->m:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    add-int/2addr v11, v0

    goto :goto_c

    :catch_2
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot22"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_c
    :try_start_3
    iget-object v0, v1, Ldef/ary;->H:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_3

    add-int/2addr v11, v0

    goto :goto_d

    :catch_3
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot23"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_d
    :try_start_4
    iget-object v0, v1, Ldef/ary;->d:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_4

    add-int/2addr v11, v0

    goto :goto_e

    :catch_4
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot24"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_e
    :try_start_5
    iget-object v0, v1, Ldef/ary;->e:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_5

    add-int/2addr v11, v0

    goto :goto_f

    :catch_5
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot25"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_f
    :try_start_6
    iget-object v0, v1, Ldef/ary;->r:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_6

    add-int/2addr v11, v0

    goto :goto_10

    :catch_6
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot26"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_10
    :try_start_7
    iget-object v0, v1, Ldef/ary;->f:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_7

    add-int/2addr v11, v0

    goto :goto_11

    :catch_7
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot27"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_11
    :try_start_8
    iget-object v0, v1, Ldef/ary;->n:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_8

    add-int/2addr v11, v0

    goto :goto_12

    :catch_8
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot28"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_12
    :try_start_9
    iget-object v0, v1, Ldef/ary;->o:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_9

    add-int/2addr v11, v0

    goto :goto_13

    :catch_9
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot29"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_13
    :try_start_a
    iget-object v0, v1, Ldef/ary;->q:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_28

    aput-byte v4, v9, v11

    goto :goto_14

    :cond_28
    iget-object v0, v1, Ldef/ary;->q:Ljava/lang/String;

    invoke-direct {v1, v0}, Ldef/ary;->a(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_a

    add-int/2addr v11, v0

    goto :goto_15

    :catch_a
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot219"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    :goto_14
    add-int/2addr v11, v3

    :goto_15
    :try_start_b
    iget-object v0, v1, Ldef/ary;->s:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_b

    add-int/2addr v11, v0

    goto :goto_16

    :catch_b
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot211"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_16
    :try_start_c
    iget-object v0, v1, Ldef/ary;->t:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_c

    add-int/2addr v11, v0

    goto :goto_17

    :catch_c
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot212"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_17
    :try_start_d
    iget-object v0, v1, Ldef/ary;->F:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_29

    aput-byte v4, v9, v11

    goto :goto_18

    :cond_29
    iget-object v0, v1, Ldef/ary;->F:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_d

    add-int/2addr v11, v0

    goto :goto_19

    :catch_d
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot212"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    :goto_18
    add-int/2addr v11, v3

    :goto_19
    :try_start_e
    iget-object v0, v1, Ldef/ary;->u:Ljava/lang/String;

    const-string v12, "GBK"

    invoke-virtual {v0, v12}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v12, v0

    int-to-byte v12, v12

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    array-length v12, v0

    invoke-static {v0, v4, v9, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_e

    add-int/2addr v11, v0

    goto :goto_1a

    :catch_e
    move-exception v0

    const-string v12, "Req"

    const-string v13, "buildV4Dot213"

    invoke-static {v0, v12, v13}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_1a
    iget-object v0, v1, Ldef/ary;->v:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v0

    aput-byte v0, v9, v11

    add-int/2addr v11, v3

    iget-object v0, v1, Ldef/ary;->h:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v0

    aput-byte v0, v9, v11

    add-int/2addr v11, v3

    iget v0, v1, Ldef/ary;->w:I

    const/4 v12, 0x3

    and-int/2addr v0, v12

    iget v13, v1, Ldef/ary;->w:I

    int-to-byte v13, v13

    aput-byte v13, v9, v11

    add-int/2addr v11, v3

    const/16 v13, -0x80

    const/16 v14, 0x7f

    if-ne v0, v3, :cond_30

    const-string v0, "mcc"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->c(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v15, v0

    invoke-static {v0, v4, v9, v11, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "mnc"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->c(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v15, v0

    invoke-static {v0, v4, v9, v11, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "lac"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->c(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v15, v0

    invoke-static {v0, v4, v9, v11, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "cellid"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->d(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v15, v0

    invoke-static {v0, v4, v9, v11, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "signal"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-le v0, v14, :cond_2a

    :goto_1b
    const/4 v0, 0x0

    goto :goto_1c

    :cond_2a
    if-ge v0, v13, :cond_2b

    goto :goto_1b

    :cond_2b
    :goto_1c
    int-to-byte v0, v0

    aput-byte v0, v9, v11

    add-int/2addr v11, v3

    invoke-static {v4, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v0

    array-length v15, v0

    invoke-static {v0, v4, v9, v11, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v11, v5

    iget-object v0, v1, Ldef/ary;->y:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2c

    aput-byte v4, v9, v11

    :goto_1d
    add-int/2addr v11, v3

    goto/16 :goto_23

    :cond_2c
    iget-object v0, v1, Ldef/ary;->y:Ljava/lang/String;

    const-string v15, "\\*"

    invoke-virtual {v0, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    int-to-byte v15, v0

    aput-byte v15, v9, v11

    add-int/2addr v11, v3

    move v15, v11

    const/4 v11, 0x0

    :goto_1e
    if-ge v11, v0, :cond_2f

    const-string v2, "lac"

    invoke-direct {v1, v2, v11}, Ldef/ary;->o(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v10}, Ldef/asf;->c(Ljava/lang/String;[B)[B

    move-result-object v2

    array-length v12, v2

    invoke-static {v2, v4, v9, v15, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v2, v2

    add-int/2addr v15, v2

    const-string v2, "cellid"

    invoke-direct {v1, v2, v11}, Ldef/ary;->o(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v10}, Ldef/asf;->d(Ljava/lang/String;[B)[B

    move-result-object v2

    array-length v12, v2

    invoke-static {v2, v4, v9, v15, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v2, v2

    add-int/2addr v15, v2

    const-string v2, "signal"

    invoke-direct {v1, v2, v11}, Ldef/ary;->o(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-le v2, v14, :cond_2d

    :goto_1f
    const/4 v2, 0x0

    goto :goto_20

    :cond_2d
    if-ge v2, v13, :cond_2e

    goto :goto_1f

    :cond_2e
    :goto_20
    int-to-byte v2, v2

    aput-byte v2, v9, v15

    add-int/2addr v15, v3

    add-int/lit8 v11, v11, 0x1

    const/16 v2, 0xf

    const/4 v12, 0x3

    goto :goto_1e

    :cond_2f
    move v11, v15

    goto/16 :goto_23

    :cond_30
    if-ne v0, v5, :cond_33

    const-string v0, "mcc"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->c(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "sid"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->c(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "nid"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->c(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "bid"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->c(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "lon"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->d(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "lat"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Ldef/asf;->d(Ljava/lang/String;[B)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v11, v0

    const-string v0, "signal"

    invoke-direct {v1, v0}, Ldef/ary;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-le v0, v14, :cond_31

    :goto_21
    const/4 v0, 0x0

    goto :goto_22

    :cond_31
    if-ge v0, v13, :cond_32

    goto :goto_21

    :cond_32
    :goto_22
    int-to-byte v0, v0

    aput-byte v0, v9, v11

    add-int/2addr v11, v3

    invoke-static {v4, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v11, v5

    aput-byte v4, v9, v11

    goto/16 :goto_1d

    :cond_33
    :goto_23
    iget-object v0, v1, Ldef/ary;->A:Ljava/lang/String;

    if-eqz v0, :cond_34

    iget v2, v1, Ldef/ary;->w:I

    const/16 v12, 0x8

    and-int/2addr v2, v12

    if-ne v2, v12, :cond_34

    :try_start_f
    const-string v2, "GBK"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v2, v0

    const/16 v12, 0x3c

    invoke-static {v2, v12}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-byte v12, v2

    aput-byte v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    invoke-static {v0, v4, v9, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_f

    add-int/2addr v11, v2

    goto :goto_24

    :catch_f
    :cond_34
    aput-byte v4, v9, v11

    add-int/2addr v11, v3

    :goto_24
    iget-object v0, v1, Ldef/ary;->z:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget v12, v1, Ldef/ary;->w:I

    and-int/2addr v12, v7

    if-ne v12, v7, :cond_40

    if-lez v2, :cond_40

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ldef/ark;

    iget-boolean v12, v12, Ldef/ark;->o:Z

    if-nez v12, :cond_35

    add-int/lit8 v2, v2, -0x1

    :cond_35
    int-to-byte v12, v2

    aput-byte v12, v9, v11

    add-int/2addr v11, v3

    move v12, v11

    const/4 v11, 0x0

    :goto_25
    if-ge v11, v2, :cond_3f

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ldef/ark;

    iget-boolean v10, v15, Ldef/ark;->o:Z

    if-eqz v10, :cond_3e

    iget v10, v15, Ldef/ark;->k:I

    const/16 v18, 0x63

    if-eq v10, v3, :cond_3a

    iget v10, v15, Ldef/ark;->k:I

    const/4 v3, 0x3

    if-eq v10, v3, :cond_3a

    iget v10, v15, Ldef/ark;->k:I

    if-ne v10, v7, :cond_36

    goto/16 :goto_28

    :cond_36
    iget v10, v15, Ldef/ark;->k:I

    if-ne v10, v5, :cond_3e

    iget v10, v15, Ldef/ark;->k:I

    int-to-byte v10, v10

    iget-boolean v3, v15, Ldef/ark;->n:Z

    if-eqz v3, :cond_37

    or-int/lit8 v3, v10, 0x8

    int-to-byte v10, v3

    :cond_37
    aput-byte v10, v9, v12

    add-int/lit8 v12, v12, 0x1

    iget v3, v15, Ldef/ark;->a:I

    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->g:I

    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->h:I

    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->i:I

    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->f:I

    invoke-static {v3, v8}, Ldef/asf;->e(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->e:I

    invoke-static {v3, v8}, Ldef/asf;->e(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->j:I

    if-le v3, v14, :cond_38

    :goto_26
    const/16 v3, 0x63

    goto :goto_27

    :cond_38
    if-ge v3, v13, :cond_39

    goto :goto_26

    :cond_39
    :goto_27
    int-to-byte v3, v3

    aput-byte v3, v9, v12

    const/4 v3, 0x1

    add-int/2addr v12, v3

    iget-short v3, v15, Ldef/ark;->l:S

    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    goto :goto_2b

    :cond_3a
    :goto_28
    iget v3, v15, Ldef/ark;->k:I

    int-to-byte v3, v3

    iget-boolean v10, v15, Ldef/ark;->n:Z

    if-eqz v10, :cond_3b

    or-int/lit8 v3, v3, 0x8

    int-to-byte v3, v3

    :cond_3b
    aput-byte v3, v9, v12

    add-int/lit8 v12, v12, 0x1

    iget v3, v15, Ldef/ark;->a:I

    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->b:I

    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->c:I

    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->d:I

    invoke-static {v3, v8}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    add-int/2addr v12, v3

    iget v3, v15, Ldef/ark;->j:I

    if-le v3, v14, :cond_3c

    :goto_29
    const/16 v3, 0x63

    goto :goto_2a

    :cond_3c
    if-ge v3, v13, :cond_3d

    goto :goto_29

    :cond_3d
    :goto_2a
    int-to-byte v3, v3

    aput-byte v3, v9, v12

    const/4 v3, 0x1

    add-int/2addr v12, v3

    iget-short v3, v15, Ldef/ark;->l:S

    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v3

    array-length v10, v3

    invoke-static {v3, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v3, v3

    :goto_2b
    add-int/2addr v12, v3

    :cond_3e
    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x1

    const/4 v10, 0x0

    goto/16 :goto_25

    :cond_3f
    const/4 v2, 0x1

    goto :goto_2c

    :cond_40
    aput-byte v4, v9, v11

    const/4 v2, 0x1

    add-int/lit8 v12, v11, 0x1

    :goto_2c
    iget-object v0, v1, Ldef/ary;->B:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_41

    aput-byte v4, v9, v12

    :goto_2d
    add-int/2addr v12, v2

    goto/16 :goto_31

    :cond_41
    aput-byte v2, v9, v12

    add-int/2addr v12, v2

    :try_start_10
    iget-object v0, v1, Ldef/ary;->B:Ljava/lang/String;

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v0, v2, v4

    invoke-direct {v1, v0}, Ldef/ary;->a(Ljava/lang/String;)[B

    move-result-object v0

    array-length v3, v0

    invoke-static {v0, v4, v9, v12, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_10} :catch_11

    add-int/2addr v12, v0

    :try_start_11
    aget-object v0, v2, v5

    const-string v3, "GBK"

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v3, v0

    int-to-byte v3, v3

    aput-byte v3, v9, v12

    add-int/lit8 v12, v12, 0x1

    array-length v3, v0

    invoke-static {v0, v4, v9, v12, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_11} :catch_10

    add-int/2addr v12, v0

    goto :goto_2e

    :catch_10
    move-exception v0

    :try_start_12
    const-string v3, "Req"

    const-string v8, "buildV4Dot214"

    invoke-static {v0, v3, v8}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    aput-byte v4, v9, v12

    add-int/lit8 v12, v12, 0x1

    :goto_2e
    const/4 v3, 0x1

    aget-object v0, v2, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-le v0, v14, :cond_42

    :goto_2f
    const/4 v0, 0x0

    goto :goto_30

    :cond_42
    if-ge v0, v13, :cond_43

    goto :goto_2f

    :cond_43
    :goto_30
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v0

    aput-byte v0, v9, v12
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_12} :catch_11

    const/4 v2, 0x1

    goto :goto_2d

    :catch_11
    move-exception v0

    const-string v2, "Req"

    const-string v3, "buildV4Dot216"

    invoke-static {v0, v2, v3}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "00:00:00:00:00:00"

    invoke-direct {v1, v0}, Ldef/ary;->a(Ljava/lang/String;)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v12, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v12, v0

    aput-byte v4, v9, v12

    const/4 v2, 0x1

    add-int/2addr v12, v2

    const-string v0, "0"

    invoke-static {v0}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v0

    aput-byte v0, v9, v12

    goto :goto_2d

    :goto_31
    iget-object v0, v1, Ldef/ary;->bFc:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/16 v8, 0xf

    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-nez v3, :cond_44

    aput-byte v4, v9, v12

    add-int/2addr v12, v2

    goto/16 :goto_37

    :cond_44
    int-to-byte v8, v3

    aput-byte v8, v9, v12

    add-int/2addr v12, v2

    invoke-static {}, Ldef/asf;->c()I

    move-result v2

    const/16 v8, 0x11

    if-lt v2, v8, :cond_45

    const/4 v2, 0x1

    goto :goto_32

    :cond_45
    const/4 v2, 0x0

    :goto_32
    const-wide/16 v10, 0x0

    if-eqz v2, :cond_46

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v10

    const-wide/16 v15, 0x3e8

    div-long/2addr v10, v15

    :cond_46
    const/4 v8, 0x0

    :goto_33
    if-ge v8, v3, :cond_4b

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/net/wifi/ScanResult;

    iget-object v7, v15, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-direct {v1, v7}, Ldef/ary;->a(Ljava/lang/String;)[B

    move-result-object v7

    array-length v5, v7

    invoke-static {v7, v4, v9, v12, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v5, v7

    add-int/2addr v12, v5

    :try_start_13
    iget-object v5, v15, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    const-string v7, "GBK"

    invoke-virtual {v5, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    array-length v7, v5

    int-to-byte v7, v7

    aput-byte v7, v9, v12

    add-int/lit8 v12, v12, 0x1

    array-length v7, v5

    invoke-static {v5, v4, v9, v12, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v5, v5
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_12

    add-int/2addr v12, v5

    const/4 v5, 0x1

    goto :goto_34

    :catch_12
    aput-byte v4, v9, v12

    const/4 v5, 0x1

    add-int/2addr v12, v5

    :goto_34
    iget v7, v15, Landroid/net/wifi/ScanResult;->level:I

    if-le v7, v14, :cond_47

    :goto_35
    const/4 v7, 0x0

    goto :goto_36

    :cond_47
    if-ge v7, v13, :cond_48

    goto :goto_35

    :cond_48
    :goto_36
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v7

    aput-byte v7, v9, v12

    add-int/2addr v12, v5

    if-eqz v2, :cond_49

    iget-wide v13, v15, Landroid/net/wifi/ScanResult;->timestamp:J

    sub-long v13, v10, v13

    const-wide/32 v16, 0xf4240

    div-long v13, v13, v16

    const-wide/16 v16, 0x1

    add-long v13, v13, v16

    long-to-int v5, v13

    if-gez v5, :cond_4a

    :cond_49
    const/4 v5, 0x0

    :cond_4a
    invoke-static {v5, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v5

    array-length v7, v5

    invoke-static {v5, v4, v9, v12, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v5, v5

    add-int/2addr v12, v5

    iget v5, v15, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-static {v5, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v5

    array-length v7, v5

    invoke-static {v5, v4, v9, v12, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v5, v5

    add-int/2addr v12, v5

    add-int/lit8 v8, v8, 0x1

    const/4 v5, 0x2

    const/4 v7, 0x4

    const/16 v13, -0x80

    const/16 v14, 0x7f

    goto :goto_33

    :cond_4b
    iget-object v0, v1, Ldef/ary;->E:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v12, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0

    add-int/2addr v12, v0

    :goto_37
    aput-byte v4, v9, v12

    const/4 v2, 0x1

    add-int/2addr v12, v2

    :try_start_14
    iget-object v0, v1, Ldef/ary;->J:Ljava/lang/String;

    const-string v2, "GBK"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v10

    array-length v0, v10

    const/16 v2, 0x7f

    if-le v0, v2, :cond_4c

    const/4 v10, 0x0

    :cond_4c
    if-nez v10, :cond_4d

    aput-byte v4, v9, v12

    const/4 v2, 0x1

    goto :goto_38

    :cond_4d
    array-length v0, v10

    int-to-byte v0, v0

    aput-byte v0, v9, v12

    add-int/lit8 v12, v12, 0x1

    array-length v0, v10

    invoke-static {v10, v4, v9, v12, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v10
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_14} :catch_13

    add-int/2addr v12, v0

    goto :goto_39

    :catch_13
    aput-byte v4, v9, v12

    const/4 v2, 0x1

    :goto_38
    add-int/2addr v12, v2

    :goto_39
    const/4 v2, 0x2

    new-array v0, v2, [B

    fill-array-data v0, :array_0

    :try_start_15
    sget-object v2, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->d:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4e

    sget-object v0, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v0, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v0

    :cond_4e
    const/4 v3, 0x2

    invoke-static {v0, v4, v9, v12, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_15} :catch_15

    add-int/2addr v12, v3

    if-nez v2, :cond_4f

    :try_start_16
    sget-object v0, Lcom/autonavi/aps/amapapi/model/AMapLocationServer;->d:Ljava/lang/String;

    const-string v2, "GBK"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v2, v0

    invoke-static {v0, v4, v9, v12, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v0
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_16} :catch_14

    add-int/2addr v12, v0

    :catch_14
    :cond_4f
    const/4 v2, 0x2

    goto :goto_3a

    :catch_15
    const/4 v2, 0x2

    add-int/2addr v12, v2

    :goto_3a
    iget-object v0, v1, Ldef/ary;->bFd:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/high16 v5, 0x10000

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    new-array v5, v2, [B

    fill-array-data v5, :array_1

    if-nez v3, :cond_50

    :try_start_17
    invoke-static {v4, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v0

    invoke-static {v0, v4, v9, v12, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_17} :catch_16

    :catch_16
    add-int/2addr v12, v2

    goto/16 :goto_40

    :cond_50
    :try_start_18
    invoke-static {v3, v6}, Ldef/asf;->d(I[B)[B

    move-result-object v5

    invoke-static {v5, v4, v9, v12, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_18} :catch_17

    :catch_17
    add-int/2addr v12, v2

    const/4 v2, 0x0

    :goto_3b
    if-ge v2, v3, :cond_54

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/arc$a;

    :try_start_19
    iget-object v6, v5, Ldef/arc$a;->b:[B

    array-length v7, v6

    invoke-static {v6, v4, v9, v12, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v6, v6
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_19} :catch_18

    add-int/2addr v12, v6

    goto :goto_3c

    :catch_18
    add-int/lit8 v12, v12, 0x6

    :goto_3c
    :try_start_1a
    iget-object v6, v5, Ldef/arc$a;->a:Ljava/lang/String;

    const-string v7, "GBK"

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    array-length v7, v6

    const/16 v8, 0x20

    if-le v7, v8, :cond_51

    goto :goto_3d

    :cond_51
    array-length v8, v6

    :goto_3d
    invoke-static {v6, v4, v9, v12, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_1a} :catch_19

    :catch_19
    add-int/lit8 v12, v12, 0x20

    const/4 v6, 0x4

    :try_start_1b
    new-array v7, v6, [B

    fill-array-data v7, :array_2

    iget-object v6, v5, Ldef/arc$a;->c:Ljava/lang/String;

    const-string v7, "GBK"

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    array-length v7, v6

    invoke-static {v6, v4, v9, v12, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_1b} :catch_1a

    :catch_1a
    add-int/lit8 v12, v12, 0x4

    const/4 v6, 0x4

    :try_start_1c
    new-array v7, v6, [B

    fill-array-data v7, :array_3

    iget-object v6, v5, Ldef/arc$a;->d:Ljava/lang/String;

    const-string v7, "GBK"

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    array-length v7, v6

    invoke-static {v6, v4, v9, v12, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_1c} :catch_1b

    :catch_1b
    add-int/lit8 v12, v12, 0x4

    :try_start_1d
    iget v6, v5, Ldef/arc$a;->f:I
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_1d} :catch_1c

    const/16 v7, 0x7f

    if-le v6, v7, :cond_52

    :try_start_1e
    iput v4, v5, Ldef/arc$a;->f:I

    const/16 v8, -0x80

    goto :goto_3e

    :cond_52
    iget v6, v5, Ldef/arc$a;->f:I
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_1e} :catch_1d

    const/16 v8, -0x80

    if-ge v6, v8, :cond_53

    :try_start_1f
    iput v4, v5, Ldef/arc$a;->f:I

    :cond_53
    :goto_3e
    iget v6, v5, Ldef/arc$a;->f:I

    int-to-byte v6, v6

    aput-byte v6, v9, v12
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_1f} :catch_1e

    goto :goto_3f

    :catch_1c
    const/16 v7, 0x7f

    :catch_1d
    const/16 v8, -0x80

    :catch_1e
    :goto_3f
    add-int/lit8 v12, v12, 0x1

    const/4 v6, 0x4

    :try_start_20
    new-array v10, v6, [B

    iget v5, v5, Ldef/arc$a;->e:I

    invoke-static {v5, v10}, Ldef/asf;->e(I[B)[B

    move-result-object v5

    array-length v6, v5

    invoke-static {v5, v4, v9, v12, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_20} :catch_1f

    :catch_1f
    add-int/lit8 v12, v12, 0x4

    const/4 v5, 0x4

    :try_start_21
    new-array v6, v5, [B

    invoke-static {v4, v6}, Ldef/asf;->e(I[B)[B

    move-result-object v6

    array-length v10, v6

    invoke-static {v6, v4, v9, v12, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_21} :catch_20

    :catch_20
    add-int/lit8 v12, v12, 0x4

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3b

    :cond_54
    :goto_40
    iget-object v0, v1, Ldef/ary;->bFe:[B

    if-eqz v0, :cond_55

    iget-object v0, v1, Ldef/ary;->bFe:[B

    array-length v0, v0

    goto :goto_41

    :cond_55
    const/4 v0, 0x0

    :goto_41
    const/4 v2, 0x0

    invoke-static {v0, v2}, Ldef/asf;->d(I[B)[B

    move-result-object v2

    array-length v3, v2

    invoke-static {v2, v4, v9, v12, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v2, v2

    add-int/2addr v12, v2

    if-lez v0, :cond_56

    iget-object v0, v1, Ldef/ary;->bFe:[B

    iget-object v2, v1, Ldef/ary;->bFe:[B

    array-length v2, v2

    invoke-static {v0, v4, v9, v12, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, v1, Ldef/ary;->bFe:[B

    array-length v0, v0

    add-int/2addr v12, v0

    :cond_56
    new-array v0, v12, [B

    invoke-static {v9, v4, v0, v4, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v2, Ljava/util/zip/CRC32;

    invoke-direct {v2}, Ljava/util/zip/CRC32;-><init>()V

    invoke-virtual {v2, v0}, Ljava/util/zip/CRC32;->update([B)V

    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Ldef/asf;->bU(J)[B

    move-result-object v2

    array-length v3, v2

    add-int/2addr v3, v12

    new-array v3, v3, [B

    invoke-static {v0, v4, v3, v4, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v2

    invoke-static {v2, v4, v3, v12, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_3
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method
