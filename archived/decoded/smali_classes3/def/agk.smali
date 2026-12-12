.class public Ldef/agk;
.super Ljava/lang/Object;
.source "ScalingList.java"


# instance fields
.field public bnm:[I

.field public bnn:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/agp;I)Ldef/agk;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    new-instance v0, Ldef/agk;

    invoke-direct {v0}, Ldef/agk;-><init>()V

    .line 61
    new-array v1, p1, [I

    iput-object v1, v0, Ldef/agk;->bnm:[I

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/4 v2, 0x0

    const/16 v3, 0x8

    const/16 v4, 0x8

    :goto_0
    if-lt v2, p1, :cond_0

    return-object v0

    :cond_0
    if-eqz v3, :cond_2

    const-string v3, "deltaScale"

    .line 66
    invoke-virtual {p0, v3}, Ldef/agp;->dd(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v3, v4

    add-int/lit16 v3, v3, 0x100

    .line 67
    rem-int/lit16 v3, v3, 0x100

    if-nez v2, :cond_1

    if-nez v3, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    .line 68
    :goto_1
    iput-boolean v5, v0, Ldef/agk;->bnn:Z

    .line 70
    :cond_2
    iget-object v5, v0, Ldef/agk;->bnm:[I

    if-nez v3, :cond_3

    goto :goto_2

    :cond_3
    move v4, v3

    :goto_2
    aput v4, v5, v2

    .line 71
    iget-object v4, v0, Ldef/agk;->bnm:[I

    aget v4, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method


# virtual methods
.method public a(Ldef/agr;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    iget-boolean v0, p0, Ldef/agk;->bnn:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "SPS: "

    .line 42
    invoke-virtual {p1, v1, v0}, Ldef/agr;->l(ILjava/lang/String;)V

    return-void

    :cond_0
    const/16 v0, 0x8

    .line 48
    :goto_0
    iget-object v2, p0, Ldef/agk;->bnm:[I

    array-length v2, v2

    if-lt v1, v2, :cond_1

    return-void

    .line 50
    :cond_1
    iget-object v2, p0, Ldef/agk;->bnm:[I

    aget v2, v2, v1

    sub-int/2addr v2, v0

    add-int/lit16 v2, v2, -0x100

    const-string v0, "SPS: "

    .line 51
    invoke-virtual {p1, v2, v0}, Ldef/agr;->l(ILjava/lang/String;)V

    .line 53
    iget-object v0, p0, Ldef/agk;->bnm:[I

    aget v0, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScalingList{scalingList="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 79
    iget-object v1, p0, Ldef/agk;->bnm:[I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", useDefaultScalingMatrixFlag="

    .line 80
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/agk;->bnn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 81
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 78
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
