#include "GameManager.h"
#include "Launcher.h"
#include <QCoreApplication>
#include <QFile>
#include <QFileInfo>
#include <QDir>
#include <QSaveFile>
#include <QJsonDocument>
#include <QUuid>
GameManager::GameManager(QObject* parent) : QObject(parent)
{
    path = QCoreApplication::applicationDirPath() + "/games.json";
    database.insert("games", QJsonArray{});
    if (!QFile::exists(path))
    {
        initialError = save({});
        return;
    }
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly))
    {
        initialError = file.errorString();
        return;
    }
    QJsonParseError error;
    auto doc = QJsonDocument::fromJson(file.readAll(), &error);
    if (error.error != QJsonParseError::NoError || !doc.isObject() || !doc.object().value("games").isArray())
    {
        initialError = "Invalid games.json. Original file preserved.";
        return;
    }
    database = doc.object();
}
QVariantList GameManager::games() const
{
    QVariantList list;
    for (const auto& v : database.value("games").toArray())
    {
        if (!v.isObject())
            continue;
        auto g = v.toObject();
        for (const auto& key : { "id", "description", "exe", "logo", "poster" })
        {
            if (!g.contains(key))
                g.insert(key, QString());
        }
        if (!g.contains("name"))
            g.insert("name", "Unnamed Game");
        for (const auto& key : { "favorite", "played" })
        {
            if (!g.contains(key))
                g.insert(key, false);
        }
        list.append(g.toVariantMap());
    }
    return list;
}
QUrl GameManager::imageUrl(const QString& p) const
{
    return p.isEmpty() ? QUrl() : QUrl::fromLocalFile(QFileInfo(p).absoluteFilePath());
}
QString GameManager::localPath(const QUrl& url) const
{
    return QDir::toNativeSeparators(url.toLocalFile());
}
QString GameManager::save(const QJsonArray& next)
{
    if (!initialError.isEmpty())
        return initialError;
    auto updated = database;
    updated.insert("games", next);
    QSaveFile file(path);
    if (!file.open(QIODevice::WriteOnly))
        return file.errorString();
    auto bytes = QJsonDocument(updated).toJson();
    if (file.write(bytes) != bytes.size())
        return file.errorString();
    if (!file.commit())
        return file.errorString();
    database = updated;
    emit gamesChanged();
    return {};
}
int GameManager::indexOf(const QString& id) const
{
    auto games = database.value("games").toArray();
    for (int i = 0; i < games.size(); ++i)
    {
        if (games.at(i).isObject() && games.at(i).toObject().value("id").toString() == id)
            return i;
    }
    return -1;
}
QString GameManager::addGame(const QString& name, const QString& description, const QString& exe, const QString& logo, const QString& poster)
{
    if (name.trimmed().isEmpty() || exe.trimmed().isEmpty())
        return "Enter a game name and executable.";
    if (!QFileInfo(exe.trimmed()).isFile())
        return "Select an existing executable.";
    auto games = database.value("games").toArray();
    games.append(QJsonObject{
        { "id", QUuid::createUuid().toString(QUuid::WithoutBraces) },
        { "name", name.trimmed() },
        { "description", description.trimmed() },
        { "exe", exe.trimmed() },
        { "logo", logo.trimmed() },
        { "poster", poster.trimmed() },
        { "favorite", false },
        { "played", false }
        });
    return save(games);
}
QString GameManager::toggleFavorite(const QString& id)
{
    auto games = database.value("games").toArray();
    int index = indexOf(id);
    if (index < 0)
        return "Game not found.";
    auto game = games.at(index).toObject();
    game.insert("favorite", !game.value("favorite").toBool());
    games.replace(index, game);
    return save(games);
}
QString GameManager::removeGame(const QString& id)
{
    auto games = database.value("games").toArray();
    int index = indexOf(id);
    if (index < 0)
        return "Game not found.";
    games.removeAt(index);
    return save(games);
}
QString GameManager::playGame(const QString& id)
{
    auto games = database.value("games").toArray();
    int index = indexOf(id);
    if (index < 0)
        return "Game not found.";
    auto game = games.at(index).toObject();
    auto error = Launcher::launch(game.value("exe").toString());
    if (!error.isEmpty())
        return error;
    game.insert("played", true);
    games.replace(index, game);
    error = save(games);
    return error.isEmpty() ? QString() : QString("Game launched, but saving failed: ") + error;
}