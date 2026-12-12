.class final Ldef/ash$2;
.super Ljava/lang/Object;
.source "AMapLocationManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ash;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private synthetic bFY:Ldef/ash;


# direct methods
.method constructor <init>(Ldef/ash;)V
    .locals 0

    iput-object p1, p0, Ldef/ash$2;->bFY:Ldef/ash;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p2, p0, Ldef/ash$2;->bFY:Ldef/ash;

    invoke-static {p2}, Ldef/ash;->b(Ldef/ash;)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method
