.class public final synthetic Ldef/-$$Lambda$bat$mIzXuEmNR95dT7QcKGtjOznngAE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bat;


# direct methods
.method public synthetic constructor <init>(Ldef/bat;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$mIzXuEmNR95dT7QcKGtjOznngAE;->f$0:Ldef/bat;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bat$mIzXuEmNR95dT7QcKGtjOznngAE;->f$0:Ldef/bat;

    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-static {v0, p1}, Ldef/bat;->lambda$mIzXuEmNR95dT7QcKGtjOznngAE(Ldef/bat;Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;)Ldef/bau;

    move-result-object p1

    return-object p1
.end method
