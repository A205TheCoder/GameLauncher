#include "Launcher.h"
#include <QFileInfo>
#include <QDir>
#include <QProcess>
#ifdef Q_OS_WIN
#include <windows.h>
#include <shellapi.h>
#endif
QString Launcher::launch(const QString &path) {
 QFileInfo file(path);
 if(path.isEmpty() || !file.isFile()) return QStringLiteral("Game executable not found: %1").arg(path);
#ifdef Q_OS_WIN
 auto exe=QDir::toNativeSeparators(file.absoluteFilePath()).toStdWString();
 auto dir=QDir::toNativeSeparators(file.absolutePath()).toStdWString();
 auto result=ShellExecuteW(nullptr,L"open",exe.c_str(),nullptr,dir.c_str(),SW_SHOWNORMAL);
 if(reinterpret_cast<INT_PTR>(result)<=32) return QStringLiteral("Windows could not launch the game (code %1).").arg(static_cast<qlonglong>(reinterpret_cast<INT_PTR>(result)));
#else
 if(!QProcess::startDetached(file.absoluteFilePath(),{},file.absolutePath())) return QStringLiteral("Could not launch game.");
#endif
 return {};
}
