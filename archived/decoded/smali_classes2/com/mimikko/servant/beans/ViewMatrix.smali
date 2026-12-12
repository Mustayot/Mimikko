.class public Lcom/mimikko/servant/beans/ViewMatrix;
.super Ljava/lang/Object;
.source "ViewMatrix.java"


# instance fields
.field private tr:[F
    .annotation runtime Ldef/zt;
        value = "tr"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>([F)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/mimikko/servant/beans/ViewMatrix;->tr:[F

    return-void
.end method


# virtual methods
.method public getTr()[F
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mimikko/servant/beans/ViewMatrix;->tr:[F

    return-object v0
.end method

.method public setTr([F)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/mimikko/servant/beans/ViewMatrix;->tr:[F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ViewMatrix{tr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ViewMatrix;->tr:[F

    .line 33
    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
