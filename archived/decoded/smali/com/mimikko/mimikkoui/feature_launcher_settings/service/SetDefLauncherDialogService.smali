.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;
.super Ljava/lang/Object;
.source "SetDefLauncherDialogService.java"

# interfaces
.implements Lcom/mimikko/launcher_settings_service/ISetDefLauncherDialogService;


# instance fields
.field checkDate:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private contenxt:Landroid/content/Context;

.field private dialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

.field isHint:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;

.field private mListener:Ldef/axc$b;

.field private mSetDefLauncherDialog:Ldef/axc;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/-$$Lambda$SetDefLauncherDialogService$J7CAB23TnhMfouTRy0FEQzdPdqA;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/-$$Lambda$SetDefLauncherDialogService$J7CAB23TnhMfouTRy0FEQzdPdqA;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;

    .line 109
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService$1;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->dialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 126
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/-$$Lambda$SetDefLauncherDialogService$QArGO0fdsNrfzrQ4scuYml4z1M4;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/-$$Lambda$SetDefLauncherDialogService$QArGO0fdsNrfzrQ4scuYml4z1M4;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mListener:Ldef/axc$b;

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)Ldef/axc;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->rememberDialogShowDate()V

    return-void
.end method

.method static synthetic access$200(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->dismissDialog()V

    return-void
.end method

.method private dismissDialog()V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    if-eqz v0, :cond_0

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    invoke-virtual {v0}, Ldef/axc;->dismiss()V

    const/4 v0, 0x0

    .line 167
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    :cond_0
    return-void
.end method

.method private doShowSetDefLauncherDialog(Landroid/content/Context;)V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    if-nez v0, :cond_0

    .line 75
    new-instance v0, Ldef/axc$a;

    invoke-direct {v0, p1}, Ldef/axc$a;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 76
    invoke-virtual {v0, p1}, Ldef/axc$a;->df(Z)Ldef/axc$a;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->dialog_set_launcher:I

    .line 77
    invoke-virtual {p1, v0}, Ldef/axc$a;->kv(I)Ldef/axc$a;

    move-result-object p1

    const/high16 v0, 0x3f400000    # 0.75f

    .line 78
    invoke-virtual {p1, v0}, Ldef/axc$a;->aX(F)Ldef/axc$a;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 79
    invoke-virtual {p1, v0}, Ldef/axc$a;->aY(F)Ldef/axc$a;

    move-result-object p1

    const/16 v0, 0x50

    .line 80
    invoke-virtual {p1, v0}, Ldef/axc$a;->kw(I)Ldef/axc$a;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mListener:Ldef/axc$b;

    .line 81
    invoke-virtual {p1, v0}, Ldef/axc$a;->f(Ldef/axc$b;)Ldef/axc$a;

    move-result-object p1

    .line 82
    invoke-virtual {p1}, Ldef/axc$a;->afb()Ldef/axc;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    .line 83
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->dialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {p1, v0}, Ldef/axc;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 84
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/-$$Lambda$SetDefLauncherDialogService$n_KaowQ5Oc23zjCSrkySOB6H1uI;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/-$$Lambda$SetDefLauncherDialogService$n_KaowQ5Oc23zjCSrkySOB6H1uI;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;)V

    invoke-virtual {p1, v0}, Ldef/axc;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 87
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    invoke-virtual {p1}, Ldef/axc;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 89
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v0, "SetDefLauncherDialogService show dialog"

    .line 90
    invoke-static {v0, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public static synthetic lambda$doShowSetDefLauncherDialog$0(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 84
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mSetDefLauncherDialog:Ldef/axc;

    return-void
.end method

.method public static synthetic lambda$new$1(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;Z)V
    .locals 1

    .line 99
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->dismissDialog()V

    if-nez p1, :cond_0

    .line 102
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/launcher/set_default_guide"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1}, Ldef/att;->XN()V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$new$2(Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;Landroid/view/View;Landroid/app/Dialog;)V
    .locals 0

    .line 127
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string p2, "btn_dialog_confirm"

    .line 128
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    .line 129
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->mIDefaultHomeCallBack:Lcom/mimikko/mimikkoui/desktopresolver/c;

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->onSetMimikkoDestopDefault(ZLcom/mimikko/mimikkoui/desktopresolver/c;)V

    goto :goto_0

    :cond_0
    const-string p2, "btn_dialog_cancel"

    .line 130
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 131
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->onSetMimikkoDestopDefault(ZLcom/mimikko/mimikkoui/desktopresolver/c;)V

    goto :goto_0

    :cond_1
    const-string p2, "btn_dialog_other"

    .line 132
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 133
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/launcher/set_default_guide"

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1}, Ldef/att;->XN()V

    :cond_2
    :goto_0
    return-void
.end method

.method private onSetMimikkoDestopDefault(ZLcom/mimikko/mimikkoui/desktopresolver/c;)V
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->isHint:Ldef/yt;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    .line 143
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->rememberDialogShowDate()V

    if-nez p1, :cond_0

    return-void

    .line 149
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->contenxt:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/desktopresolver/b;->cD(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 150
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->dismissDialog()V

    return-void

    .line 154
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->contenxt:Landroid/content/Context;

    invoke-virtual {p1, v0, p2}, Lcom/mimikko/mimikkoui/desktopresolver/b;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/desktopresolver/c;)V

    return-void
.end method

.method private rememberDialogShowDate()V
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->checkDate:Ldef/yt;

    invoke-static {}, Ldef/bgs;->getCurrentDate()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public checkIsNeedShowDialog(Landroid/content/Context;)V
    .locals 3

    .line 42
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->contenxt:Landroid/content/Context;

    .line 44
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/b;->aal()Lcom/mimikko/mimikkoui/desktopresolver/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/desktopresolver/b;->cD(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 45
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->dismissDialog()V

    return-void

    .line 49
    :cond_0
    invoke-static {p1}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "not_check_def_launcher"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->isHint:Ldef/yt;

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->isHint:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 56
    :cond_1
    invoke-static {p1}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object v0

    const-string v1, "set_def_launcher_time"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->checkDate:Ldef/yt;

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->checkDate:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ldef/bgs;->ia(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 62
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->doShowSetDefLauncherDialog(Landroid/content/Context;)V

    :cond_2
    return-void
.end method

.method public onDilaogDismiss()V
    .locals 1

    .line 68
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->dismissDialog()V

    const/4 v0, 0x0

    .line 69
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/service/SetDefLauncherDialogService;->contenxt:Landroid/content/Context;

    return-void
.end method
