class GenError(Exception):
    def __init__(self, value):
        self.value = value


class SortingError(Exception):
    def __init__(self, value):
        self.value = value


# Crea una nuova generazione sulla base di quella passata e i suoi risultati
def new_gen(old_gen, risultati_gen):
    # Controlli preliminari
    if not isinstance(old_gen, dict) and not isinstance(risultati_gen, dict):
        raise TypeError("Tipo non supportato: la generazione deve essere un dict")
    if not old_gen["generazione"] == risultati_gen["generazione"]:
        raise GenError("Generazioni errate: stai paragonando 2 gen diverse")

    # Calcola il fittnes e mette gli uccelli in ordine di chi ne ha di più
    fitness = calculate_fitness(old_gen, risultati_gen)
    fitness.sort(key=lambda item: float(item["fitness"])).reverse()

    # Riordina la popolazione della vechia generazione per avere id e indice della lista che corrispondono in modo da poter essere ripescati in base all'id dei 4 migliori
    old_gen["popolazione"].sort(ket=lambda item: int(item["id"]))
    elite = []
    for member in fitness[:4]:
        elite.append(old_gen["popolazione"][member["id"]])


def calculate_fitness(gen, risultati_gen):
    # Controlli preliminari
    if not isinstance(gen, dict) and not isinstance(risultati_gen, dict):
        raise TypeError("Tipo non supportato: la generazione deve essere un dict")
    if not gen["generazione"] == risultati_gen["generazione"]:
        raise GenError("Generazioni errate: stai paragonando 2 gen diverse")

    # Calcola il fitness
    fitness = []
    for bird_risultati in risultati_gen["popolazione"]:
        fitness.append({"id": bird_risultati["id"], "fitness": int(bird_risultati["score"] * 10 + float(bird_risultati["tempo"]))})
    return fitness