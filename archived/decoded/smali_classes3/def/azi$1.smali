.class Ldef/azi$1;
.super Ljava/lang/Object;
.source "ServantViewProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/azi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ctG:Ldef/azi;


# direct methods
.method constructor <init>(Ldef/azi;)V
    .locals 0

    .line 51
    iput-object p1, p0, Ldef/azi$1;->ctG:Ldef/azi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 54
    iget-object v0, p0, Ldef/azi$1;->ctG:Ldef/azi;

    invoke-static {v0}, Ldef/azi;->a(Ldef/azi;)Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Ldef/azi$1;->ctG:Ldef/azi;

    invoke-static {v0}, Ldef/azi;->a(Ldef/azi;)Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    move-result-object v0

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;->onResume()V

    :cond_0
    return-void
.end method
