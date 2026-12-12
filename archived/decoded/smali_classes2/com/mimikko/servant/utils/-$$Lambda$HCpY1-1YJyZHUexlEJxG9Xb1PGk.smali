.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$HCpY1-1YJyZHUexlEJxG9Xb1PGk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$HCpY1-1YJyZHUexlEJxG9Xb1PGk;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/servant/utils/-$$Lambda$HCpY1-1YJyZHUexlEJxG9Xb1PGk;

    invoke-direct {v0}, Lcom/mimikko/servant/utils/-$$Lambda$HCpY1-1YJyZHUexlEJxG9Xb1PGk;-><init>()V

    sput-object v0, Lcom/mimikko/servant/utils/-$$Lambda$HCpY1-1YJyZHUexlEJxG9Xb1PGk;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$HCpY1-1YJyZHUexlEJxG9Xb1PGk;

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

    new-instance v0, Lcom/mimikko/servant/models/DumpActionCategory;

    check-cast p1, Lcom/mimikko/servant/models/ActionCategory;

    invoke-direct {v0, p1}, Lcom/mimikko/servant/models/DumpActionCategory;-><init>(Lcom/mimikko/servant/models/ActionCategory;)V

    return-object v0
.end method
