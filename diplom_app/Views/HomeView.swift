//
//  HomeView.swift
//  diplom_app
//
//  Главная: приветствие, поиск, категории, блок «Новости», блок «Интересное».
//

import SwiftUI

struct HomeView: View {
    let nickname: String
    @State private var searchText = ""
    @State private var showTopPlantsArticle = false
    @State private var showEcoFestivalArticle = false

    private let categories = [
        "Новости",
        "Как сортировать?",
        "Где переработать?",
        "Экопривычки"
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                header
                searchBar
                categoryScroll
                newsSection
                interestingSection
            }
            .padding(.bottom, 120)
        }
        .background(Color.appBackground)
    }

    private var header: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Hello!")
                    .font(AppFonts.body)
                    .foregroundColor(Color.appTextPrimary)
                Text(nickname)
                    .font(AppFonts.h2)
                    .foregroundColor(Color.appTextPrimary)
            }
            Spacer()
            avatar
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
    }

    private var avatar: some View {
        ZStack {
            Circle()
                .fill(Color.appLightGreen)
                .frame(width: 52, height: 52)
            Image("Avatarka")
                .font(.system(size: 36))
                .foregroundColor(Color.appTextPrimary)
        }
    }

    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(Color.appTextDark.opacity(0.6))
            TextField("Search", text: $searchText)
                .font(AppFonts.body)
        }
        .padding(14)
        .background(Color.appBackgroundWhite)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .padding(.horizontal, 20)
    }

    private var categoryScroll: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(categories, id: \.self) { title in
                    Text(title)
                        .font(AppFonts.bodySmall)
                        .foregroundColor(Color.appTextPrimary)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 12)
                        .background(Color.appLightGreen)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private var newsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Новости")
                .font(AppFonts.h2)
                .foregroundColor(Color.appTextPrimary)
                .padding(.horizontal, 20)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16){
                    Button {
                        showEcoFestivalArticle = true
                    } label: {
                        NewsCard(
                            title: "Эко-фестиваль",
                            date: "Дата: 2026-03-14",
                            imageName: "Photo_ecofest"
                        )
                    }
                    Button {
                        showEcoFestivalArticle = true
                    } label: {
                        NewsCard(
                            title: "Эко-фестиваль",
                            date: "Дата: 2026-03-14",
                            imageName: "Photo_ecofest"
                        )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 20)
            }
        }
        .sheet(isPresented: $showEcoFestivalArticle) {
            EcoFestivalArticleView()
        }
    }

    private var interestingSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Интересное")
                .font(AppFonts.h2)
                .foregroundColor(Color.appTextPrimary)
                .padding(.horizontal, 20)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    Button {
                        showTopPlantsArticle = true
                    } label: {
                        InterestingCard(
                            description: "ТОП‑5 растений, которые превратят твой дом в оазис",
                            imageName: "plant"
                        )
                    }
                    Button {
                        showTopPlantsArticle = true
                    } label: {
                        InterestingCard(
                            description: "ТОП‑5 растений, которые превратят твой дом в оазис",
                            imageName: "plant"
                        )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 20)
            }
        }
        .sheet(isPresented: $showTopPlantsArticle) {
            TopPlantsArticleView()
        }
    }
}

struct NewsCard: View {
    let title: String
    let date: String
    let imageName: String

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.appLightGreen)
                    .frame(width: 260, height: 140)
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 260, height: 140)
                    .clipped()
            }
            Text("Подробнее")
                .font(AppFonts.link)
                .foregroundColor(Color.appTextPrimary)
                .padding(.top, 8)
            Text(title)
                .font(AppFonts.h3)
                .foregroundColor(Color.appTextDark)
            Text(date)
                .font(AppFonts.bodySmall)
                .foregroundColor(Color.appTextDark.opacity(0.8))
        }
        .frame(width: 260)
        .padding(14)
        .background(Color.appBackgroundWhite)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

struct InterestingCard: View {
    let description: String
    let imageName: String

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.appLightGreen)
                    .frame(width: 160, height: 120)
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 160, height: 200)
                    .clipped()
            }
            Text(description)
                .font(AppFonts.bodySmall)
                .foregroundColor(Color.appTextDark)
                .padding(.top, 10)
                .lineLimit(3)
        }
        .frame(width: 160)
        .padding(14)
        .background(Color.appLightGreen.opacity(0.5))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

