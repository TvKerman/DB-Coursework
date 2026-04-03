# SQL Курсовой проект

## Описание проекта
Проект содержит решения 13 SQL-заданий по 4 тематическим базам данных:
- Транспортные средства (автомобили, мотоциклы, велосипеды)
- Автомобильные гонки
- Бронирование отелей
- Структура организации

## Технологии
- СУБД: PostgreSQL
- Инструменты: DataGrip

## Структура проекта

```shell
coursework/
├── database1/                  - транспортные средства (автомобили, мотоциклы, велосипеды)
│   ├── schema.sql              
│   ├── data.sql                
│   └── tasks/                  - решения задач 1-2
├── database2/                  - автомобильные гонки
│   ├── schema.sql
│   ├── data.sql
│   └── tasks/                  - решения задач 1-5
├── database3/                  - бронирование отелей
│   ├── schema.sql
│   ├── data.sql
│   └── tasks/                  - решения задач 1-3
└── database4/                  - структура организации
    ├── schema.sql
    ├── data.sql
    └── tasks/                  - решения задач 1-3
```

## Запуск проекта в DataGrip

### Подключение к PostgreSQL
1. Откройте **DataGrip**
2. Раздел Database Explorer `New → Data Source → PostgreSQL`
3. Заполните параметры:
   - **Host:** `localhost`
   - **Port:** `5432`
   - **User:** имя пользователя
   - **Password:** пароль
   - **Database:** оставьте пустым или укажите `postgres`
4. Нажмите `Test Connection` → `OK`

### Создание базы данных
1. Правой кнопкой мыши по добавленой схеме: `New → Database`
2. Указать название базы данных, либо написать sql-запрос: `create database {название базы данных};`

### Выполнение скриптов
1. Открыть sql-файл
2. Указать `Data Source` и `Database` для выполнения.
3. Нажать кнопку `Execute` или `Ctr+Enter`;

### Назначение скриптов
| Файл                   | Назначение                           |
|------------------------|--------------------------------------|
| schema.sql             | скрипт создания таблиц               |
| data.sql               | скрипт наполнения данными            |
| task{номер_задачи}.sql | скрипт с sql-запросом решения задачи |

## Структуры баз данных

### База 1: Транспортные средства

![Схема БД Транспортные средства](images/bd1-schema.png)

| Таблица | Столбцы (тип данных) |
|---------|----------------------|
| Vehicle | maker (VARCHAR(100)), model (VARCHAR(100) PRIMARY KEY), type (VARCHAR(20) CHECK) |
| Car | vin (VARCHAR(17) PRIMARY KEY), model (VARCHAR(100) FOREIGN KEY), engine_capacity (DECIMAL(4,2)), horsepower (INT), price (DECIMAL(10,2)), transmission (VARCHAR(20) CHECK) |
| Motorcycle | vin (VARCHAR(17) PRIMARY KEY), model (VARCHAR(100) FOREIGN KEY), engine_capacity (DECIMAL(4,2)), horsepower (INT), price (DECIMAL(10,2)), type (VARCHAR(20) CHECK) |
| Bicycle | serial_number (VARCHAR(20) PRIMARY KEY), model (VARCHAR(100) FOREIGN KEY), gear_count (INT), price (DECIMAL(10,2)), type (VARCHAR(20) CHECK) |

### База 2: Автомобильные гонки

![Схема БД Автомобильные гонки](images/bd2-schema.png)

| Таблица | Столбцы (тип данных) |
|---------|----------------------|
| Classes | class (VARCHAR(100) PRIMARY KEY), type (VARCHAR(20) CHECK), country (VARCHAR(100)), numDoors (INT), engineSize (DECIMAL(3,1)), weight (INT) |
| Cars | name (VARCHAR(100) PRIMARY KEY), class (VARCHAR(100) FOREIGN KEY), year (INT) |
| Races | name (VARCHAR(100) PRIMARY KEY), date (DATE) |
| Results | car (VARCHAR(100) PRIMARY KEY FOREIGN KEY), race (VARCHAR(100) PRIMARY KEY FOREIGN KEY), position (INT) |

### База 3: Бронирование отелей

![Схема БД Бронирование отелей](images/bd3-schema.png)

| Таблица | Столбцы (тип данных) |
|---------|----------------------|
| Hotel | ID_hotel (SERIAL PRIMARY KEY), name (VARCHAR(255)), location (VARCHAR(255)) |
| Room | ID_room (SERIAL PRIMARY KEY), ID_hotel (INT FOREIGN KEY), room_type (VARCHAR(20) CHECK), price (DECIMAL(10,2)), capacity (INT) |
| Customer | ID_customer (SERIAL PRIMARY KEY), name (VARCHAR(255)), email (VARCHAR(255) UNIQUE), phone (VARCHAR(20)) |
| Booking | ID_booking (SERIAL PRIMARY KEY), ID_room (INT FOREIGN KEY), ID_customer (INT FOREIGN KEY), check_in_date (DATE), check_out_date (DATE) |

### База 4: Структура организации

![Схема БД Структура организации](images/bd4-schema.png)

| Таблица | Столбцы (тип данных) |
|---------|----------------------|
| Departments | DepartmentID (SERIAL PRIMARY KEY), DepartmentName (VARCHAR(100)) |
| Roles | RoleID (SERIAL PRIMARY KEY), RoleName (VARCHAR(100)) |
| Employees | EmployeeID (SERIAL PRIMARY KEY), Name (VARCHAR(100)), Position (VARCHAR(100)), ManagerID (INT FOREIGN KEY), DepartmentID (INT FOREIGN KEY), RoleID (INT FOREIGN KEY) |
| Projects | ProjectID (SERIAL PRIMARY KEY), ProjectName (VARCHAR(100)), StartDate (DATE), EndDate (DATE), DepartmentID (INT FOREIGN KEY) |
| Tasks | TaskID (SERIAL PRIMARY KEY), TaskName (VARCHAR(100)), AssignedTo (INT FOREIGN KEY), ProjectID (INT FOREIGN KEY) |