% book(Инвентарный номер, Автор, Заголовок, УДК, Раздел, Место издания, Год издания, 
%      Издатель, Кол-во страниц, Наличие иллюстрации, Цена, Дата покупки, 
%      DocNumberномер сопроводительного документа, Тип)
%
% reader(Номер читательского биллета, ФИО, Год рождения, Адресс проживания, Дата записи, 
%        Вид, Курс, Номер группы, Факультет, Номер телефона)
%
% book_issue(Номер читательского биллета, Инвентарный номер, Дата выдачи, Дата возврата)
:- dynamic book/14.
:- dynamic reader/10.
:- dynamic book_issue/4.  

% ============================================
% Заполнение начальными данными
% ============================================


init_data :-
    assertz(book(1001, 'Иванов И.И., Петров П.П.', 'Основы программирования',
                 '004.43', 'Техническая', 'Москва', 2020, 'Наука', 450, 'Да', 
                 1200.50, '15.03.2021', 'Чек №1234', 'Учебник')),
    assertz(book(1002, 'Сидоров А.А.', 'История России', '94(47)', 
                 'Общественно-политическая', 'Санкт-Петербург', 2019, 'Просвещение', 
                 320, 'Нет', 850.00, '20.01.2021', 'Накладная №567', 'Книга')),
    assertz(book(1003, 'Козлов В.В.', 'Высшая математика', '51', 'Техническая', 
                 'Москва', 2021, 'Высшая школа', 600, 'Да', 1500.00, '10.09.2021', 
                 'Чек №5678', 'Учебник')),
    assertz(book(1004, 'Морозов Д.Д.', 'Современная физика', '53', 'Техническая', 
                 'Новосибирск', 2022, 'Наука', 380, 'Да', 2000.00, '05.02.2022', 
                 'Счет №901', 'Книга')),
    assertz(book(1005, 'Григорьев Е.Е.', 'Экономическая теория', '330', 
                 'Общественно-политическая', 'Москва', 2020, 'Экономика', 280, 
                 'Нет', 950.00, '12.05.2021', 'Чек №1122', 'Учебник')),
    assertz(book(1006, 'Коллектив авторов', 'Научный журнал "Физика" №3', '53', 
                 'Техническая', 'Москва', 2023, 'Наука', 120, 'Да', 500.00, 
                 '01.03.2023', 'Чек №4455', 'Периодическое издание')),
    
    assertz(reader(2001, 'Смирнов Алексей Иванович', 2000, 
                  'ул. Ленина, д.10, кв.5', '01.09.2022', 'Студент', 2, 'ИС-21', 
                  'Информатики', '+7-900-123-45-67')),
    assertz(reader(2002, 'Кузнецова Мария Петровна', 1999, 
                  'пр. Мира, д.25, кв.12', '15.09.2022', 'Студент', 3, 'ИС-31', 
                  'Информатики', '+7-900-234-56-78')),
    assertz(reader(2003, 'Попов Владимир Сергеевич', 1985, 
                  'ул. Садовая, д.5, кв.30', '01.02.2023', 'Преподаватель', 0, '', 
                  'Информатики', '+7-900-345-67-89')),
    assertz(reader(2004, 'Васильева Елена Дмитриевна', 1995, 
                  'ул. Цветочная, д.15, кв.8', '10.10.2022', 'Аспирант', 1, 'АС-11', 
                  'Физики', '+7-900-456-78-90')),
    assertz(reader(2005, 'Николаев Игорь Алексеевич', 1982, 
                  'ул. Рабочая, д.20, кв.45', '05.03.2023', 'Сотрудник', 0, '', 
                  'Администрация', '+7-900-567-89-01')),
    
    assertz(book_issue(2001, 1001, '10.09.2022', '24.09.2022')),
    assertz(book_issue(2001, 1003, '15.10.2022', '29.10.2022')),
    assertz(book_issue(2002, 1001, '05.11.2022', '19.11.2022')),
    assertz(book_issue(2002, 1002, '05.11.2022', '19.11.2022')),
    assertz(book_issue(2003, 1004, '20.02.2023', '20.02.2024')),
    assertz(book_issue(2004, 1005, '15.03.2023', '29.03.2023')),
    assertz(book_issue(2005, 1006, '01.04.2023', '')),
    assertz(book_issue(2001, 1005, '20.04.2023', '')), 
    
    write('Тестовые данные загружены!'), nl.


