clc
clear

% Kullanıcıdan x ve terim sayısı alma
x = input('x degerini gir: ');
n = input('Terim sayisini gir: ');

% Taylor sonucu
toplam = 0;

% Taylor serisi hesaplama
for k = 0:n
    toplam = toplam + x^k/factorial(k);
end

% Gerçek değer
gercek = exp(x);

% Sonuçları yazdırma
disp(['Taylor sonucu: ', num2str(toplam)])
disp(['Gercek exp(x): ', num2str(gercek)])

% Grafik için x değerleri
xg = -2:0.1:2;

% Gerçek grafik
yg = exp(xg);

% Taylor grafik
yt = 0;
for k = 0:n
    yt = yt + xg.^k/factorial(k);
end

% Grafik çizme
plot(xg,yg,'b')
hold on
plot(xg,yt,'r--')
legend('Gercek e^x','Taylor yaklasimi')
xlabel('x')
ylabel('f(x)')
grid on