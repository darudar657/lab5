-- Логічна модель «Розклад занять» (ЛР5), фінальна ітерація 10 (5НФ).
-- Скрипт написано вручну за моделлю (діалект MS SQL Server); ERwin не використовувався.

CREATE TABLE [КАФЕДРА] (
    [Код_кафедри] INT NOT NULL,
    [Назва_кафедри] NVARCHAR(100) NOT NULL,
    CONSTRAINT [PK_КАФЕДРА] PRIMARY KEY ([Код_кафедри])
);
GO

CREATE TABLE [ПРЕДМЕТ] (
    [Код_предмета] INT NOT NULL,
    [Назва_предмета] NVARCHAR(100) NOT NULL,
    CONSTRAINT [PK_ПРЕДМЕТ] PRIMARY KEY ([Код_предмета])
);
GO

CREATE TABLE [ВИД_ЗАНЯТТЯ] (
    [Код_виду] INT NOT NULL,
    [Назва_виду] NVARCHAR(100) NOT NULL,
    [Тип_аудиторії] NVARCHAR(100) NOT NULL,
    CONSTRAINT [PK_ВИД_ЗАНЯТТЯ] PRIMARY KEY ([Код_виду])
);
GO

CREATE TABLE [ПАРА] (
    [Номер_пари] TINYINT NOT NULL,
    [Час_початку] TIME NULL,
    [Час_закінчення] TIME NULL,
    CONSTRAINT [PK_ПАРА] PRIMARY KEY ([Номер_пари])
);
GO

CREATE TABLE [КОРПУС] (
    [Код_корпусу] INT NOT NULL,
    [Назва_корпусу] NVARCHAR(100) NULL,
    [Адреса] NVARCHAR(100) NULL,
    CONSTRAINT [PK_КОРПУС] PRIMARY KEY ([Код_корпусу])
);
GO

CREATE TABLE [ПОТІК] (
    [Код_потоку] INT NOT NULL,
    [Назва_потоку] NVARCHAR(100) NULL,
    [Курс] TINYINT NULL,
    [Спеціальність] NVARCHAR(100) NULL,
    CONSTRAINT [PK_ПОТІК] PRIMARY KEY ([Код_потоку])
);
GO