read_int(X) :-
    read_line_to_string(user_input, S),
    atom_number(S, X), !.
read_int(X) :-
    write('Ошибка! Введите целое число: '),
    read_int(X).


read_string(S) :-
    read_line_to_string(user_input, S).

% ============================================
% Описание функций меню
% ============================================

% 1. Добавление книги
menu_do(1) :-
    write('=== Добавление новой книги ==='), nl,
    write('Введите инвентарный номер: '),
    read_int(InvNum),
    write('Введите авторов: '),
    read_string(Authors),
    write('Введите название: '),
    read_string(Title),
    write('Введите раздел УДК: '),
    read_string(UDC),
    write('Введите раздел (Техническая/Общественно-политическая/...): '),
    read_string(Section),
    write('Введите место издания: '),
    read_string(Place),
    write('Введите год издания: '),
    read_int(Year),
    write('Введите издательство: '),
    read_string(Publisher),
    write('Введите количество страниц: '),
    read_int(Pages),
    write('Иллюстрированность (Да/Нет): '),
    read_string(Illustrated),
    write('Введите цену: '),
    read_string(PriceStr),
    atom_number(PriceStr, Price),
    write('Введите дату покупки (ДД.ММ.ГГГГ): '),
    read_string(PurchaseDate),
    write('Введите номер сопроводительного документа: '),
    read_string(DocNumber),
    write('Введите вид издания (Книга/Учебник/Брошюра/Периодическое издание): '),
    read_string(Type),
    
    assertz(book(InvNum, Authors, Title, UDC, Section, Place, Year, 
                 Publisher, Pages, Illustrated, Price, PurchaseDate, DocNumber, Type)),
    write('Книга успешно добавлена!'), nl, !.

% 2. Добавление читателя
menu_do(2) :-
    write('=== Добавление нового читателя ==='), nl,
    write('Введите номер читательского билета: '),
    read_int(CardNum),
    write('Введите ФИО: '),
    read_string(FullName),
    write('Введите год рождения: '),
    read_int(BirthYear),
    write('Введите адрес: '),
    read_string(Address),
    write('Введите дату записи (ДД.ММ.ГГГГ): '),
    read_string(RegDate),
    write('Введите вид (Студент/Аспирант/Преподаватель/Сотрудник): '),
    read_string(Category),
    write('Введите курс (0 если не студент/аспирант): '),
    read_int(Course),
    write('Введите номер группы (пустая строка если нет): '),
    read_string(GroupNum),
    write('Введите факультет: '),
    read_string(Faculty),
    write('Введите телефон: '),
    read_string(Phone),
    
    assertz(reader(CardNum, FullName, BirthYear, Address, RegDate, 
                   Category, Course, GroupNum, Faculty, Phone)),
    write('Читатель успешно добавлен!'), nl, !.

% 3. Выдача книги читателю
menu_do(3) :-
    write('=== Выдача книги читателю ==='), nl,
    write('Введите номер читательского билета: '),
    read_int(CardNum),
    (   reader(CardNum, _, _, _, _, _, _, _, _, _) ->
        write('Введите инвентарный номер книги: '),
        read_int(InvNum),
        (   book(InvNum, _, _, _, _, _, _, _, _, _, _, _, _, _) ->
            write('Введите дату выдачи (ДД.ММ.ГГГГ): '),
            read_string(IssueDate),
            assertz(book_issue(CardNum, InvNum, IssueDate, '')),
            write('Книга выдана!'), nl
        ;
            write('Ошибка: книга с таким номером не найдена!'), nl
        )
    ;
        write('Ошибка: читатель с таким номером не найден!'), nl
    ), !.

menu_do(4) :-
    write('=== Возврат книги ==='), nl,
    write('Введите номер читательского билета: '),
    read_int(CardNum),
    write('Введите инвентарный номер книги: '),
    read_int(InvNum),
    
    (   book_issue(CardNum, InvNum, IssueDate, '') ->
        write('Введите дату возврата (ДД.ММ.ГГГГ): '),
        read_string(ReturnDate),
        retract(book_issue(CardNum, InvNum, IssueDate, '')),
        assertz(book_issue(CardNum, InvNum, IssueDate, ReturnDate)),
        write('Книга возвращена!'), nl
    ;
        write('Ошибка: активная выдача не найдена!'), nl
    ), !.

