.class public Ldef/btv;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# static fields
.field static d:I


# instance fields
.field a:Ldef/bus;

.field b:Ljava/util/ArrayList;

.field c:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/btv;->a:Ldef/bus;

    iput-object v0, p0, Ldef/btv;->b:Ljava/util/ArrayList;

    iput-object v0, p0, Ldef/btv;->c:Ljava/util/ArrayList;

    sget v0, Ldef/btv;->d:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldef/btv;->d:I

    return-void
.end method


# virtual methods
.method public a()Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Ldef/btv;->b:Ljava/util/ArrayList;

    return-object v0
.end method

.method public a(Ldef/bux;)V
    .locals 1

    iget-object v0, p0, Ldef/btv;->b:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ldef/bux;->setBaseData(Ljava/util/ArrayList;)V

    iget-object v0, p0, Ldef/btv;->c:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ldef/bux;->setDrawData(Ljava/util/ArrayList;)V

    const/4 p1, 0x0

    iput-object p1, p0, Ldef/btv;->b:Ljava/util/ArrayList;

    iput-object p1, p0, Ldef/btv;->c:Ljava/util/ArrayList;

    return-void
.end method

.method public b()Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Ldef/btv;->c:Ljava/util/ArrayList;

    return-object v0
.end method

.method public readV2(Ldef/but;)V
    .locals 1

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bus;

    iput-object v0, p0, Ldef/btv;->a:Ldef/bus;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Ldef/btv;->c:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Ldef/btv;->b:Ljava/util/ArrayList;

    return-void
.end method
