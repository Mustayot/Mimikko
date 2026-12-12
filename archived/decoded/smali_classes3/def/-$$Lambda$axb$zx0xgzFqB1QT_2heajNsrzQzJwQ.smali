.class public final synthetic Ldef/-$$Lambda$axb$zx0xgzFqB1QT_2heajNsrzQzJwQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/ij;


# instance fields
.field private final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$axb$zx0xgzFqB1QT_2heajNsrzQzJwQ;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$axb$zx0xgzFqB1QT_2heajNsrzQzJwQ;->f$0:Ljava/util/List;

    check-cast p1, Landroid/net/wifi/ScanResult;

    invoke-static {v0, p1}, Ldef/axb;->lambda$zx0xgzFqB1QT_2heajNsrzQzJwQ(Ljava/util/List;Landroid/net/wifi/ScanResult;)V

    return-void
.end method
