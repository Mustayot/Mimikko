.class public final synthetic Ldef/-$$Lambda$ayf$1$feptwrfpqfRznQ4-WzF9A030UkI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Ldef/ayf$1;

.field private final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldef/ayf$1;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$ayf$1$feptwrfpqfRznQ4-WzF9A030UkI;->f$0:Ldef/ayf$1;

    iput-object p2, p0, Ldef/-$$Lambda$ayf$1$feptwrfpqfRznQ4-WzF9A030UkI;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$ayf$1$feptwrfpqfRznQ4-WzF9A030UkI;->f$0:Ldef/ayf$1;

    iget-object v1, p0, Ldef/-$$Lambda$ayf$1$feptwrfpqfRznQ4-WzF9A030UkI;->f$1:Ljava/lang/String;

    check-cast p1, Ljava/util/List;

    invoke-static {v0, v1, p1}, Ldef/ayf$1;->lambda$feptwrfpqfRznQ4-WzF9A030UkI(Ldef/ayf$1;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method
