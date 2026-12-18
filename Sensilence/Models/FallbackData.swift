import Foundation

struct FallbackData {
    struct FallbackSong {
        let id: String
        let title: String
        let trackNumber: Int
        let coverUrl: String?
        let audioUrl: String?
        let karaokeAudioUrl: String?
        let lyrics: String?
        let band: Band
        let albumSlug: String
        var videoUrl: String? = nil
        var youtubeVideoId: String? = nil
    }

    struct FallbackAlbum {
        let id: String
        let slug: String
        let category: AlbumCategory
        let title: String
        let band: Band
        let coverUrl: String?
        let sortOrder: Int
        let songs: [FallbackSong]
    }

    static let albums: [FallbackAlbum] = [
        FallbackAlbum(
            id: "album_lp",
            slug: "vidchuttya-tyshi-lp",
            category: .SENSE_OF_SILENCE_LP,
            title: "Відчуття.Тиші LP",
            band: .SENSE_OF_SILENCE,
            coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
            sortOrder: 0,
            songs: [
                FallbackSong(
                    id: "song_lp_1",
                    title: "Зима",
                    trackNumber: 1,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/rejj8j70vfrqkhx/vidchuttjatishi_zima.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/euliunjj8jq8yk5m3km6r/zima-instrumental.mp3?rlkey=02qaic58nvwya0qhun396yz7a&st=bza11jfz&raw=1",
                    lyrics: """
                    Барвисті бліки на волоссі
                    Розмокнуть, зникнуть, не збудуться.
                    Папером потоки каламутності,
                    Що душать надміром відсутності.
                    Каміння – насіння неживої вроди
                    Стираю до крові, фарбую сходи.
                    В повітрі розбите сяйво води,
                    Не зможу, не встигну, повернуся туди!

                    Приспів:
                    Де так сяють в липні сонечки мої-мої,
                    Де зникає день, народжує нові рядки,
                    Де немає болю і завжди весна твоя,
                    Я повернуся туди! Я знайду слова,
                    Що зруйнують відстань, знищать прірви лід,
                    І теплом овіє, і врятує світ твоя краса,
                    Не від страху і не болісна сльоза,
                    Я забуду все, чим жиє тут моя душа...
                    Зима... Зима... Зима... Зима...

                    На сонці застигнуть останні,
                    Під ранок їх також не стане,
                    І хвилі шепочуть: Незнайдене згуби!
                    Замучать, задушать і винесуть туди!

                    Приспів.

                    Зима... Зима... Зима... Зима...
                    Зимна... Зима... Зимна... Зимна...
                    Зима... Зима... Зима... Зима...

                    Приспів.
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_2",
                    title: "Noli Respicere",
                    trackNumber: 2,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/21fq52yct8doqcs/vidchuttjatishi_noli_respicere.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/xi2f1gmkomlyc1m59ljsi/noli-respicere-instrumental.mp3?rlkey=8yl477j1lu4g3zt9me4cjv5en&st=n9sf8z3z&raw=1",
                    lyrics: """
                    Приспів:
                    Просто іди... Пробач за все... |
                    Забудь мене... Не обертайся... |
                    Просто іди... Пробач за все... |
                    Забудь мене...                 | (2)

                    Гортав думками вікон лід,
                    Морозну тугу скла,
                    Тепла палкого сивий слід,
                    Розчинений в роках.
                    У кожнім подиху слова,
                    Невчасної зими:
                    "Твого майбутнього нема,
                    Ти тільки зазирни..."
                    Я бачу морок, бачу біль,
                    Порожніх слів вторинність значень,
                    Глевких думок жадану цвіль,
                    Але тебе я там не бачу...
                    Я бачу морок, бачу біль,
                    Порожніх слів вторинність значень,
                    Глевких думок жадану цвіль,
                    Але тебе я там...

                    Приспів.

                    Мій спомин – засіб вороття,
                    Неспокою собі,
                    За мить перетворив життя
                    На хрестоматію фігні.
                    Я не спалю себе у грі
                    За право бути злим,
                    Зі спокоєм на самоті
                    Я знищу люті тлін,
                    Де бачив морок, бачив біль,
                    Порожніх слів вторинність значень,
                    Глевких думок жадану цвіль,
                    Але тебе я там не бачив...
                    Я бачив морок, бачу біль,
                    Порожніх слів вторинність значень,
                    Глевких думок жадану цвіль,
                    Але тебе я там...
                    Я бачу морок, бачу біль,
                    Порожніх слів вторинність значень,
                    Глевких думок жадану цвіль,
                    Але тебе я там не бачу...
                    Я бачу морок, бачу біль,
                    Порожніх слів вторинність значень,
                    Глевких думок жадану цвіль,
                    Але тебе я там...

                    То іній сумніву в очах,
                    Вій тривожний змах,
                    Печатка болю на вустах
                    Залишить солі смак,
                    Диких снів застигла мить
                    Розіб'ється в мені,
                    Ненависть у колисці спить
                    І плаче уві сні...
                    Я бачу сонце, бачу сміх,       |
                    Я бачу, ти від щастя плачеш    |
                    Зника зими підступний сніг,    |
                    Але себе я там не бачу...      | (2)

                    Але себе я там не бачу...      | (4)
                    Але себе я там!

                    Приспів. (2)

                    Не обертайся! Не обертайся!
                    Не обертайся!

                    Гортав думками вікон лід,
                    Морозну тугу скла,
                    Тепла палкого сивий слід,
                    Розчинений в роках.
                    У кожнім подиху слова,
                    Невчасної зими:
                    "Твого майбутнього нема,
                    Ти тільки..."
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_3",
                    title: "Востаннє",
                    trackNumber: 3,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/rkyxorqro17mmpg/vidchuttjatishi_vostann.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/u0oz4kos3nxoxq5odlcq5/vostannye-instrumental.mp3?rlkey=2xr504yf58gwmjm61z0gyyl6o&st=flaj43o2&raw=1",
                    lyrics: """
                    В тобі і в собі наяву й уві сні шукав...
                    У дивних словах, у власних думках блукав...
                    Дивні сади, мертві мости за собою лишав...
                    Пив зорі рясні, де серед них ти – не знав!..

                    В моїм забутті
                    Я бачу безодню і небо...
                    Там ми є разом,
                    Ми тільки удвох... Не треба!
                    Сни, силуети:
                    То є неважливе для тебе!
                    І пальці, і губи,
                    Ранені серця окремо!

                    То губи шукають твої крила...
                    У погляді сірому біль бринить...
                    У серці чужа любов, я вірю...
                    Залишся зі мною хоча б на мить...

                    Стій! То губи шукають твої крила.
                    Стій! У погляді сірому біль бринить.
                    Стій! У серці чужа любов, я вірю.
                    Стій! Залишся зі мною хоча б на мить.
                    Шепоче кохання: "Востаннє, востаннє..." | (2)

                    Відчай і біль мою отруїли тишу...
                    Я вже не твій, а ти не зі мною більше...
                    Кляті думки вбиваю, в кров тіло розбивши...
                    Ти вмерла в мені, а я буду жити навіщо?..

                    Стій! То губи шукають твої крила.       |
                    Стій! У погляді сірому біль бринить.    |
                    Стій! У серці чужа любов, я вірю.       |
                    Стій! Залишся зі мною хоча б на мить.   | (2)

                    Шепоче кохання: "Востаннє, востаннє..." | (2)

                    Стій! Стій!
                    Стій! То губи шукають твої крила.       |
                    Стій! У погляді сірому біль бринить.    |
                    Стій! У серці чужа любов, я вірю.       |
                    Стій! Залишся зі мною хоча б на мить.   | (2)

                    Шепоче кохання: "Востаннє, востаннє..." | (2)
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_4",
                    title: "Смак Мого Забуття",
                    trackNumber: 4,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/qr89gp2hbz625r8/v_dchuttya_tish_smak_mogo_zabuttya.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/ffprxzqedho8sw4nmykr2/smak-mogo-zabuttya-instrumental.mp3?rlkey=2946jzrgfirei37nm4ziolmv0&st=yb7spjql&raw=1",
                    lyrics: """
                    Ти - смак мого забуття!  | (2)

                    Мій подих рветься, б'ється гнів,
                    Та не зірветься жодне з слів,
                    Ти увійдеш в обійми погляду.
                    Без тебе тане кожна ніч,
                    Ти сі змінила, в тому й річ,
                    Мені, лишаючи лиш спогади...

                    Приспів:
                    Ти можеш бути чужою...
                    Ти можеш стати моєю...
                    Ти можеш бути дуже чужою...
                    Ти можеш стати...
                    І тільки ти і я! Ти і я!
                    Моя! Моя!
                    Ти і я! Ти і я!
                    Моя! Моя! Моя! Моя...
                    Ти - смак мого забуття!  | (2)

                    Замерзли риси губ твоїх,
                    Завмер навіки ніжний сміх,
                    Цілунок твій – ґенеза холоду...
                    І пальці линуть до тепла,
                    Жевріючи тремтить зола,
                    Що мить тому горіла полум'ям.

                    Приспів.

                    Ховатимусь, тікатиму,
                    Не пам'ятаючи облич,
                    У сонці зникатиму,
                    За спиною лишивши ніч...
                    Я тільки хотів бути у тебе...
                    Я тільки хотів до неба...
                    Я тільки хотів на все життя...
                    І тільки...
                    І тільки ти і я! Ти і я! |
                    Моя! Моя!                |
                    Ти і я! Ти і я!          |
                    Моя! Моя! Моя! Моя...    | (2)

                    Ти - смак мого забуття!  | (2)

                    Ти - смак мого забуття...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_5",
                    title: "Промені",
                    trackNumber: 5,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/km6ghrarkxtmh8d/v_dchuttya_tish_promen.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/m1pfhbj5d9sa7cb7hlmb0/promeni-instrumental.mp3?rlkey=2usoa2uch57197gjjxeo337at&st=ssb9krxq&raw=1",
                    lyrics: """
                    Все, розірване все, зруйноване вщент,
                    Той самий момент, коли зникає небо!
                    Ми дійшли до весни з тобою удвох,
                    Лишився лиш крок – ми вище схеми.
                    Там, все було лиш там, між зібганих меж,
                    І темрява теж прострелить скроню,
                    Світ зникає під лід, без зайвих зусиль
                    Шліфуєш свій штиль подачі болю...

                    Приспів:
                    Стираю і спалюю, лишаю між нами лиш попіл...
                    Не бійся! Зажди...
                    Я все можу почути, все можу пробачити...
                    Хоч боюся, що це все назавжди!
                    У променях все зникає і я втрачаю зір,
                    І в сонця тебе не має, ти линеш вище гір...
                    Я жодних слів не вартий, хоч спробуй, поясни.
                    Повір, ми будем разом, допоки я бачу сни...

                    Ніч засліплює, ніч лишає без слів,
                    Знайомий мотив прорве судини...
                    Страх від крапель в руках, від слабості в них,
                    Повір, я - не псих, я просто дивний...
                    Біль, б'ється мій біль двічі у такт,
                    Сприймаю, як факт, з відлунням подих.
                    Знов слухаю кров, тремтіння в словах,
                    І клинить в думках, я - собі ворог!

                    Приспів.

                    Звук стікає до рук, розпечена ртуть
                    Спотворює суть моєї втрати...
                    Час, що винищив нас, в долонях несу,
                    Тобою засуджений до страти...
                    У променях все зникає і я втрачаю зір,
                    І в сонця тебе не має, ти линеш вище гір...
                    Я жодних слів не вартий, хоч спробуй, поясни.
                    Повір, ми будем разом, допоки я бачу сни...

                    Промені навесні - я у них заживо згоряю!
                    Болю сніг, я не зміг жити, де я тебе не маю!
                    Промені навесні - я у них заживо згоряю!
                    Болю сніг, я не зміг жити, де я тебе не маю...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_6",
                    title: "Безодня",
                    trackNumber: 6,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/lomxsrjdwwu9nx1/v_dchuttya_tish_bezodnya.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/049jysojnhqdfmfzme004/bezodnya-instrumental.mp3?rlkey=nyx1fsncxnhbok47xv20megxt&st=kp53mwn0&raw=1",
                    lyrics: """
                    Спи в мені, моя жива безодня...
                    Спи й не бійсь, ще дихаю сьогодні...
                    Погляд твій слова на стелі пише,
                    Я ж сліпий й німий у нашій тиші...
                    Час не став стирати знаки з тіла,
                    Обіймав допоки не знесилив,
                    А, коли за склом не стало ночі,
                    Він пустив свій біль у мої очі...

                    Вбивай мене.. Вбивай мене...
                    Стирай мене... Стирай мене...
                    Катуй мене... Катуй мене завжди,
                    Не хочу бути іншим!..
                    Тримай себе... Тримай себе...
                    Кохай себе... Кохай себе...
                    Кричи в себе...
                    Кричи про мене всім...
                    Кого ти хочеш більше?..

                    Спи в мені, моя жива безодня,
                    Не вбивай себе тупим безсонням,
                    Ти сама ще житимеш, ти – вічна,
                    Хоч забудеш все, що стало звичним...

                    Вбивай мене.. Вбивай мене...
                    Стирай мене... Стирай мене...
                    Катуй мене... Катуй мене завжди,
                    Не хочу бути іншим!..
                    Тримай себе... Тримай себе...
                    Кохай себе... Кохай себе...
                    Кричи в себе...
                    Бреши про мене всім...
                    Кого ти хочеш більше?..

                    Ми удвох дійшли до снів жаданих,
                    Ти смієшся, я ховаю рани,
                    А, коли ти знов відкриєш очі,
                    Мої згаснуть - я віддам їх ночі...

                    Вбивай мене.. Вбивай мене...
                    Стирай мене... Стирай мене...
                    Катуй мене... Катуй мене завжди,
                    Не хочу бути іншим!..
                    Тримай себе... Тримай себе...
                    Кохай себе... Кохай себе...
                    Кричи в себе...
                    Бреши про мене всім...
                    Кого ти хочеш більше?..
                    Бреши про мене всім...
                    Кого ти хочеш, хочеш,
                    Хочеш, хочеш...
                    Бреши! Бреши! Бреши! Бреши! Бреши!
                    Бреши! Бреши! Бреши! Бреши! Бреши!
                    Бреши про мене всім...
                    Кого ти хочеш?..
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_7",
                    title: "Не край",
                    trackNumber: 7,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/9aotpzh7bih21sz/v_dchuttya_tish_ne_kraj.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/4cmmdixmug3wynex4d69y/ne-kraj-instrumental.mp3?rlkey=pqq4ox78e6yjtqkk9k4flrqaj&st=nes1z6d8&raw=1",
                    lyrics: """
                    Пусти...
                    Немає шансу довести,
                    Що не встигають прорости
                    Вслід за тобою сни мої...
                    Тікай
                    В свою несхожість, в небокрай,
                    Я залишаюсь... Ти рушай!
                    Я буду поруч – Зви!

                    Все з півночі вітер принесе,
                    Все, що забуте, тільки це
                    Навмисне я лишав у тебе!
                    Ні! Я не благаю – Не жени!
                    Я не ридаю, сльози ті
                    Мені той дощ віддав...

                    Я не буду, я не стану
                    Меншим злом, щоб обирала ти,
                    Ти! Це тільки ти лишила,
                    В мені сонце заховала...

                    Це не край... Це ще не край...
                    Ти не зникай,
                    Мені не край ти серце!..

                    Я не буду, я не стану
                    Меншим злом, щоб обирала ти,
                    Ти! Це тільки ти лишила,
                    В мені сонце заховала...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_8",
                    title: "Знову Страх",
                    trackNumber: 8,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/q8fajbsf4mei35s/v_dchuttya_tish_znovu_strah.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/xaqk1s34gw0t151whfm8s/znovu-strakh-instrumental.mp3?rlkey=ybii7mbqj9p3im5ymzthlhw1i&st=yz3d9hke&raw=1",
                    lyrics: """
                    Я так хочу
                    Забутися в світі твоїх снів...
                    Я так хочу
                    Захлинутися в вирі твоїх злив...
                    Я так прагну
                    Розлитися по губах,
                    Мізер правди,
                    Розсиплеться знову страх...

                    Приспів:
                    Зникає!
                    Немає у розмаї краю!
                    Останнє розтане
                    Там, де нас не стане!
                    Зникає!
                    Немає у розмаї краю!
                    Останнє розтане
                    Там, де нас не стане!
                    Йди сюди... Йди сюди... |
                    Іди сюди до мене...     | (2)

                    Я так вірю,
                    Що буде все навпаки...
                    Вже не мрію,
                    Живу, як ти, уві сні...
                    Темно – чемно
                    Загублюся в твоїх степах...
                    Трохи тепло,
                    Вертається знову страх...

                    Приспів.

                    Тиша дише
                    І плавиться льоду смак,
                    Прошу, лиши
                    Мене самого - знову, страх...

                    Приспів.

                    Я знаю, немає,
                    Немає у розмаї краю!
                    Я точно знаю!
                    Останнє розтане!
                    Назавжди розтане!
                    Розтане там, де нас не стане!
                    Немає у розмаї краю!
                    Останнє розтане
                    Там, де нас не стане!
                    Йди сюди... Йди сюди...
                    Іди сюди до мене...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_9",
                    title: "Навпіл",
                    trackNumber: 9,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/vdks9vbgxpagu3l/vidchuttjatishi_navpil.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/e1dbm0frvjjvxp9nym9u1/navpil-instrumental.mp3?rlkey=x3hou4w3ndhfp6yelul66dtx1&st=v7setw7k&raw=1",
                    lyrics: """
                    Невчасний
                    У кожному своєму подиху
                    За потягом...
                    Неясно,
                    Для чого все це було,
                    Для кого зруйновано?
                    Повернусь, я повернусь
                    Туди, де кожна мить
                    Так щемить...
                    І я не бачу снів,
                    Зайвих слів,
                    І тільки я живу розділю...

                    Чужі на мить
                    Зустрічаються погляди,
                    Не відведи...
                    Мої
                    Тобі не потрібні емоції
                    До сонця...
                    І я один
                    Між сотні стін,
                    Там, де панує скрізь
                    Холод криць
                    І я не бачу снів,
                    Зайвих слів,
                    І тільки я живу розділю...
                    Навпіл кожне зі слів! |
                    Навпіл кожну зі злив! |
                    Навпіл кожен зі снів! |
                    Кожен із них!         |
                    Кожен із них усіх!    | (2)

                    Повернусь, я повернусь
                    Туди, де кожна мить
                    Так щемить...
                    І я не бачу снів,
                    Зайвих слів,
                    І тільки я живу розділю...
                    Навпіл кожне зі слів! |
                    Навпіл кожну зі злив! |
                    Навпіл кожен зі снів! |
                    Кожен із них!         |
                    Кожен із них усіх!    | (2)
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_10",
                    title: "Зап'ястя",
                    trackNumber: 10,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/10z7nl8nrs31cx0/v_dchuttya_tish_zapyastya.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/d0w70g2t1gppux6w4rn6t/zapyastya-instrumental.mp3?rlkey=edmmhpg7h50bf2y8g9e7ttyx5&st=vq9a1vdj&raw=1",
                    lyrics: """
                    Сполоханий спогад забився в куті,
                    Розверзлося небо,
                    Два океани, два озера ті
                    І серце окремо!
                    Слова, що тремтіли, боявся злякати,
                    Нечуване щастя –
                    Тримати в долонях, легенько стискати
                    Тоненькі зап'ястя!

                    Заплющую очі, відштовхую дах,
                    Лечу в порожнечу,
                    Але так недовго, недбало, не так,
                    Спасіння у втечі...
                    Ти свій запах даруєш чужим,
                    Вчиш їх сміятись...
                    Лиш у снах цілую твої
                    Тоненькі зап'ястя!

                    Я тільки маю один поріг,     |
                    Тільки маю один лиш шанс.    |
                    Все, що сказане, не про нас, |
                    Лишаюся сам цілувати сніг... | (4)

                    Горіли останні за нами мости,
                    Ми й гадки не мали.
                    У мене лишилися самі хрести,
                    Що з нами сі стало?!.

                    Я тільки маю один поріг,     |
                    Тільки маю один лиш шанс.    |
                    Все, що сказане, не про нас, |
                    Лишаюся сам...               |
                    Що з нами сі стало?!.        | (2)

                    Що з нами сі стало...
                    Що з нами сі стало...
                    Що з нами сі стало...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_11",
                    title: "Падаю",
                    trackNumber: 11,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/uwm86lkgg7yhiae/vidchuttjatishi_padaju.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/4b6p7kol52wz02dja04f0/padayu-instrumental.mp3?rlkey=9li9bix7rdbf3dpimk5eqqm70&st=icr9ojmm&raw=1",
                    lyrics: """
                    У димне марево закутаний,
                    Мій сон забився в тінь,
                    Блукаю стежками забутими
                    У пам'яті моїй,
                    І тими світлими дорогами
                    Наповнене усе,
                    Живими крилами високими
                    Мене туди несе...
                    Заховані мої під шкірою,
                    Всі символи чуття
                    Ні вбити, ані взяти силою –
                    Немає покриття...
                    Я зупинятимусь у кожного
                    Знайомого вікна -\n                    Там можем бути, бути можемо,
                    Але, на жаль, у снах...\n\n                    У кожнім небі,\n                    У кожнім небі сонця слід!\n                    Воно без тебе\n                    Не хоче дарувати світло...\n                    Зникло моє світло прикре...\n                    Падаю! Падаю вниз!\n                    Падаю! Ховаюсь від сліз!\n                    Про тебе... Від тебе...\n                    Віднині тільки вниз!

                    Для нас ласкавими іудами
                    Є вимощений шлях,
                    Розкидані по всіх усюдах ми,
                    Загублені в словах,
                    І я тягнутимусь, скривавлений,
                    Прорвусь крізь нетрі всі,
                    В мені лишилися лиш напрями,
                    У тебе ж – манівці...\n\n                    У кожнім небі,\n                    У кожнім небі сонця слід!\n                    Воно без тебе\n                    Не хоче дарувати світло...\n                    Зникло моє світло прикре...\n\n                    Секунди й метри розрізані навпіл,\n                    Все сказане, мертве, живе у три крапках,\n                    Сучить порожнеча сухими очима,\n                    Хоч ззовні це втеча, всередині - злива.\n                    Проходять повз мене вогні й обличчя\n                    І вітер нестерпний назад мене кличе\n                    Туди, де лишилися губи і руки,\n                    Туди, де ніколи не зроню ні звуку,\n                    І ціль - неслухняна, і дихання - лажа,\n                    Я прагнув сюди, повертався назавжди!\n                    І наживо ріжуть секунди і метри,\n                    Живим повертався для того, щоб вмерти!\n\n                    Падаю! Падаю вниз!\n                    Падаю! Ховаюсь від сліз!\n                    Про тебе... Від тебе...\n                    Віднині тільки вниз!\n                    Віднині тільки вниз!\n                    Віднині тільки вниз! Вниз!\n                    Віднині тільки вниз!
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                ),
                FallbackSong(
                    id: "song_lp_12",
                    title: "Навесні",
                    trackNumber: 12,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/ws2eqsqpz0k9c4g/vidchuttjatishi_navesni.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/xya7924x5ljnubekbdwic/navesni-instrumental.mp3?rlkey=fek34l64hnf1040cicxhqsvsn&st=07aynn81&raw=1",
                    lyrics: """
                    Стираю з тіла знак
                    Знімаю плісняву з очей
                    Я знаю, що не буде так
                    Я хочу, щоб не було вже
                    Я не стерпів чекання до кінця
                    У мені сірий скляний дощ
                    Розбита клята крига ця
                    Я прагну відігрітись
                    Хоч би мить дай мені
                    Хоч на мить відпусти
                    Чому я – поясни –
                    Не згорів навесні?
                    Твоїми зимними слізьми
                    Закутий нас змертвілий корч
                    Дарую – стриманість візьми
                    Мені вже непотрібна
                    Все завмерло навесні
                    Викарбуване чорними віями
                    Мої блискавки-думки рясні
                    Перетворились на сіре каміння
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp",
                    videoUrl: "https://www.youtube.com/watch?v=OFyjjMAcnEI",
                    youtubeVideoId: "OFyjjMAcnEI"
                ),
                FallbackSong(
                    id: "song_lp_13",
                    title: "Алєся (Пєсняри cover)",
                    trackNumber: 13,
                    coverUrl: "https://dl.dropboxusercontent.com/s/gc2kdydcrt9c9um/logo_black.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/euvixrmvq1mz298/v_dchuttya_tish_alesya.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/ijet03emf26g06phafmz7/alesya-instrumental.mp3?rlkey=acxooaut7qsis4xfysb4cl8s8&st=1zuq3o3z&raw=1",
                    lyrics: """
                    Бывай, абуджаная, сэрцам дарагая.
                    Чаму так горка – ні магу я зразумець.
                    Шкада заранкі мне, што ў небе дагарае
                    На ўсходзе дня майго, якому ружабець.

                    Пайшла, ніколі ўжо не вернешься, Алеся,
                    Бывай, смуглявая, каханая бывай.
                    Стаю на ростанях былых, а з поднебесся
                    Самотным жаўранкам звініць і плача май.

                    Пайшла, пакінуўшы мне золкі і туманы,
                    Палынных жаль, смугой ахутананых дарог,
                    Каб я хвілінаю нанесеныя раны
                    Гадамі ў сэрцы заглушыць сваім не змог.
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "vidchuttya-tyshi-lp"
                )
            ]
        ),
        FallbackAlbum(
            id: "album_crime",
            slug: "crime",
            category: .CRIME,
            title: "Злочин",
            band: .SENSE_OF_SILENCE,
            coverUrl: "https://dl.dropboxusercontent.com/s/z8teg5p90400o8b/pic_crime_cover.jpg?dl=1",
            sortOrder: 1,
            songs: [
                FallbackSong(
                    id: "song_crime_1",
                    title: "До Астарти",
                    trackNumber: 1,
                    coverUrl: "https://dl.dropboxusercontent.com/s/z8teg5p90400o8b/pic_crime_cover.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/efbpgqzlq5thjw5/vdchuttya_tsh_do_astart.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/p06cbvojhkktl4mpmtvv0/do-astarty-instrumental.mp3?rlkey=isuxhhtlxf4hoab6sdn8pbr49&st=80skbl2q&raw=1",
                    lyrics: """
                    Куплет 1
                    Ти можеш знищити всі свої щити чи піти
                    Ти прагнеш винайти трохи істини і війни вини
                    Ти тої вічності знак
                    І не сховатись ніяк від її очей
                    Б'є по незайманих душах молодих вогняним дощем
                    Всі твої засоби зринуть масово і зійдуть плачем
                    Ти тої вічності знак
                    І не сховатись ніяк від її очей
                    Середній куплет
                    Снить тобі радісно, світ твій заздрісний, що між іншим теж
                    Ждав тебе жадібно, скиглив жалібно, у відсутність меж,
                    ти не вбивай цей світ, ти не вбивай цей світ до поки я прийду
                    Приспів
                    Ти не вбивай цей світ, допоки я прийду
                    Допоки я прийду, водою стане лід, я біль твій розірву,
                    ти не вбивай цей світ, до поки я прийду,
                    Допоки я прийду, я зроблю все, як слід,
                    я знищу і знайду,
                    ти не вбивай цей світ
                    Фінал
                    Ти не вбивай цей світ, бо ти тої вічності знак
                    І не сховатись ніяк від її очей.
                    Ти тої вічності знак, і не сховатись ніяк від її очей.
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "crime"
                ),
                FallbackSong(
                    id: "song_crime_2",
                    title: "angelscream",
                    trackNumber: 2,
                    coverUrl: "https://dl.dropboxusercontent.com/s/z8teg5p90400o8b/pic_crime_cover.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/w7lf917wx95p2sh/v_dchuttya_tish_angelscream.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/xd4qpoo01ruvjpvbslb23/angelscream-instrumental.mp3?rlkey=o0b24e8wl3dntxs1crwytxqd7&st=4d3ftr67&raw=1",
                    lyrics: """
                    Інтро
                    Oh! Oh!
                    Куплет 1
                    Невже ніколи я не застосую своїх чар на захист свій хіба вже більше я не зможу стримати удар в твоїй війні
                    Приспів 1
                    Не йди, прошу я, не йди
                    Давай, давай, давай, даруй мені біль, даруй мені страх
                    Давай, давай, давай, до поки є сіль у твоїх очах
                    Куплет 2
                    Без мене ти відчуєш знов, як порожнеча стигне за плечем твоїм
                    Я знаю, тебе легко зцілить, та мене не зможе час
                    повір мені, не йди, прошу я, не йди
                    Приспів 2
                    Давай, давай, давай, даруй мені біль, даруй мені страх
                    Давай, давай, давай, до поки є сіль у твоїх очах
                    Фінал
                    Не йди, прошу я, не йди, біль моя, не йди, назавжди не йди
                    Давай, давай, давай, даруй мені біль, даруй мені страх
                    Давай, давай, давай, допоки є сіль у твоїх очах,
                    допоки є сіль у твоїх очах,
                    допоки є сіль,
                    допоки є сіль у твоїх очах
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "crime"
                ),
                FallbackSong(
                    id: "song_crime_3",
                    title: "Зомбі (album version)",
                    trackNumber: 3,
                    coverUrl: "https://dl.dropboxusercontent.com/s/z8teg5p90400o8b/pic_crime_cover.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/lnd6w3j6ii3hbe5/vdchuttya_tish_zomb.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/s/pn3bdn4erq4u1xs/vidchuttia_tyshi_zombi_instrumental.mp3?dl=1",
                    lyrics: """
                    Привіт, мій страх,
                    В мені ти знов
                    І назавжди моє життя
                    Стираєш все до самоти...
                    Вбиваєш ти!..

                    В голові моїй, як в зомбі,
                    Чути голоси,
                    Всі навколо наче зомбі.
                    Хай же зникнуть
                    Мої спогади і вірші,
                    Вони мертві всі вже,
                    Але я живий!

                    Привіт, мій страх,
                    В мені ти знов
                    І назавжди словами
                    До тебе прикутий...
                    Ти сяєш у кожнім
                    Із моїх очей,
                    Я не чую, не чую
                    Крім тебе нічого,
                    Благаю, шалена,
                    Залиш мені трохи мене...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "crime",
                    videoUrl: "https://www.youtube.com/watch?v=lJ2hAnzpEao",
                    youtubeVideoId: "lJ2hAnzpEao"
                ),
                FallbackSong(
                    id: "song_crime_4",
                    title: "Не хотів",
                    trackNumber: 4,
                    coverUrl: "https://dl.dropboxusercontent.com/s/z8teg5p90400o8b/pic_crime_cover.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/iffhhdwy0pe8i61/vdchuttya_tish_ne_khotv.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/0prbgjnwko59noza0d8wh/ne-khotiv-instrumental.mp3?rlkey=u4w6doiebvaaob77gm0g7sm4p&st=jfipxbke&raw=1",
                    lyrics: """
                    Куплет 1
                    ламані мої почуття у слід
                    за вітрами тіні нервово пливли
                    твоїх пальців слід зник з моїх долонь, поки ми так стрімко тікали
                    від млив. В нас не було сну, свідків і мостів.
                    щоб по них вертатися у темряву злу
                    Несвідомий я, неспокійна ти, кликала з тобою лишитись, та я
                    Куплет 2
                    Я полетів, у повітрі наш розливався сум, стигла у воді наша дивна печаль
                    і жаль, ти хотіла сніг, ти жадала хмар, ти, напевно, прагла уникнути слів
                    Майже на весні, наче у ві сні
                    може все зділося б знов,
                    Приспів 1
                    але я, я не хтів, я полетів,
                    я, я не хтів, я-а-а-а-а
                    Куплет 3
                    Позабутим у сутінкових снах, тихими словами
                    розписані ми, загубили все, дарували всім, собі не залишивши навіть зими
                    Приспів 2 і аутро
                    Я, я не хтів, я полетів,
                    Я, я не хтів, я-а-а-а-а,
                    я не хтів, я не хтів
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "crime"
                ),
                FallbackSong(
                    id: "song_crime_5",
                    title: "Злочин",
                    trackNumber: 5,
                    coverUrl: "https://dl.dropboxusercontent.com/s/z8teg5p90400o8b/pic_crime_cover.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/5n9pkv2zqwt8ezg/vdchuttya_tish_zlochin.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/1nwsf0x2y5ycz38i7s8jn/zlochin-instrumental.mp3?rlkey=gmrg7gqgpbui2gn8e4ih2stie&st=sef9zk78&raw=1",
                    lyrics: """
                    Куплет 1
                    Просив у вітру поступитися упертістю мені, аби все було в самовитості
                    Лишав себе на склі, замерзлі крила під твоїм вікном.
                    В руїнах мрій, ще мить тому я полетіти міг
                    Ламав тебе, ламав себе, стрибав у небо.
                    Дочекаюся весни, мені нетреба.
                    Я бачу стіни, не сказаних тобою слів, політики, приватності, почуттів
                    опаленим подихом, не чути напівпогляд.

                    Куплет 2
                    Tвоїх I am sorry, задуха і сморід.
                    Правда в словах, картки в думках.
                    Розбитися у хмарах, щасти тобі у снах.
                    Серцебиття зростає синкопами.
                    Вибух крапка видих
                    Глухі стогани.
                    Такі безглузді натяки кумедної умовності.
                    Смуток бетон. Все одно проросте.
                    Запаморочиться, б'ється, зникне в тумані.
                    розумом сховає в очах криваві рани, що стиснуть груди, наче ніжність
                    Потрошить каміння, знецінюють цілі, покличе сіре повітря

                    Приспів
                    Ні в тім, що я чув, ні в тім, що забув, ані де я був, там не було тебе

                    Куплет 3
                    Щосекунди я стискаю зуби
                    Очі до неба, а думки в повітрі
                    Не братиму участі у власній згубі де замість слів.
                    Зів'яли листя,
                    відкинуто всі думки
                    для ладу косметична, відома естетика
                    Обуваю автентичні, з долоні ладоні ділю коптями файними поле у тополях
                    Вертикальні прощання
                    не вставатиму до глобусу.
                    Обличчям більше, у серці живе відчуття тиші, росте, з'їдає
                    Крутить, ламає, та більш знає, знаю, виходу немає.
                    Ти бачиш, а я засліплений твоїм теплом. Ти чуєш, а я оглушений розбитим склом.
                    Ти знаєш, між крапель також терпляються кулі
                    Я дихаю тобою в твоїх очах

                    Приспів (повтор)
                    Ні в тім, що я чув, ні в тім, що забув, ані де я був, там не було тебе
                    О є, о є, там не було тебе [x2]

                    Фінал
                    Ні в тім, що я чув, ні в тім, що забув, ані де я був, там не було тебе
                    О є, о є, хто ти мені?
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "crime"
                )
            ]
        ),
        FallbackAlbum(
            id: "album_zombi",
            slug: "zombi",
            category: .ZOMBI,
            title: "Зомбі",
            band: .SENSE_OF_SILENCE,
            coverUrl: "https://dl.dropboxusercontent.com/s/jvny4los44wys3y/zombi.jpg?dl=1",
            sortOrder: 2,
            songs: [
                FallbackSong(
                    id: "song_zombi_1",
                    title: "Зомбі",
                    trackNumber: 1,
                    coverUrl: "https://dl.dropboxusercontent.com/s/jvny4los44wys3y/zombi.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/nruud0f79562bbd/vdchuttya_tish_zomb.mp3?dl=1",
                    karaokeAudioUrl: nil,
                    lyrics: """
                    Привіт, мій страх,
                    В мені ти знов
                    І назавжди моє життя
                    Стираєш все до самоти...
                    Вбиваєш ти!..

                    В голові моїй, як в зомбі,
                    Чути голоси,
                    Всі навколо наче зомбі.
                    Хай же зникнуть
                    Мої спогади і вірші,
                    Вони мертві всі вже,
                    Але я живий!

                    Привіт, мій страх,
                    В мені ти знов
                    І назавжди словами
                    До тебе прикутий...
                    Ти сяєш у кожнім
                    Із моїх очей,
                    Я не чую, не чую
                    Крім тебе нічого,
                    Благаю, шалена,
                    Залиш мені трохи мене...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "zombi",
                    videoUrl: "https://www.youtube.com/watch?v=lJ2hAnzpEao",
                    youtubeVideoId: "lJ2hAnzpEao"
                ),
                FallbackSong(
                    id: "song_zombi_2",
                    title: "Зомбі (aContrari Post-Apocalyptic Dubstep Mix)",
                    trackNumber: 2,
                    coverUrl: "https://dl.dropboxusercontent.com/s/jvny4los44wys3y/zombi.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/ujmilm6ag09nmy9/vdchuttya_tish_zomb_acontrari_post_apocalyptic_dubstep_mix.mp3?dl=1",
                    karaokeAudioUrl: nil,
                    lyrics: """
                    Привіт, мій страх,
                    В мені ти знов
                    І назавжди моє життя
                    Стираєш все до самоти...
                    Вбиваєш ти!..

                    В голові моїй, як в зомбі,
                    Чути голоси,
                    Всі навколо наче зомбі.
                    Хай же зникнуть
                    Мої спогади і вірші,
                    Вони мертві всі вже,
                    Але я живий!

                    Привіт, мій страх,
                    В мені ти знов
                    І назавжди словами
                    До тебе прикутий...
                    Ти сяєш у кожнім
                    Із моїх очей,
                    Я не чую, не чую
                    Крім тебе нічого,
                    Благаю, шалена,
                    Залиш мені трохи мене...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "zombi"
                ),
                FallbackSong(
                    id: "song_zombi_3",
                    title: "ゾンビ",
                    trackNumber: 3,
                    coverUrl: "https://dl.dropboxusercontent.com/s/jvny4los44wys3y/zombi.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/v1h0lfbzh7oimb7/vidchuttia_tyshi_zombi_jap.mp3?dl=1",
                    karaokeAudioUrl: nil,
                    lyrics: """
                    Початок:
                    僕の命を消してほしい

                    Перший приспів:
                    僕の命を消して殺してる
                    頭の中でゾンビみたいな声が聞こえる
                    みんなはゾンビみたい

                    Другий якір:
                    思い出を消してほしい
                    彼らは死んでるけど僕は生きてる

                    Середній куплет:
                    いつも言葉で覗かれてる
                    僕の目から照らしてる
                    君の声と意外何も聞こえない

                    Другий приспів:
                    殺してる 殺してる 殺してる 殺してる
                    頭の中でゾンビみたいな声が聞こえる
                    みんなはゾンビみたい

                    Третій якір:
                    思い出を消してほしい
                    彼らが死んでるけど僕は生きてる

                    Фінальний куплет:
                    殺してる 殺してる 殺してる 殺してる
                    頭の中でゾンビみたいな声が聞こえる
                    みんなはゾンビみたい

                    Закінчення:
                    思い出を消してほしい
                    彼らが死んでるけど僕は生きてる
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "zombi",
                    videoUrl: "https://www.youtube.com/watch?v=jxNKNaM9rsA",
                    youtubeVideoId: "jxNKNaM9rsA"
                ),
                FallbackSong(
                    id: "song_zombi_4",
                    title: "Зомбі (instrumental)",
                    trackNumber: 4,
                    coverUrl: "https://dl.dropboxusercontent.com/s/jvny4los44wys3y/zombi.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/pn3bdn4erq4u1xs/vidchuttia_tyshi_zombi_instrumental.mp3?dl=1",
                    karaokeAudioUrl: nil,
                    lyrics: """
                    Привіт, мій страх,
                    В мені ти знов
                    І назавжди моє життя
                    Стираєш все до самоти...
                    Вбиваєш ти!..

                    В голові моїй, як в зомбі,
                    Чути голоси,
                    Всі навколо наче зомбі.
                    Хай же зникнуть
                    Мої спогади і вірші,
                    Вони мертві всі вже,
                    Але я живий!

                    Привіт, мій страх,
                    В мені ти знов
                    І назавжди словами
                    До тебе прикутий...
                    Ти сяєш у кожнім
                    Із моїх очей,
                    Я не чую, не чую
                    Крім тебе нічого,
                    Благаю, шалена,
                    Залиш мені трохи мене...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "zombi"
                )
            ]
        ),
        FallbackAlbum(
            id: "album_bonus",
            slug: "bonus",
            category: .BONUS,
            title: "Сингли",
            band: .SENSE_OF_SILENCE,
            coverUrl: "https://dl.dropboxusercontent.com/s/luge6ysksfvmj7r/vt_dnb120.webp?dl=1",
            sortOrder: 3,
            songs: [
                FallbackSong(
                    id: "song_bonus_1",
                    title: "Noli Respicere (Culturno rmx)",
                    trackNumber: 1,
                    coverUrl: "https://dl.dropboxusercontent.com/s/luge6ysksfvmj7r/vt_dnb120.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/858ck6l24awaehp/v_dchuttya_tish_noli_respicere_culturno_rmx_dub_step_ukraine.mp3?dl=1",
                    karaokeAudioUrl: nil,
                    lyrics: nil,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "bonus"
                ),
                FallbackSong(
                    id: "song_bonus_2",
                    title: "Відлітай (demo)",
                    trackNumber: 2,
                    coverUrl: "https://dl.dropboxusercontent.com/s/zimzody148ljo1d/pic_vt_cover.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/uekwyrwmdlbyxxs/sense_of_silence_fly_away.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/azj03sf419a09v9xsuvsm/vidlitay-demo-instrumental.mp3?rlkey=eggzyf9wcnowx6nnyhewqtj7t&st=ik8091ki&raw=1",
                    lyrics: """
                    Мої думки в повітрі розсипані,
                    Сповиті солодкими снами дикими,
                    Стрічками прозорими,
                    Словами зниклими,
                    І знову у опіках душу никаю...

                    Летіти до неба шляхами ближніми,
                    Ховати зіниці, що болем насичені...\n                    І кров під шкірою секунди відлічує,\n                    Не чую нікого – емоції нівечать...\n\n                    Спитатися в ніжності дозволу мучити,\n                    Стискати в долонях всі засоби сучі,\n                    І не скористатися правом цим крученим,\n                    Не сподіваючись цим когось зворушити...\n\n                    Я просто і вкотре вже силуюсь тішитись,\n                    Що тиша існує не тільки для тиші,\n                    І з легкістю можна знедоленість знищити,\n                    Пробачити все, піднімаючись вище...\n\n                    Контури світла по тілу схвильовані,\n                    Погляд безглуздям моїм арештований,\n                    Надривними хвилями серце знов зломлене...\n                    Посмішка?.. Спокій?.. Але тільки зовні...\n                    Відлітай...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "bonus"
                ),
                FallbackSong(
                    id: "song_bonus_3",
                    title: "шепіт",
                    trackNumber: 3,
                    coverUrl: "https://dl.dropboxusercontent.com/s/wxjck5v5ilvzest/pic_whisper_cover.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/2okcrty6yu12onu/sense_of_silence_whisper.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/thwy4mowxzabspuvq0l7r/shepit-instrumental.mp3?rlkey=psxp98w2py7hi2x2qwopcbd75&st=pfe0stn4&raw=1",
                    lyrics: """
                    Хвилинами вологими долонями, вона ґортається ранкової імли
                    Іде босоніж, геть не розбираючи шляху, до сліз кричить, але мовчать вони
                    Схилившись над бетонними перилами, він всю ніч де крізь ним на сходження зорі
                    Він не побачив більше снігу стане сам таким, але не розуміє, що вони
                    але не розуміє, що вони, вони це ми, вони це ми, вони це ми, вони це ми, вони, вони розірвані...
                    Розірвані, розхристані, на всі вітри, на всі вітрила своє
                    Життя на серці залишило, хто не втримавсь, хто втомивсь від
                    Вона не схоче, він не зможе повернутися назад, повернутися живим
                    Ми, ми, ми, ми, ми...
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "bonus"
                ),
                FallbackSong(
                    id: "song_bonus_4",
                    title: "Число ненависті",
                    trackNumber: 4,
                    coverUrl: "https://dl.dropboxusercontent.com/s/v6iqiiuk19p9upj/pic_hate_number_cover.jpg?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/6chfkej0hugac0z/sense_of_silence_hate_number.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/3ty0w4axhd9dzpek51f26/chyslo-nenavysti-instrumental.mp3?rlkey=kx8u6w1sjymgkrr8lkdqeqtvw&st=fg5kfmpq&raw=1",
                    lyrics: """
                    Число ненависті штовхає кров по тілу
                    Воно кипить, пульсує - ти ж не так хотіла, правда?
                    Думка й погляд знову набирають сили
                    Так відбувається душі моїй і ночі зрада
                    Я код почув мій внутрішній утробний
                    І жар у скроні лине - то це гнів або хвороба, певно?
                    Каяття мого - того, де слово йде за словом
                    Ти не почуєш тої честі я зрікаюсь чемно
                    Навік вкарбовано в мені число ненависті
                    Століття ми поріжемо на чверті стиха
                    Назло свідомості що негативом диха хочеш?
                    Але як станеш ти ховатися в мені від лиха
                    Не відмовляй у послузі - ти вирви мені очі
                    Не бачачи підлоти - не відчую зливи
                    Він точно знає де зробив усе красиво віриш?
                    Той самий вітер що в мені здіймає хвилі
                    Зруйнує скелю в біса й того вже не зміниш
                    Навік вкарбовано в мені число ненависті
                    Вдихну востаннє пил і сморід замку
                    Зречуся пацифізму у кришталі ранку тихо
                    Порожніми очима відпущу на волю душу-бранку
                    Й іншості тріумф перетворю на лихо
                    Навік вкарбовано в мені число ненависті
                    Зміни моє життя число ненависті
                    Візьми моє життя число ненависті
                    Зітри моє життя число ненависті
                    Число ненависті число ненависті
                    Врятуй від старості
                    """,
                    band: .SENSE_OF_SILENCE,
                    albumSlug: "bonus"
                )
            ]
        ),
        FallbackAlbum(
            id: "album_za",
            slug: "zigmund-afraid",
            category: .ZIGMUND_AFRAID,
            title: "Zigmund Afraid",
            band: .ZIGMUND_AFRAID,
            coverUrl: "https://dl.dropboxusercontent.com/s/66v5kzgi01gcda0/ic_za.webp?dl=1",
            sortOrder: 4,
            songs: [
                FallbackSong(
                    id: "song_za_1",
                    title: "Abroad",
                    trackNumber: 1,
                    coverUrl: "https://dl.dropboxusercontent.com/s/66v5kzgi01gcda0/ic_za.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/bx0vcz2ph8ntngu/zigmund_afraid_abroad.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/51tz17ijxx1r0mf60qs5y/abroad-instrumental.mp3?rlkey=mpu6pn596p3una7a26ekvie86&st=ft6mb9kx&raw=1",
                    lyrics: """
                    Куплет 1:
                    Cars and massive sidewalks, people in velvet coats, cities without highways
                    Those do exist at the different cost, soft and forbidden channels
                    Crying behind the wall, we'll never die in Paris, so should have we die at all
                    Середина:
                    Delicate smell of wonder, living in evening fog
                    Куплет 2:
                    Days when you dream of Sundays, bells that you listen at twelve o'clock, yeah
                    Selfie for being in channels, crying behind the wall
                    We'll never die in Paris, so should have we die at all
                    Третя частина:
                    Self-in-forbidden channels, crying behind the wall, we'll never die in Paris, so should have we die at all
                    Фінал:
                    We'll never die in Paris, so, should have we die? So, should have we die at all? Should we die at all? So, should have we die at all? So, should have we die? So, should have we die at all? So, should have we die at all? So, should we die?
                    """,
                    band: .ZIGMUND_AFRAID,
                    albumSlug: "zigmund-afraid"
                ),
                FallbackSong(
                    id: "song_za_2",
                    title: "Abroad (Retroflex Encoded)",
                    trackNumber: 2,
                    coverUrl: "https://dl.dropboxusercontent.com/s/luge6ysksfvmj7r/vt_dnb120.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/1a1ie7j56t0bp77/zigmund_afraid_abroad_retroflex_encoded.mp3?dl=1",
                    karaokeAudioUrl: nil,
                    lyrics: nil,
                    band: .ZIGMUND_AFRAID,
                    albumSlug: "zigmund-afraid"
                ),
                FallbackSong(
                    id: "song_za_3",
                    title: "Pleasure was mine (∞)",
                    trackNumber: 3,
                    coverUrl: "https://dl.dropboxusercontent.com/s/2dffvikunch56vs/pwm.webp?dl=1",
                    audioUrl: "https://dl.dropboxusercontent.com/s/5960o0g06ejai9m/zigmund_afraid_pleasure_was_mine.mp3?dl=1",
                    karaokeAudioUrl: "https://dl.dropboxusercontent.com/scl/fi/50maqv52540uz2xnybesj/pleasure-was-mine-instrumental.mp3?rlkey=j58cycu5yme9amldi7sq7i7wg&st=wnbtclen&raw=1",
                    lyrics: """
                    end this
                    let's end this
                    we'll be tormented to death
                    or we'll remain friends
                    try this
                    you'll survive this
                    we'll deceive our common allies
                    sleep with rivals
                    want this
                    damn you want this
                    fuck like rabbits
                    love like doves
                    as if it was always
                    """,
                    band: .ZIGMUND_AFRAID,
                    albumSlug: "zigmund-afraid",
                    videoUrl: "https://www.youtube.com/watch?v=qP3EHMQeFYM",
                    youtubeVideoId: "qP3EHMQeFYM"
                )
            ]
        )
    ]
}
