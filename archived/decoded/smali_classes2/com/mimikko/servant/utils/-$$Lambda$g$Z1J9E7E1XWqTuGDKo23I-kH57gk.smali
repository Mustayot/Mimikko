.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk;->f$2:I

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk;->f$2:I

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/servant/utils/g;->lambda$Z1J9E7E1XWqTuGDKo23I-kH57gk(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
