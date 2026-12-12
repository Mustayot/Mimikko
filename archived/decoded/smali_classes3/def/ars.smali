.class public Ldef/ars;
.super Ljava/lang/Object;
.source "LastLocationInfo.java"


# annotations
.annotation runtime Ldef/apo;
    a = "c"
.end annotation


# instance fields
.field private a:Ljava/lang/String;
    .annotation runtime Ldef/app;
        a = "a2"
        b = 0x6
    .end annotation
.end field

.field private b:J
    .annotation runtime Ldef/app;
        a = "a3"
        b = 0x5
    .end annotation
.end field

.field private bEX:Lcom/amap/api/location/AMapLocation;

.field private c:Ljava/lang/String;
    .annotation runtime Ldef/app;
        a = "a4"
        b = 0x6
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final Wv()Lcom/amap/api/location/AMapLocation;
    .locals 1

    iget-object v0, p0, Ldef/ars;->bEX:Lcom/amap/api/location/AMapLocation;

    return-object v0
.end method

.method public final a(J)V
    .locals 0

    iput-wide p1, p0, Ldef/ars;->b:J

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ldef/ars;->c:Ljava/lang/String;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Ldef/ars;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final b(Lcom/amap/api/location/AMapLocation;)V
    .locals 0

    iput-object p1, p0, Ldef/ars;->bEX:Lcom/amap/api/location/AMapLocation;

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ldef/ars;->a:Ljava/lang/String;

    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Ldef/ars;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final d()J
    .locals 2

    iget-wide v0, p0, Ldef/ars;->b:J

    return-wide v0
.end method
