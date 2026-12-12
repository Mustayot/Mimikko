.class public final synthetic Ldef/-$$Lambda$blf$19w_yYB5gwYKtdKk9L-O7a62lEI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/blf;


# direct methods
.method public synthetic constructor <init>(Ldef/blf;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$blf$19w_yYB5gwYKtdKk9L-O7a62lEI;->f$0:Ldef/blf;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$blf$19w_yYB5gwYKtdKk9L-O7a62lEI;->f$0:Ldef/blf;

    check-cast p1, Ljava/io/File;

    invoke-static {v0, p1}, Ldef/blf;->lambda$19w_yYB5gwYKtdKk9L-O7a62lEI(Ldef/blf;Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
