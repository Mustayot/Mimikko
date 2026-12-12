.class public final synthetic Lcom/mimikko/servant/service/filesystem/-$$Lambda$LrdWFJhvpMfKWIvlifO5Bn3r-p4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/service/filesystem/-$$Lambda$LrdWFJhvpMfKWIvlifO5Bn3r-p4;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$LrdWFJhvpMfKWIvlifO5Bn3r-p4;

    invoke-direct {v0}, Lcom/mimikko/servant/service/filesystem/-$$Lambda$LrdWFJhvpMfKWIvlifO5Bn3r-p4;-><init>()V

    sput-object v0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$LrdWFJhvpMfKWIvlifO5Bn3r-p4;->INSTANCE:Lcom/mimikko/servant/service/filesystem/-$$Lambda$LrdWFJhvpMfKWIvlifO5Bn3r-p4;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/mimikko/servant/service/filesystem/task/a;

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/a;->cancel()V

    return-void
.end method
