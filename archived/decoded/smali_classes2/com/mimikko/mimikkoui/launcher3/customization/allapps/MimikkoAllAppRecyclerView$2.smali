.class Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$2;
.super Ljava/lang/Object;
.source "MimikkoAllAppRecyclerView.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$2;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public refresh()V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$2;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$2;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->c(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->ajk()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->setLetters(Ljava/util/List;)V

    return-void
.end method
