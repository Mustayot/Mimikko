.class final Ldef/ara$1;
.super Ljava/lang/Object;
.source "StatisticsManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ara;->a(Ldef/aqz;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field private synthetic a:Landroid/content/Context;

.field private synthetic bDt:Ldef/aqz;


# direct methods
.method constructor <init>(Landroid/content/Context;Ldef/aqz;)V
    .locals 0

    iput-object p1, p0, Ldef/ara$1;->a:Landroid/content/Context;

    iput-object p2, p0, Ldef/ara$1;->bDt:Ldef/aqz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Ldef/ara$1;->a:Landroid/content/Context;

    sget-object v1, Ldef/atc;->a:Ljava/lang/String;

    iget-object v2, p0, Ldef/ara$1;->bDt:Ldef/aqz;

    invoke-virtual {v2}, Ldef/aqz;->a()[B

    move-result-object v2

    const v3, 0x19000

    invoke-static {v0, v1, v3, v2}, Ldef/arb;->a(Landroid/content/Context;Ljava/lang/String;I[B)V

    return-void
.end method
