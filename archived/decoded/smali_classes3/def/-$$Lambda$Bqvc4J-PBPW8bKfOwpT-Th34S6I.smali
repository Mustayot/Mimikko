.class public final synthetic Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;

    invoke-direct {v0}, Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;-><init>()V

    sput-object v0, Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;->INSTANCE:Ldef/-$$Lambda$Bqvc4J-PBPW8bKfOwpT-Th34S6I;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    invoke-static {p1}, Ldef/bhe;->nonNull(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
