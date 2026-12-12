.class public final synthetic Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$wCwqcqZUyduJU5omCeWxkWwOwTk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$wCwqcqZUyduJU5omCeWxkWwOwTk;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$wCwqcqZUyduJU5omCeWxkWwOwTk;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$wCwqcqZUyduJU5omCeWxkWwOwTk;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$wCwqcqZUyduJU5omCeWxkWwOwTk;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$wCwqcqZUyduJU5omCeWxkWwOwTk;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    new-instance v0, Ljava/util/HashSet;

    check-cast p1, Ljava/util/List;

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method
