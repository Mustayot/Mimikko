.class Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService$1;
.super Ldef/bib$a;
.source "UpdateMimikkoProcessSkinDataService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cXR:Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService$1;->cXR:Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;

    invoke-direct {p0}, Ldef/bib$a;-><init>()V

    return-void
.end method


# virtual methods
.method public aus()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService$1;->cXR:Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;->aus()V

    return-void
.end method
