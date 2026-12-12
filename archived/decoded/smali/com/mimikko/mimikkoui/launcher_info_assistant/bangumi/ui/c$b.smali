.class public interface abstract Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;
.super Ljava/lang/Object;
.source "BangumiListContract.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(ILcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;)V
    .param p2    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;",
            ">(ITT;)V"
        }
    .end annotation
.end method

.method public abstract amQ()Ljava/util/List;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;"
        }
    .end annotation
.end method

.method public abstract ana()Z
.end method

.method public abstract refresh()V
.end method
