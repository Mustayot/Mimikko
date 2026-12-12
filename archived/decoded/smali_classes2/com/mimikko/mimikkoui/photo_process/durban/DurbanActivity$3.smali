.class Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$3;
.super Ljava/lang/Object;
.source "DurbanActivity.java"

# interfaces
.implements Ldef/bdl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V
    .locals 0

    .line 366
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$3;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public i(Ljava/lang/String;II)V
    .locals 0
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 369
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$3;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->d(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 370
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$3;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->b(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V

    return-void
.end method

.method public z(Ljava/lang/Throwable;)V
    .locals 0
    .param p1    # Ljava/lang/Throwable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 375
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$3;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->b(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V

    return-void
.end method