CREATE TABLE [ВИКЛАДАЧ] (
    [Код_викладача] INT NOT NULL,
    [Прізвище] NVARCHAR(100) NOT NULL,
    [Ім'я] NVARCHAR(100) NOT NULL,
    [По_батькові] NVARCHAR(100) NULL,
    [Посада] NVARCHAR(100) NULL,
    [Науковий_ступінь] NVARCHAR(100) NULL,
    [Код_кафедри] INT NOT NULL,
    CONSTRAINT [PK_ВИКЛАДАЧ] PRIMARY KEY ([Код_викладача]),
    CONSTRAINT [FK_ВИКЛАДАЧ_КАФЕДРА] FOREIGN KEY ([Код_кафедри]) REFERENCES [КАФЕДРА] ([Код_кафедри])
);
GO

CREATE TABLE [АУДИТОРІЯ] (
    [Код_корпусу] INT NOT NULL,
    [Номер_аудиторії] NVARCHAR(10) NOT NULL,
    [Тип_аудиторії] NVARCHAR(100) NOT NULL,
    [Кількість_місць] SMALLINT NULL,
    CONSTRAINT [PK_АУДИТОРІЯ] PRIMARY KEY ([Код_корпусу], [Номер_аудиторії]),
    CONSTRAINT [FK_АУДИТОРІЯ_КОРПУС] FOREIGN KEY ([Код_корпусу]) REFERENCES [КОРПУС] ([Код_корпусу])
);
GO

CREATE TABLE [ГРУПА] (
    [Номер_групи] NVARCHAR(10) NOT NULL,
    [Прізвище_старости] NVARCHAR(100) NULL,
    [Код_потоку] INT NOT NULL,
    CONSTRAINT [PK_ГРУПА] PRIMARY KEY ([Номер_групи]),
    CONSTRAINT [FK_ГРУПА_ПОТІК] FOREIGN KEY ([Код_потоку]) REFERENCES [ПОТІК] ([Код_потоку])
);
GO

CREATE TABLE [ЗАНЯТТЯ] (
    [Код_заняття] INT NOT NULL,
    [День_тижня] TINYINT NOT NULL,
    [Номер_пари] TINYINT NOT NULL,
    [Код_викладача] INT NOT NULL,
    [Код_предмета] INT NOT NULL,
    [Код_виду] INT NOT NULL,
    [Код_корпусу] INT NOT NULL,
    [Номер_аудиторії] NVARCHAR(10) NOT NULL,
    CONSTRAINT [PK_ЗАНЯТТЯ] PRIMARY KEY ([Код_заняття]),
    CONSTRAINT [AK1_ЗАНЯТТЯ] UNIQUE ([День_тижня], [Номер_пари], [Код_корпусу], [Номер_аудиторії]),
    CONSTRAINT [AK2_ЗАНЯТТЯ] UNIQUE ([День_тижня], [Номер_пари], [Код_викладача]),
    CONSTRAINT [FK_ЗАНЯТТЯ_ВИКЛАДАЧ] FOREIGN KEY ([Код_викладача]) REFERENCES [ВИКЛАДАЧ] ([Код_викладача]),
    CONSTRAINT [FK_ЗАНЯТТЯ_ПРЕДМЕТ] FOREIGN KEY ([Код_предмета]) REFERENCES [ПРЕДМЕТ] ([Код_предмета]),
    CONSTRAINT [FK_ЗАНЯТТЯ_ВИД_ЗАНЯТТЯ] FOREIGN KEY ([Код_виду]) REFERENCES [ВИД_ЗАНЯТТЯ] ([Код_виду]),
    CONSTRAINT [FK_ЗАНЯТТЯ_АУДИТОРІЯ] FOREIGN KEY ([Код_корпусу], [Номер_аудиторії]) REFERENCES [АУДИТОРІЯ] ([Код_корпусу], [Номер_аудиторії]),
    CONSTRAINT [FK_ЗАНЯТТЯ_ПАРА] FOREIGN KEY ([Номер_пари]) REFERENCES [ПАРА] ([Номер_пари])
);
GO

CREATE TABLE [СКЛАД_ЗАНЯТТЯ] (
    [Код_заняття] INT NOT NULL,
    [Номер_групи] NVARCHAR(10) NOT NULL,
    CONSTRAINT [PK_СКЛАД_ЗАНЯТТЯ] PRIMARY KEY ([Код_заняття], [Номер_групи]),
    CONSTRAINT [FK_СКЛАД_ЗАНЯТТЯ_ЗАНЯТТЯ] FOREIGN KEY ([Код_заняття]) REFERENCES [ЗАНЯТТЯ] ([Код_заняття]),
    CONSTRAINT [FK_СКЛАД_ЗАНЯТТЯ_ГРУПА] FOREIGN KEY ([Номер_групи]) REFERENCES [ГРУПА] ([Номер_групи])
);
GO

CREATE TABLE [ВИКЛАДАЄ_ПРЕДМЕТ] (
    [Код_викладача] INT NOT NULL,
    [Код_предмета] INT NOT NULL,
    CONSTRAINT [PK_ВИКЛАДАЄ_ПРЕДМЕТ] PRIMARY KEY ([Код_викладача], [Код_предмета]),
    CONSTRAINT [FK_ВИКЛАДАЄ_ПРЕДМЕТ_ВИКЛАДАЧ] FOREIGN KEY ([Код_викладача]) REFERENCES [ВИКЛАДАЧ] ([Код_викладача]),
    CONSTRAINT [FK_ВИКЛАДАЄ_ПРЕДМЕТ_ПРЕДМЕТ] FOREIGN KEY ([Код_предмета]) REFERENCES [ПРЕДМЕТ] ([Код_предмета])
);
GO

CREATE TABLE [ВЕДЕ_ВИД] (
    [Код_викладача] INT NOT NULL,
    [Код_виду] INT NOT NULL,
    CONSTRAINT [PK_ВЕДЕ_ВИД] PRIMARY KEY ([Код_викладача], [Код_виду]),
    CONSTRAINT [FK_ВЕДЕ_ВИД_ВИКЛАДАЧ] FOREIGN KEY ([Код_викладача]) REFERENCES [ВИКЛАДАЧ] ([Код_викладача]),
    CONSTRAINT [FK_ВЕДЕ_ВИД_ВИД_ЗАНЯТТЯ] FOREIGN KEY ([Код_виду]) REFERENCES [ВИД_ЗАНЯТТЯ] ([Код_виду])
);
GO
