
set fit quiet # Не варто засмічувати вікно повідомлень в texstudio
#set fit logfile fitsript
set ang deg # За замовчуванням gnuplot працює з радіанами
f(x)=a*(cos(x-b))**2+c #Поради описані нижче не стосуються лінійних наближень
c=10 дуже бажано задати початкові параметри якомога ближчими до реальності
a=35
b=30

set fit nolog # Нам не цікаві логи для кожно го параметра окремо
fit f(x) ARG1 u 1:2:3:4 xyerrors via b # Інколи покрокова апроксимаціє дає адекватніший результат
fit f(x) ARG1 u 1:2:3:4 xyerrors via a # Я б радив починати з найбільш непевного параметра, в даному випадку це b
fit f(x) ARG1 u 1:2:3:4 xyerrors via c
set fit logfile default # нас цікавить загальний лог
fit f(x) ARG1 u 1:2:3:4 xyerrors via a,b,c


set print ARG2
print "a", "b", "c", "aerr", "berr", "cerr"
print a, b, c, a_err, b_err, c_err
set print
