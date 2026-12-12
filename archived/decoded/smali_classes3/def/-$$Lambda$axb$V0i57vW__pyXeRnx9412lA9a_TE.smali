.class public final synthetic Ldef/-$$Lambda$axb$V0i57vW__pyXeRnx9412lA9a_TE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# static fields
.field public static final synthetic INSTANCE:Ldef/-$$Lambda$axb$V0i57vW__pyXeRnx9412lA9a_TE;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/-$$Lambda$axb$V0i57vW__pyXeRnx9412lA9a_TE;

    invoke-direct {v0}, Ldef/-$$Lambda$axb$V0i57vW__pyXeRnx9412lA9a_TE;-><init>()V

    sput-object v0, Ldef/-$$Lambda$axb$V0i57vW__pyXeRnx9412lA9a_TE;->INSTANCE:Ldef/-$$Lambda$axb$V0i57vW__pyXeRnx9412lA9a_TE;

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

    check-cast p1, Landroid/net/wifi/ScanResult;

    invoke-static {p1}, Ldef/axb;->lambda$V0i57vW__pyXeRnx9412lA9a_TE(Landroid/net/wifi/ScanResult;)Z

    move-result p1

    return p1
.end method
