.class public final synthetic Ldef/-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Ldef/blf;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Ldef/blf;Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM;->f$0:Ldef/blf;

    iput-object p2, p0, Ldef/-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM;->f$1:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    iput-boolean p3, p0, Ldef/-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM;->f$2:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Ldef/-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM;->f$0:Ldef/blf;

    iget-object v1, p0, Ldef/-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM;->f$1:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    iget-boolean v2, p0, Ldef/-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM;->f$2:Z

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Ldef/blf;->lambda$yZZSfeW6Y4QZklV2TAq4hUGzohM(Ldef/blf;Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;ZLjava/lang/String;)V

    return-void
.end method
