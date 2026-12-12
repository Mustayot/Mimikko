.class public final synthetic Ldef/-$$Lambda$bat$h-ZA_HGj0fOnJskzLr413o8PscA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Ldef/bat;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;


# direct methods
.method public synthetic constructor <init>(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$h-ZA_HGj0fOnJskzLr413o8PscA;->f$0:Ldef/bat;

    iput-object p2, p0, Ldef/-$$Lambda$bat$h-ZA_HGj0fOnJskzLr413o8PscA;->f$1:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bat$h-ZA_HGj0fOnJskzLr413o8PscA;->f$0:Ldef/bat;

    iget-object v1, p0, Ldef/-$$Lambda$bat$h-ZA_HGj0fOnJskzLr413o8PscA;->f$1:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    check-cast p1, Ldef/bau;

    invoke-static {v0, v1, p1}, Ldef/bat;->lambda$h-ZA_HGj0fOnJskzLr413o8PscA(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;Ldef/bau;)V

    return-void
.end method