struct TopPlantsArticleView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("ТОП‑5 растений, которые превратят твой дом в настоящий оазис")
                        .font(AppFonts.h2)
                        .foregroundColor(.appTextPrimary)

                    Text("Ты когда‑нибудь чувствовал, как после прогулки в лесу голова становится светлой, а тело наполняется энергией? Это магия чистого кислорода. Но что, если я скажу, что ты можешь создать такой же «лес» прямо у себя в спальне или на рабочем столе?")
                        .font(AppFonts.body)

                    Text("Твой дом — это твоя крепость, и она заслуживает того, чтобы дышать полной грудью. Мы собрали 5 растений‑супергероев, которые работают 24/7, чтобы ты чувствовал себя великолепно.")
                        .font(AppFonts.body)

                    Group {
                        Text("1. Сансевиерия (Щучий хвост) — «Ночной страж» 🌙")
                            .font(AppFonts.h3)
                            .foregroundColor(.appTextPrimary)
                        Text("Это растение — настоящий феномен. В то время как большинство цветов ночью отдыхают, сансевиерия продолжает активно вырабатывать кислород.")
                            .font(AppFonts.body)
                        Text("Поставь её в спальне, и ты забудешь о тяжёлой голове по утрам. Она охраняет твой сон, фильтруя токсины, пока ты видишь десятый сон.")
                            .font(AppFonts.bodySmall)
                    }

                    Group {
                        Text("2. Хлорофитум — «Зелёный пылесос» 💨")
                            .font(AppFonts.h3)
                            .foregroundColor(.appTextPrimary)
                        Text("Неутомимый трудяга, который не просто даёт кислород, а буквально «съедает» вредные примеси из воздуха. За сутки он способен заметно очистить пространство вокруг себя.")
                            .font(AppFonts.body)
                        Text("Он выглядит как фейерверк из зелёных листьев. Неприхотливый, верный и невероятно эффективный. Идеальный первый друг для тех, кто боится загубить растение.")
                            .font(AppFonts.bodySmall)
                    }

                    Group {
                        Text("3. Алоэ вера — «Целитель и индикатор» ✨")
                            .font(AppFonts.h3)
                            .foregroundColor(.appTextPrimary)
                        Text("Мы знаем его как средство от ожогов, но алоэ — это ещё и мощный очиститель воздуха. Если в воздухе слишком много вредных веществ, на листьях могут появиться коричневые пятнышки: растение буквально подаёт тебе сигнал.")
                            .font(AppFonts.body)
                        Text("Это не просто цветок, это твой личный эко‑датчик и домашняя аптечка в одном горшке.")
                            .font(AppFonts.bodySmall)
                    }

                    Group {
                        Text("4. Спатифиллум — «Цветок женского счастья» 🤍")
                            .font(AppFonts.h3)
                            .foregroundColor(.appTextPrimary)
                        Text("Элегантный, с белоснежными парусами‑цветами, он не только радует глаз, но и мастерски увлажняет воздух. Спатифиллум борется с плесневыми спорами и делает дыхание лёгким, как морской бриз.")
                            .font(AppFonts.body)
                        Text("Глядя на него, чувствуешь спокойствие. Он приносит в дом гармонию, чистоту и капельку настоящей нежности.")
                            .font(AppFonts.bodySmall)
                    }

                    Group {
                        Text("5. Фикус каучуконосный — «Зелёный гигант» 🌳")
                            .font(AppFonts.h3)
                            .foregroundColor(.appTextPrimary)
                        Text("Если тебе нужно мощное решение для гостиной, фикус — твой выбор. Его широкие, глянцевые листья — это огромные «фабрики» по производству кислорода. Он поглощает пыль и нейтрализует токсины, которые выделяет мебель.")
                            .font(AppFonts.body)
                        Text("Он выглядит статно и благородно. Фикус добавляет пространству жизни и уверенности. С ним кажется, что ты под надёжной защитой природы.")
                            .font(AppFonts.bodySmall)
                    }

                    Text("Маленький секрет: чтобы эти зелёные помощники работали в полную силу, не забывай протирать их листочки от пыли влажной тряпочкой. Чистые листья — это чистые лёгкие твоего дома!")
                        .font(AppFonts.body)
                        .padding(.top, 4)
                }
                .padding()
            }
            .navigationTitle("ТОП‑5 растений")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct EcoFestivalArticleView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Эко‑фестиваль: один день, который меняет отношение к городу")
                        .font(AppFonts.h2)
                        .foregroundColor(.appTextPrimary)

                    Image("Photo_ecofest")
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity, minHeight: 180, maxHeight: 220)
                        .clipped()
                        .cornerRadius(16)

                    Text("Дата: 14 марта 2026 года\nМесто проведения: Астана, парк «Жетысу»")
                        .font(AppFonts.bodySmall)
                        .foregroundColor(.appTextDark.opacity(0.9))

                    Text("Представь: солнечный день, музыка, яркие стенды, дети, которые с азартом сортируют мусор быстрее взрослых, и люди, которые пришли не просто «погулять», а сделать город чище. Это и есть эко‑фестиваль — событие, после которого уже сложно выбросить бутылку мимо контейнера.")
                        .font(AppFonts.body)

                    Text("Что происходит на площадке?")
                        .font(AppFonts.h3)
                        .foregroundColor(.appTextPrimary)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("• Зоны приёма вторсырья")
                            .font(AppFonts.bodySmall).bold()
                        Text("Посетители приносят пластик, бумагу, стекло и текстиль. Волонтёры помогают правильно рассортировать отходы и объясняют, что с ними будет дальше.")
                            .font(AppFonts.bodySmall)

                        Text("• Мастер‑классы и лекции")
                            .font(AppFonts.bodySmall).bold()
                            .padding(.top, 6)
                        Text("Как уменьшить количество отходов дома, что такое осознанное потребление, как выбрать многоразовые альтернативы одноразовым вещам — всё это в живом формате, без скучных презентаций.")
                            .font(AppFonts.bodySmall)

                        Text("• Детская эко‑зона")
                            .font(AppFonts.bodySmall).bold()
                            .padding(.top, 6)
                        Text("Игры, квизы и квесты, в которых дети учатся сортировать мусор, как взрослые, но в форме соревнований и приключений.")
                            .font(AppFonts.bodySmall)
                    }

                    Text("Зачем это нужно городу?")
                        .font(AppFonts.h3)
                        .foregroundColor(.appTextPrimary)

                    Text("За один день эко‑фестиваль может собрать сотни килограммов вторсырья. Но ещё важнее другое: люди уходят домой с новым взглядом на отходы. Пластиковая бутылка перестаёт быть «мусором» и становится ресурсом, который можно вернуть в экономику.")
                        .font(AppFonts.body)

                    Text("Как подготовиться, если ты идёшь на эко‑фестиваль?")
                        .font(AppFonts.h3)
                        .foregroundColor(.appTextPrimary)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("• Собери вторсырьё заранее").font(AppFonts.bodySmall).bold()
                        Text("Раздели пластик, бумагу, стекло и металл. При желании подпиши пакеты — так волонтёры разберут всё ещё быстрее.")
                            .font(AppFonts.bodySmall)

                        Text("• Возьми многоразовую бутылку или термокружку").font(AppFonts.bodySmall).bold()
                            .padding(.top, 6)
                        Text("На многих фестивалях есть вода и напитки, но одноразовая посуда всё ещё встречается. Своя кружка экономит и ресурсы, и деньги.")
                            .font(AppFonts.bodySmall)

                        Text("• Приходи с друзьями").font(AppFonts.bodySmall).bold()
                            .padding(.top, 6)
                        Text("Эко‑привычки легче внедрять, когда рядом есть люди, которые разделяют твои ценности. А фестиваль — идеальное место, чтобы их «заразить» экологией мягко и вдохновляюще.")
                            .font(AppFonts.bodySmall)
                    }

                    Text("Эко‑фестиваль — это не просто праздник для галочки. Это маленький шаг к тому, чтобы твой город стал чище, а экопривычки — частью повседневной жизни.")
                        .font(AppFonts.body)
                        .padding(.top, 4)
                }
                .padding()
            }
            .navigationTitle("Эко‑фестиваль")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    HomeView(nickname: "NickName")
}