% 5. Просмотр всех книг
menu_do(5) :-
    write('=== Список всех книг ==='), nl, nl,
    findall(_, (book(InvNum, Authors, Title, UDC, Section, Place, Year, 
                     Publisher, Pages, Illustrated, Price, _, _, Type),
                write('Инв.№: '), write(InvNum), nl,
                write('Авторы: '), write(Authors), nl,
                write('Название: '), write(Title), nl,
                write('УДК: '), write(UDC), nl,
                write('Раздел: '), write(Section), nl,
                write('Место: '), write(Place), nl,
                write('Год: '), write(Year), nl,
                write('Издательство: '), write(Publisher), nl,
                write('Страниц: '), write(Pages), nl,
                write('Иллюстрации: '), write(Illustrated), nl,
                write('Цена: '), write(Price), nl,
                write('Вид: '), write(Type), nl,
                write('------------------------'), nl),
            _),
    nl, !.

% 6. Просмотр всех читателей
menu_do(6) :-
    write('=== Список всех читателей ==='), nl, nl,
    findall(_, (reader(CardNum, FullName, BirthYear, Address, RegDate, 
                       Category, Course, GroupNum, Faculty, Phone),
                write('Билет №: '), write(CardNum), nl,
                write('ФИО: '), write(FullName), nl,
                write('Год рождения: '), write(BirthYear), nl,
                write('Адрес: '), write(Address), nl,
                write('Дата записи: '), write(RegDate), nl,
                write('Категория: '), write(Category), nl,
                write('Курс: '), write(Course), nl,
                write('Группа: '), write(GroupNum), nl,
                write('Факультет: '), write(Faculty), nl,
                write('Телефон: '), write(Phone), nl,
                write('------------------------'), nl),
            _),
    nl, !.

% 7. Все книги взятые читателем
menu_do(7) :-
    write('=== Книги, взятые читателем ==='), nl,
    write('Введите номер читательского билета: '),
    read_int(CardNum),
    (   reader(CardNum, FullName, _, _, _, _, _, _, _, _) ->
        write('Читатель: '), write(FullName), nl, nl,
        findall(_, (book_issue(CardNum, InvNum, IssueDate, ReturnDate),
                    book(InvNum, Authors, Title, _, _, _, _, _, _, _, _, _, _, _),
                    write('Инв.№: '), write(InvNum),
                    write(' | Книга: '), write(Title),
                    write(' | Авторы: '), write(Authors), nl,
                    write('   Выдана: '), write(IssueDate),
                    (   ReturnDate = '' ->
                        write(' | Статус: НЕ ВОЗВРАЩЕНА')
                    ;
                        write(' | Возвращена: '), write(ReturnDate)
                    ),
                    nl, nl),
                _),
        write('------------------------'), nl
    ;
        write('Читатель не найден!'), nl
    ), !.

% 8. Все читатели взявшие/имеющие на руках книгу
menu_do(8) :-
    write('=== Читатели, бравшие книгу ==='), nl,
    write('Введите инвентарный номер книги: '),
    read_int(InvNum),
    (   book(InvNum, _, Title, _, _, _, _, _, _, _, _, _, _, _) ->
        write('Книга: '), write(Title), nl, nl,
        findall(_, (book_issue(CardNum, InvNum, IssueDate, ReturnDate),
                    reader(CardNum, FullName, _, _, _, Category, _, _, _, _),
                    write('Билет №: '), write(CardNum),
                    write(' | Читатель: '), write(FullName),
                    write(' ('), write(Category), write(')'), nl,
                    write('   Выдана: '), write(IssueDate),
                    (   ReturnDate = '' ->
                        write(' | Статус: НА РУКАХ')
                    ;
                        write(' | Возвращена: '), write(ReturnDate)
                    ),
                    nl, nl),
                _),
        write('------------------------'), nl
    ;
        write('Книга не найдена!'), nl
    ), !.

% 9. Удаление книги с каскадным удалением о выдаче данной книги
menu_do(9) :-
    write('=== Удаление книги ==='), nl,
    write('Внимание! Вместе с книгой будут удалены все записи о её выдаче!'), nl,
    write('Введите инвентарный номер книги: '),
    read_int(InvNum),
    (   book(InvNum, _, Title, _, _, _, _, _, _, _, _, _, _, _) ->
        write('Удаляется книга: '), write(Title), nl,
        write('Подтвердите удаление (1- Да/0 - Нет): '),
        read_int(Confirm),
        (   Confirm = 1 ->
            retractall(book_issue(_, InvNum, _, _)),
            retractall(book(InvNum, _, _, _, _, _, _, _, _, _, _, _, _, _)),
            write('Книга и все связанные записи о выдаче удалены!'), nl
        ;
            write('Удаление отменено.'), nl
        )
    ;
        write('Книга с таким номером не найдена!'), nl
    ), !.

