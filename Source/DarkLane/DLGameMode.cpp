#include "DLGameMode.h"
#include "GameFramework/DefaultPawn.h"
#include "GameFramework/PlayerController.h"

ADLGameMode::ADLGameMode()
{
    DefaultPawnClass = ADefaultPawn::StaticClass();
    PlayerControllerClass = APlayerController::StaticClass();
}
