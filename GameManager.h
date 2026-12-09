#pragma once
#include <QObject>
#include <QJsonObject>
#include <QJsonArray>
#include <QVariant>
#include <QUrl>
class GameManager : public QObject {
    Q_OBJECT
        Q_PROPERTY(QVariantList games READ games NOTIFY gamesChanged)
        Q_PROPERTY(QString databasePath READ databasePath CONSTANT)
        Q_PROPERTY(QString startupError READ startupError CONSTANT)
public:
    explicit GameManager(QObject* parent = nullptr);
    QVariantList games() const;
    QString databasePath() const { return path; }
    QString startupError() const { return initialError; }
    Q_INVOKABLE QUrl imageUrl(const QString& path) const;
    Q_INVOKABLE QString localPath(const QUrl& url) const;
    Q_INVOKABLE QString addGame(const QString& name, const QString& description, const QString& exe, const QString& logo, const QString& poster);
    Q_INVOKABLE QString toggleFavorite(const QString& id);
    Q_INVOKABLE QString removeGame(const QString& id);
    Q_INVOKABLE QString playGame(const QString& id);
signals:
    void gamesChanged();
private:
    QString path, initialError;
    QJsonObject database;
    QString save(const QJsonArray& next);
    int indexOf(const QString& id) const;
};