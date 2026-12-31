#include "DLPlayerController.h"

#include "DLMainMenuWidget.h"
#include "Blueprint/UserWidget.h"

void ADLPlayerController::BeginPlay()
{
    Super::BeginPlay();

    if (!IsLocalController())
    {
        return;
    }

    LobbyWidget = CreateWidget<UDLMainMenuWidget>(this, UDLMainMenuWidget::StaticClass());
    if (LobbyWidget)
    {
        LobbyWidget->AddToViewport(100);
        bShowMouseCursor = true;
        FInputModeGameAndUI InputMode;
        InputMode.SetHideCursorDuringCapture(false);
        SetInputMode(InputMode);
    }
}
