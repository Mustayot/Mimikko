.class public final synthetic Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# static fields
.field public static final synthetic INSTANCE:Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;

    invoke-direct {v0}, Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;-><init>()V

    sput-object v0, Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;->INSTANCE:Ldef/-$$Lambda$dLvaEGDxXIjZoUFbFkp6N0_No_g;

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

    invoke-static {p1}, Ldef/bbb;->nonNull(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
