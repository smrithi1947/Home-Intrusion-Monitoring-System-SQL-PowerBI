USE IntrusionDB;

SHOW TABLES;

SELECT * FROM Users;
SELECT * FROM Sensors;
SELECT * FROM Alerts;
SELECT * FROM EventLogs;

SELECT U.UserName,S.SensorType,S.Location
FROM Users U
JOIN Sensors S
ON U.UserID=S.UserID;

SELECT AlertType,
COUNT(*) AS AlertCount
FROM Alerts
GROUP BY AlertType;

SELECT * FROM UserAlertSummary;

CALL GetAllAlerts();