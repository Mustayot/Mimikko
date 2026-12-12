.class public final synthetic Ldef/-$$Lambda$bat$rYftpdh_qkkfqw0Qnmxy55gIACk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bat;

.field private final synthetic f$1:Ldef/bau;

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Ldef/bat;Ldef/bau;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$rYftpdh_qkkfqw0Qnmxy55gIACk;->f$0:Ldef/bat;

    iput-object p2, p0, Ldef/-$$Lambda$bat$rYftpdh_qkkfqw0Qnmxy55gIACk;->f$1:Ldef/bau;

    iput-boolean p3, p0, Ldef/-$$Lambda$bat$rYftpdh_qkkfqw0Qnmxy55gIACk;->f$2:Z

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Ldef/-$$Lambda$bat$rYftpdh_qkkfqw0Qnmxy55gIACk;->f$0:Ldef/bat;

    iget-object v1, p0, Ldef/-$$Lambda$bat$rYftpdh_qkkfqw0Qnmxy55gIACk;->f$1:Ldef/bau;

    iget-boolean v2, p0, Ldef/-$$Lambda$bat$rYftpdh_qkkfqw0Qnmxy55gIACk;->f$2:Z

    check-cast p1, Lcom/mimikko/mimikkoui/note/model/db/b;

    invoke-static {v0, v1, v2, p1}, Ldef/bat;->lambda$rYftpdh_qkkfqw0Qnmxy55gIACk(Ldef/bat;Ldef/bau;ZLcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
