
### **CI/CD** asoslari
**CI/CD** – bu dasturiy ta'minotni o'zgartirishni tez-tez va ishonchli tarzda kengaytirish imkonini beruvchi prinsiplar va amaliyotlar to'plami.

**CI/CD** dan foydalanish sabablari:
- Jamoaviy ishlab chiqish;
- Dasturiy ta'minotning uzoq ishlash sikli;
- Reliz siklining qisqarishi;
- Katta tizimlarni kengaytirish va sinovdan o'tkazishda qiyinchilik;
- Inson omili.

**CI/CD** pipeline – bu ombordagi kodning ma'lum bir versiyasi uchun harakatlar (skriptlar) ketma-ketligi bo'lib, u o'zgartirishlar kiritilganda avtomatik ravishda ishga tushadi.

### **CI** asoslari

**Cl** (Continuous Integration) – so'zma-so'z "uzluksiz integratsiya" deb tarjima qilinadi
Bunda ilova kodining alohida qismlarini o’zaro integratsiyalash nazarda tutiladi.
**CI** odatda quyida tavsiflangan ikkita vazifani bajaradi.

- BUILD
    - Kodning umuman yig’ilishini tekshiramiz;
    - Keyingi bosqichlar uchun artefaktlarni tayyorlaymiz.

- TEST
    - Kodstayl testlari;
    - Modul testlari;
    - Integratsiya testlari;
    - Sizda mavjud bo'lgan boshqa testlar;
    - Testlar haqida hisobotlar.

### CD asoslari

**CD** (Continuous Delivery) – uzluksiz integratsiyaning kengaytmasi hisoblanadi, chunki u yig’ish bosqichidan keyin barcha kod o'zgarishlarini sinov va/yoki ishlab chiqarish muhitiga avtomatik ravishda kengaytiradi.
**CD** quyida tavsiflangan vazifalarni bajarishi mumkin.

- PUBLISH (kengaytirish uchun doker ishlatiladigan holda):
    - konteynerlarning obrazlarini yig'amiz;
    - Obrazlarni keyinchalik kengaytirish uchun oladigan joyga push qilamiz.
- UPDATE CONFIGS:
  - Mashinalardagi konfiguratsiyani yangilaymiz.
- DEPLOY STAGING:
    - Qo'lda testlar, QA va boshqa avtomatlashtirilmagan tekshiruvlar uchun test muhitini kengaytirish;
    - CI bosqichlaridan muvaffaqiyatli o’tilgandan so'ng qo'lda yoki avtomatik ravishda ishga tushirilishi mumkin.
- DEPLOY PRODUCTION:
    - Tizimning yangi versiyasini “prodakshn”ga kengaytiramiz;
    - Ushbu bosqichni avtomatik ravishda emas, balki qo'lda ishga tushirish tavsiya etiladi;
    - Xohishga ko’ra, uni faqat omborning ma'lum bir tarmog’i uchun sozlash mumkin (master, release va boshqalar).






### Part 1. **gitlab-runner** ni sozlash
**== Topshiriq ==**

##### *Ubuntu Server 22.04 LTS* virtual mashinasini ko’taring.
![alt text](screenshot/01/1.png)

##### Virtual mashinaga **gitlab-runner** yuklab oling va o'rnating.**

Avval gitlab runner repository qushamiz : 

curl -L https://packages.gitlab.com/install/repositories/runner/gitlab-runner/script.deb.sh | sudo bash


Gitlab runner o'rnatish : 
sudo apt-get install gitlab-runner -y


Xizmatni yoqish va ishlatish : 

#
sudo systemctl enable gitlab-runner    
sudo systemctl start gitlab-runner
#

![alt text](screenshot/01/2.png)

gitlab register qilish : 

![alt text](screenshot/01/3.png)




### Part 2. Yig'ish 
*DO* papkasidan dasturni tuzish uchun **CI** uchun bosqich yoz.

_.gitlab-ci.yml_ faylida code-samples papkasidan meyk fayli orqali tuzishni boshlash bosqichini qo'sh.

Tuzishdan keyin olingan fayllar (artefaktlar) 30 kundan keyin o'chiriladigan istalgan katmandagi saqlanadigan.

![alt text](screenshot/02/1.png)
![alt text](screenshot/02/2.png)





### Part 3. Kodstayl testi

**== Topshiriq ==**

#### Kodstayl skriptini (*clang-format*) ishga tushiradigan **CI** uchun bosqich yozing.

##### Agar kodstayl o'tmagan bo'lsa, payplaynni "feyl" qiling.

##### Payplaynda *сlang-format* utilitaning chiqishini aks ettiring.

![alt text](screenshot/03/1.png)

![alt text](screenshot/03/3.png)





### Part 4. Integratsiya testlari
**== Topshiriq ==**

#### Xuddi shu **CI** bosqichini yozing, ki, u integratsiya testlarini ishga tushursin.

##### code-samples papkasidagi loyiha uchun o'z vaqtida integratsiya testlarini yozing. Testlar har qanday tilda (c, bash, python va boshqalar.) yozilishi va tuzilgan dasturni turli holatlarda uning ishlashini tekshirish uchun chaqirishi mumkin.

##### Kodstaylni yig'ish va sinovdan o'tkazish muvaffaqiyatli bo'lsagina, ushbu bosqichni avtomatik ravishda ishga tushiring.

##### Agar testlardan o'tilmagan bo'lsa, payplaynni "feyl" qiling.

##### Payplaynda integratsiya testlaridan o'tilganlik / muvaffaqiyatsiz bo'lganlik bo'yicha chiqishni aks ettiring.

![alt text](screenshot/04/1.png)
![alt text](screenshot/04/2.png)
![alt text](screenshot/04/3.png)
![alt text](screenshot/04/4.png)


### Part 5. Deploy bosqichi
**== Topshiriq ==**

#### Loyihani boshqa virtual mashinaga "kengaytiradigan" **CD** uchun bosqich yozing.

##### Oldingi barcha bosqichlar muvaffaqiyatli bo'lishi sharti bilan ushbu bosqichni qo'lda ishga tushiring.

##### **ssh** va **scp** foydalanib, yig’ishdan so'ng olingan fayllarni (artefaktlar) ikkinchi virtual mashinaning */usr/local/bin* direktoriyasiga ko'chiruvchi bash skriptini yozing.

##### _.gitlab-ci.yml_ faylida yozma skriptni ishga tushirish bosqichini qo'shing.**

##### Xato holatida, payplaynni "feyl" qiling.*

![alt text](screenshot/05/1.png)
![alt text](screenshot/05/2.png)




### Part 6. Qo'shimcha. Bildirishnomalar

**== Topshiriq ==**

#### **Telegram** “[sizning nickname] D06 CI/CD” nomli bot orqali payplaynning muvaffaqiyatli/muvaffaqiyatsiz bajarilganligi haqida bildirishnoma sozlang.


![alt text](screenshot/06/1.png)
![alt text](screenshot/06/2.png)
![alt text](screenshot/06/3.png)