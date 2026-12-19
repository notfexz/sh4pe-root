.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda186;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/MainActivity;


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda186;->f$0:Ldev/verlari/relapse/MainActivity;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda186;->f$0:Ldev/verlari/relapse/MainActivity;

    invoke-virtual {v0, p1, p2, p3}, Ldev/verlari/relapse/MainActivity;->lambda$openTerminal$244$dev-verlari-relapse-MainActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
