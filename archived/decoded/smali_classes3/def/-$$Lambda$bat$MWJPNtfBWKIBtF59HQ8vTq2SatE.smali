.class public final synthetic Ldef/-$$Lambda$bat$MWJPNtfBWKIBtF59HQ8vTq2SatE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Ldef/bat;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/note/model/db/b;


# direct methods
.method public synthetic constructor <init>(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$MWJPNtfBWKIBtF59HQ8vTq2SatE;->f$0:Ldef/bat;

    iput-object p2, p0, Ldef/-$$Lambda$bat$MWJPNtfBWKIBtF59HQ8vTq2SatE;->f$1:Lcom/mimikko/mimikkoui/note/model/db/b;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bat$MWJPNtfBWKIBtF59HQ8vTq2SatE;->f$0:Ldef/bat;

    iget-object v1, p0, Ldef/-$$Lambda$bat$MWJPNtfBWKIBtF59HQ8vTq2SatE;->f$1:Lcom/mimikko/mimikkoui/note/model/db/b;

    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-static {v0, v1, p1}, Ldef/bat;->lambda$MWJPNtfBWKIBtF59HQ8vTq2SatE(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/b;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V

    return-void
.end method
