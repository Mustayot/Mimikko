.class public final synthetic Ldef/-$$Lambda$bat$rVC-JZ2xgZxJlkTdVtT58Vq3XNA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ldef/bat;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;


# direct methods
.method public synthetic constructor <init>(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$rVC-JZ2xgZxJlkTdVtT58Vq3XNA;->f$0:Ldef/bat;

    iput-object p2, p0, Ldef/-$$Lambda$bat$rVC-JZ2xgZxJlkTdVtT58Vq3XNA;->f$1:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bat$rVC-JZ2xgZxJlkTdVtT58Vq3XNA;->f$0:Ldef/bat;

    iget-object v1, p0, Ldef/-$$Lambda$bat$rVC-JZ2xgZxJlkTdVtT58Vq3XNA;->f$1:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    invoke-static {v0, v1}, Ldef/bat;->lambda$rVC-JZ2xgZxJlkTdVtT58Vq3XNA(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;)V

    return-void
.end method
