.class public final synthetic Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$4RNkNzLmbkas2VR1nIorFVypqFY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/beans/ServantFileAction;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$4RNkNzLmbkas2VR1nIorFVypqFY;->f$0:Lcom/mimikko/servant/beans/ServantFileAction;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/mimikko/servant/receivers/-$$Lambda$ServantFileReceiver$4RNkNzLmbkas2VR1nIorFVypqFY;->f$0:Lcom/mimikko/servant/beans/ServantFileAction;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->lambda$4RNkNzLmbkas2VR1nIorFVypqFY(Lcom/mimikko/servant/beans/ServantFileAction;Ljava/lang/Throwable;)V

    return-void
.end method
