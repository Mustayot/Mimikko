.class public Ldef/bux;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bux$a;
    }
.end annotation


# static fields
.field static a:I


# instance fields
.field b:Z

.field c:Z

.field d:Ldef/bus;

.field e:Ljava/util/ArrayList;

.field f:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/bux;->b:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Ldef/bux;->c:Z

    const/4 v1, 0x0

    iput-object v1, p0, Ldef/bux;->d:Ldef/bus;

    iput-object v1, p0, Ldef/bux;->e:Ljava/util/ArrayList;

    iput-object v1, p0, Ldef/bux;->f:Ljava/util/ArrayList;

    sget v1, Ldef/bux;->a:I

    add-int/2addr v1, v0

    sput v1, Ldef/bux;->a:I

    return-void
.end method


# virtual methods
.method public addBaseData(Ldef/buc;)V
    .locals 1

    iget-object v0, p0, Ldef/bux;->e:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bux;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "baseDataList not initialized@addBaseData"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addDrawData(Ldef/buk;)V
    .locals 1

    iget-object v0, p0, Ldef/bux;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bux;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "drawDataList not initialized@addDrawData"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getBaseData()Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Ldef/bux;->e:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getDrawData()Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Ldef/bux;->f:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getPartsDataID()Ldef/bus;
    .locals 1

    iget-object v0, p0, Ldef/bux;->d:Ldef/bus;

    return-object v0
.end method

.method public getPartsID()Ldef/bus;
    .locals 1

    iget-object v0, p0, Ldef/bux;->d:Ldef/bus;

    return-object v0
.end method

.method public init(Ljp/live2d/b;)Ldef/bux$a;
    .locals 1

    new-instance p1, Ldef/bux$a;

    invoke-direct {p1, p0, p0}, Ldef/bux$a;-><init>(Ldef/bux;Ldef/bux;)V

    invoke-virtual {p0}, Ldef/bux;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Ldef/bux$a;->bA(F)V

    return-object p1
.end method

.method public initDirect()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bux;->e:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bux;->f:Ljava/util/ArrayList;

    return-void
.end method

.method public isLocked()Z
    .locals 1

    iget-boolean v0, p0, Ldef/bux;->c:Z

    return v0
.end method

.method public isVisible()Z
    .locals 1

    iget-boolean v0, p0, Ldef/bux;->b:Z

    return v0
.end method

.method public readV2(Ldef/but;)V
    .locals 1

    invoke-virtual {p1}, Ldef/but;->Wx()Z

    move-result v0

    iput-boolean v0, p0, Ldef/bux;->c:Z

    invoke-virtual {p1}, Ldef/but;->Wx()Z

    move-result v0

    iput-boolean v0, p0, Ldef/bux;->b:Z

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bus;

    iput-object v0, p0, Ldef/bux;->d:Ldef/bus;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Ldef/bux;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Ldef/bux;->f:Ljava/util/ArrayList;

    return-void
.end method

.method public setBaseData(Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Ldef/bux;->e:Ljava/util/ArrayList;

    return-void
.end method

.method public setDrawData(Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Ldef/bux;->f:Ljava/util/ArrayList;

    return-void
.end method

.method public setLocked(Z)V
    .locals 0

    iput-boolean p1, p0, Ldef/bux;->c:Z

    return-void
.end method

.method public setPartsDataID(Ldef/bus;)V
    .locals 0

    iput-object p1, p0, Ldef/bux;->d:Ldef/bus;

    return-void
.end method

.method public setPartsID(Ldef/bus;)V
    .locals 0

    iput-object p1, p0, Ldef/bux;->d:Ldef/bus;

    return-void
.end method

.method public setVisible(Z)V
    .locals 0

    iput-boolean p1, p0, Ldef/bux;->b:Z

    return-void
.end method
