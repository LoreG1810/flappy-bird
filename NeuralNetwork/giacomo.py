import numpy as np
import random as rand

class GenError(Exception):
    def __init__(self, value):
        self.value = value


class SortingError(Exception):
    def __init__(self, value):
        self.value = value

# Variabili da regolare
dimensione_popolazione = 50
N_INPUT =  4
N_HIDDEN = 4
N_OUTPUT = 1
posibilità_mutazione = 5 # espressa come 1/ numero della variabile
mutazione_media = 0.2
cambiamento_mutazione = 0.5

# Crea una nuova generazione sulla base di quella passata e i suoi risultati
def generate_new_gen(old_gen, risultati_gen):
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
    # riassegna l'id
    for i in range(len(elite)):
        elite[i]["id"] = i

    # crea le nuove matrici
    new_pop = elite.deepcopy()
    while len(new_pop) < dimensione_popolazione:
        # Nuovo id
        new_id = len(new_pop)
        # Nuovo W1
        new_W1 = np.empty(N_HIDDEN, N_INPUT)
        for riga in range(len(new_W1)):
            for colonna in range(len(new_W1[riga])):
                new_W1[riga][colonna] = elite[rand.randint(0, 4)]["W1"][riga][colonna]
                if rand.randint(1,posibilità_mutazione) == 1:
                    new_W1[riga][colonna] += rand.gauss(mutazione_media, cambiamento_mutazione)
        # Nuovo b1
        new_b1 = np.empty(N_HIDDEN)
        for riga in range(len(new_b1)):
            new_b1[riga] = elite[rand.randint(0, 4)]["b1"][riga]
            if rand.randint(1,posibilità_mutazione) == 1:
                new_b1[riga] += rand.gauss(mutazione_media, cambiamento_mutazione)
        # Nuovo W2
        new_W2 = np.empty(N_HIDDEN, N_INPUT)
        for riga in range(len(new_W2)):
            for colonna in range(len(new_W2[riga])):
                new_W2[riga][colonna] = elite[rand.randint(0, 4)]["W2"][riga][colonna]
                if rand.randint(1,posibilità_mutazione) == 1:
                    new_W2[riga][colonna] += rand.gauss(mutazione_media, cambiamento_mutazione)
        # Nuovo W2
        new_b2 = np.empty(N_HIDDEN)
        for riga in range(len(new_b2)):
            new_b2[riga] = elite[rand.randint(0, 4)]["b2"][riga]
            if rand.randint(1,posibilità_mutazione) == 1:
                new_b2[riga] += rand.gauss(mutazione_media, cambiamento_mutazione)

        new_pop.append({"id": new_id, "W1": new_W1, "b1": new_b1, "W2": new_W2, "b2": new_b2})

    return {
        "generazione": old_gen["generazione"] + 1,
        "popolazione": new_pop
    }
    
        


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