.class public final synthetic Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$3ZylqmxpDPglytoY08wxfEF5nw0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/receivers/ServantFileReceiver;

.field private final synthetic f$1:Lcom/mimikko/servant/beans/ServantFileAction;

.field private final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/receivers/ServantFileReceiver;Lcom/mimikko/servant/beans/ServantFileAction;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$3ZylqmxpDPglytoY08wxfEF5nw0;->f$0:Lcom/mimikko/servant/receivers/ServantFileReceiver;

    iput-object p2, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$3ZylqmxpDPglytoY08wxfEF5nw0;->f$1:Lcom/mimikko/servant/beans/ServantFileAction;

    iput-object p3, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$3ZylqmxpDPglytoY08wxfEF5nw0;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$3ZylqmxpDPglytoY08wxfEF5nw0;->f$0:Lcom/mimikko/servant/receivers/ServantFileReceiver;

    iget-object v1, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$3ZylqmxpDPglytoY08wxfEF5nw0;->f$1:Lcom/mimikko/servant/beans/ServantFileAction;

    iget-object v2, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$3ZylqmxpDPglytoY08wxfEF5nw0;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->lambda$3ZylqmxpDPglytoY08wxfEF5nw0(Lcom/mimikko/servant/receivers/ServantFileReceiver;Lcom/mimikko/servant/beans/ServantFileAction;Landroid/content/Context;)V

    return-void
.end method
