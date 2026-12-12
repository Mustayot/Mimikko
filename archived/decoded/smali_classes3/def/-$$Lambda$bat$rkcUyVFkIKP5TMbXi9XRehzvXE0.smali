.class public final synthetic Ldef/-$$Lambda$bat$rkcUyVFkIKP5TMbXi9XRehzvXE0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bat;

.field private final synthetic f$1:Ldef/bau;


# direct methods
.method public synthetic constructor <init>(Ldef/bat;Ldef/bau;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$rkcUyVFkIKP5TMbXi9XRehzvXE0;->f$0:Ldef/bat;

    iput-object p2, p0, Ldef/-$$Lambda$bat$rkcUyVFkIKP5TMbXi9XRehzvXE0;->f$1:Ldef/bau;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bat$rkcUyVFkIKP5TMbXi9XRehzvXE0;->f$0:Ldef/bat;

    iget-object v1, p0, Ldef/-$$Lambda$bat$rkcUyVFkIKP5TMbXi9XRehzvXE0;->f$1:Ldef/bau;

    check-cast p1, Lcom/mimikko/mimikkoui/note/model/db/b;

    invoke-static {v0, v1, p1}, Ldef/bat;->lambda$rkcUyVFkIKP5TMbXi9XRehzvXE0(Ldef/bat;Ldef/bau;Lcom/mimikko/mimikkoui/note/model/db/b;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
