.class Ldef/amy$1;
.super Ljava/lang/Object;
.source "FileDownloadMessageStation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/amy;->a(Ldef/anj;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bvT:Ldef/anj;

.field final synthetic bvU:Ldef/amy;


# direct methods
.method constructor <init>(Ldef/amy;Ldef/anj;)V
    .locals 0

    .line 67
    iput-object p1, p0, Ldef/amy$1;->bvU:Ldef/amy;

    iput-object p2, p0, Ldef/amy$1;->bvT:Ldef/anj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 70
    iget-object v0, p0, Ldef/amy$1;->bvT:Ldef/anj;

    invoke-interface {v0}, Ldef/anj;->SH()V

    return-void
.end method
