.class public final synthetic Ldef/-$$Lambda$bat$HhsNniJOQkHcVik85DgossoWzn8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Ldef/bat;


# direct methods
.method public synthetic constructor <init>(Ldef/bat;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$HhsNniJOQkHcVik85DgossoWzn8;->f$0:Ldef/bat;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bat$HhsNniJOQkHcVik85DgossoWzn8;->f$0:Ldef/bat;

    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-static {v0, p1}, Ldef/bat;->lambda$HhsNniJOQkHcVik85DgossoWzn8(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)V

    return-void
.end method
