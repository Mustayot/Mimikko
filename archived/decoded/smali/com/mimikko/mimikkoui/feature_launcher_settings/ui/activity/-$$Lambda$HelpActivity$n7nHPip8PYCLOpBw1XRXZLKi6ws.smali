.class public final synthetic Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$n7nHPip8PYCLOpBw1XRXZLKi6ws;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$n7nHPip8PYCLOpBw1XRXZLKi6ws;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$n7nHPip8PYCLOpBw1XRXZLKi6ws;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$n7nHPip8PYCLOpBw1XRXZLKi6ws;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$n7nHPip8PYCLOpBw1XRXZLKi6ws;->INSTANCE:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HelpActivity$n7nHPip8PYCLOpBw1XRXZLKi6ws;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity;->lambda$n7nHPip8PYCLOpBw1XRXZLKi6ws(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;)Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    move-result-object p1

    return-object p1
.end method
