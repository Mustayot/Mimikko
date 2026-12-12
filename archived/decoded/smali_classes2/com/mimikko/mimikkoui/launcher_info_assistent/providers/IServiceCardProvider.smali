.class public interface abstract Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/IServiceCardProvider;
.super Ljava/lang/Object;
.source "IServiceCardProvider.java"


# virtual methods
.method public abstract a(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)V
.end method

.method public abstract a(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)Z
.end method

.method public abstract ahi()V
.end method

.method public abstract c(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;
.end method

.method public abstract dispatchDestroy()V
.end method

.method public abstract eg(Landroid/content/Context;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSpanCount()I
.end method

.method public abstract getType()I
.end method
