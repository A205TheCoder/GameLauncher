#include <QApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>
#include "GameManager.h"

int main(int argc, char* argv[]) {

    QApplication app(argc, argv);
 
    app.setApplicationName("GameLauncher");
    
    QQuickStyle::setStyle("Basic");
    
    GameManager manager;
    
    QQmlApplicationEngine engine;
    
    engine.rootContext()->setContextProperty("gameManager", &manager);
    
    engine.loadFromModule("GameLauncher", "Main");
    
    if (engine.rootObjects().isEmpty()) return 1;
    
    return app.exec();
}