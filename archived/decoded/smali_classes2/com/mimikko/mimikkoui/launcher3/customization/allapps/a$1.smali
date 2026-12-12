.class Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;
.super Ljava/lang/Object;
.source "MimikkoAllAppsFastScrollHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;->clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 36
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;->clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    iget v0, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Or:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;->clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Os:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 37
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;->clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;->clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    iget-object v2, v2, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Os:[I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;->clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    iget v3, v3, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Or:I

    aget v2, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->scrollBy(II)V

    .line 38
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;->clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    iget v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Or:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Or:I

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;->clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a$1;->clI:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/a;->Ot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->postOnAnimation(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
