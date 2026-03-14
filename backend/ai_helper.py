from schemas import BottlePathAdvice, BottlePathRequest


def get_bottle_path_advice(data: BottlePathRequest) -> BottlePathAdvice:
    """
    Упрощённый «правил-based» помощник без внешнего ИИ.
    Достаточно для диплома: ответы зависят от сценария и нескольких ключевых полей.
    """

    # --- Пластик ---
    if data.scenario == "plastic":
        # Считаем «хорошим» пластиком 1 и 2, чистый и с нормальной крышкой
        good_code = data.plastic_code in (1, 2)
        clean = data.cleanliness == "чисто и сухо" or data.cleanliness == "помою прямо сейчас"

        if good_code and clean:
            title = "Можно сдавать на переработку"
            advice = (
                "Слей остатки жидкости, ополосни бутылку, по возможности сними этикетку и крышку. "
                "Сожми бутылку, чтобы она занимала меньше места, и неси в контейнер для пластика."
            )
            return BottlePathAdvice(status="OK", title=title, advice=advice)

        if data.cleanliness == "есть остатки":
            title = "Сначала нужно очистить"
            advice = (
                "Грязный пластик обычно не принимают. "
                "Ополосни бутылку от остатков еды или напитка, дай ей стечь и попробуй снова."
            )
            return BottlePathAdvice(status="HARD", title=title, advice=advice)

        title = "Сложно сдать — уточни в пункте приёма"
        advice = (
            "Такой тип пластика принимают не везде. "
            "Уточни правила приёма вторсырья в своём городе или сдай в общий мусор, "
            "если поблизости нет подходящего контейнера."
        )
        return BottlePathAdvice(status="HARD", title=title, advice=advice)

    # --- Бумага ---
    if data.scenario == "paper":
        if data.paper_clean and not (data.paper_has_plastic or False):
            title = "Бумагу можно сдавать"
            advice = (
                "Чистая бумага и картон без плёнки и пластиковых вставок отлично подходят для переработки. "
                "Убери скотч и скрепки, сложи бумагу плотной стопкой и храни в сухом месте до вывоза."
            )
            return BottlePathAdvice(status="OK", title=title, advice=advice)

        if not data.paper_clean:
            title = "Грязную бумагу не перерабатывают"
            advice = (
                "Жирные салфетки, коробки с пятнами жира и мокрая бумага обычно не подходят для переработки. "
                "Лучше выбросить их в общий мусор, чтобы не испортить остальное вторсырьё."
            )
            return BottlePathAdvice(status="NO", title=title, advice=advice)

        if data.paper_has_plastic:
            title = "Комбинированный материал переработать сложно"
            advice = (
                "Бумага с плёнкой, пластиковыми окошками или ламинацией перерабатывается не везде. "
                "Если рядом нет спецсбора, придётся выбросить в общий мусор."
            )
            return BottlePathAdvice(status="HARD", title=title, advice=advice)

        title = "Уточни условия приёма бумаги"
        advice = (
            "Часть бумажных отходов перерабатывают, но многое зависит от местных правил. "
            "Проверь требования пункта приёма или контейнера для макулатуры рядом с домом."
        )
        return BottlePathAdvice(status="HARD", title=title, advice=advice)

    # --- Органика ---
    if data.scenario == "organic":
        if data.organic_pure and data.compost_option in ("компост", "Компост на даче"):
            title = "Отлично подходит для компоста"
            advice = (
                "Овощные и фруктовые очистки, чайная заварка и яичная скорлупа хорошо подходят для компостирования. "
                "Избегай большого количества мяса и молочных продуктов в домашнем компосте."
            )
            return BottlePathAdvice(status="OK", title=title, advice=advice)

        if not data.organic_pure:
            title = "Сначала убери упаковку"
            advice = (
                "Перед тем как выбрасывать органику, сними наклейки, плёнку и вытащи остатки упаковки. "
                "Так меньше пластика попадёт на свалки и в компост."
            )
            return BottlePathAdvice(status="HARD", title=title, advice=advice)

        title = "Органику можно выбросить, но лучше без лишней жидкости"
        advice = (
            "Если нет доступа к компосту, органику всё равно придётся выбросить в общий мусор. "
            "Постарайся слить лишнюю жидкость, чтобы мусор меньше гнил и не тек."
        )
        return BottlePathAdvice(status="NO", title=title, advice=advice)

    # --- Запасной вариант, если сценарий не распознан ---
    return BottlePathAdvice(
        status="HARD",
        title="Нужна дополнительная информация",
        advice=(
            "Не удалось точно определить, как лучше отсортировать этот предмет. "
            "Попробуй выбрать ближайший по типу материал или уточни правила сортировки в своём городе."
        ),
    )


