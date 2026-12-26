.class public interface abstract Landroid/view/textclassifier/TextClassifier;
.super Ljava/lang/Object;

.field public static final NO_OP:Landroid/view/textclassifier/TextClassifier;

.method static constructor <clinit>()V
    .locals 1
    new-instance v0, Landroid/view/textclassifier/TextClassifier$NoOp;
    invoke-direct {v0}, Landroid/view/textclassifier/TextClassifier$NoOp;-><init>()V
    sput-object v0, Landroid/view/textclassifier/TextClassifier;->NO_OP:Landroid/view/textclassifier/TextClassifier;
    return-void
.end method

.method public abstract destroy()V
.end method

.method public abstract onSelectionEvent(Landroid/view/textclassifier/SelectionEvent;)V
.end method

.method public abstract suggestSelection(Ljava/lang/CharSequence;IILandroid/os/LocaleList;)Landroid/view/textclassifier/TextSelection;
.end method

.method public abstract suggestSelection(Landroid/view/textclassifier/TextSelection$Request;)Landroid/view/textclassifier/TextSelection;
.end method

.method public abstract classifyText(Ljava/lang/CharSequence;IILandroid/os/LocaleList;)Landroid/view/textclassifier/TextClassification;
.end method

.method public abstract isDestroyed()Z
.end method
