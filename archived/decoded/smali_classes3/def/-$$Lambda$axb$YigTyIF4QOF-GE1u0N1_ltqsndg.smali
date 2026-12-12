.class public final synthetic Ldef/-$$Lambda$axb$YigTyIF4QOF-GE1u0N1_ltqsndg;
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

    iput-object p1, p0, Ldef/-$$Lambda$axb$YigTyIF4QOF-GE1u0N1_ltqsndg;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$axb$YigTyIF4QOF-GE1u0N1_ltqsndg;->f$0:Ljava/util/List;

    check-cast p1, Landroid/net/wifi/WifiConfiguration;

    invoke-static {v0, p1}, Ldef/axb;->lambda$YigTyIF4QOF-GE1u0N1_ltqsndg(Ljava/util/List;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method
