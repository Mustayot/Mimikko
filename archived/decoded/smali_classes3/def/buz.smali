.class public Ldef/buz;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# instance fields
.field a:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/buz;->a:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public addParamDefFloat_TestImpl(Ldef/buy;)V
    .locals 1

    iget-object v0, p0, Ldef/buz;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getParamDefFloatList()Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Ldef/buz;->a:Ljava/util/ArrayList;

    return-object v0
.end method

.method public initDirect()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/buz;->a:Ljava/util/ArrayList;

    return-void
.end method

.method public readV2(Ldef/but;)V
    .locals 0

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Ldef/buz;->a:Ljava/util/ArrayList;

    return-void
.end method