% 10. Удаление читателя с каскадным удалением записей о выданных ему книгах
menu_do(10) :-
    write('=== Удаление читателя ==='), nl,
    write('Внимание! Вместе с читателем будут удалены все записи о выдаче ему книг!'), nl,
    write('Введите номер читательского билета: '),
    read_int(CardNum),
    (   reader(CardNum, FullName, _, _, _, _, _, _, _, _) ->
        write('Удаляется читатель: '), write(FullName), nl,
        write('Подтвердите удаление (1 - Да/0 - Нет): '),
        read_int(Confirm),
        (   Confirm = 1 ->
            retractall(book_issue(CardNum, _, _, _)),
            retractall(reader(CardNum, _, _, _, _, _, _, _, _, _)),
            write('Читатель и все связанные записи о выдаче удалены!'), nl
        ;
            write('Удаление отменено.'), nl
        )
    ;
        write('Читатель с таким номером не найден!'), nl
    ), !.


% 11. Поиск книг по разделу (поиск по подстроке)
menu_do(11) :-
    write('=== Поиск книг по разделу ==='), nl,
    write('Введите часть названия либо полное название раздела: '),
    read_string(SubSection),
    nl,
    write('Книги, содержащие "'), write(SubSection), write('" в разделе:'), nl, nl,
    (   book(InvNum, Authors, Title, _, SectionDB, _, _, _, _, _, _, _, _, _),
        sub_string(SectionDB, _, _, _, SubSection),
        write('Инв.№: '), write(InvNum),
        write(' | '), write(Title),
        write(' | '), write(Authors), nl,
        write('  Раздел: '), write(SectionDB), nl,
        fail
    ;
        write('------------------------'), nl
    ), !.

% 12. Просмотр не возвращённых книг
menu_do(12) :-
    write('=== Активные выдачи (книги на руках) ==='), nl, nl,
    (   book_issue(CardNum, InvNum, IssueDate, ''),
        reader(CardNum, FullName, _, _, _, _, _, _, _, _),
        book(InvNum, _, Title, _, _, _, _, _, _, _, _, _, _, _),
        write('Читатель: '), write(FullName),
        write(' (билет №'), write(CardNum), write(')'), nl,
        write('Книга: '), write(Title),
        write(' (инв.№ '), write(InvNum), write(')'), nl,
        write('Дата выдачи: '), write(IssueDate), nl,
        write('------------------------'), nl,
        fail
    ;
        write('Поиск завершён.'), nl
    ), !.
% 0. Выход из программы
menu_do(0) :-
    write('Выход из программы...'), nl,
    retractall(book(_, _, _, _, _, _, _, _, _, _, _, _, _, _)),
    retractall(reader(_, _, _, _, _, _, _, _, _, _)),
    retractall(book_issue(_, _, _, _)).

% default
menu_do(_) :-
    write('Неверный пункт меню! Попробуйте снова.'), nl.

% ============================================
% Меню
% ============================================
main :-
    write('========================================'), nl,
    write('  БАЗА ДАННЫХ БИБЛИОТЕКИ ИНСТИТУТА'), nl,
    write('========================================'), nl,
    write('Инициализация тестовых данных...'), nl,
    init_data, nl,
    repeat,
        write('========================================'), nl,
        write('Меню программы:'), nl,
        write('1  - Добавление книги'), nl,
        write('2  - Добавление читателя'), nl,
        write('3  - Выдача книги читателю'), nl,
        write('4  - Возврат книги'), nl,
        write('5  - Просмотр всех книг'), nl,
        write('6  - Просмотр всех читателей'), nl,
        write('7  - Просмотр книг читателя'), nl,
        write('8  - Просмотр читателей книги'), nl,
        write('9  - Удаление книги'), nl,
        write('10 - Удаление читателя'), nl,
        write('11 - Поиск книг по разделу'), nl,
        write('12 - Активные выдачи (книги на руках)'), nl,
        write('0  - Выход из программы'), nl,
        write('========================================'), nl,
        write(' > '), read_int(I),
        menu_do(I),
        I = 0, !; true.
