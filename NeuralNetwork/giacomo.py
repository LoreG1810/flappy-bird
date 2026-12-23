import numpy as np
import random as rand
from copy import deepcopy
import json
import os
import time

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
mutazione_media = 0.0
cambiamento_mutazione = 0.5
PERCORSO_GENERAZIONE = r"C:\Users\loren\OneDrive\Desktop\flappy-bird\NeuralNetwork\FileJson\generazione.json"
PERCORSO_RISULTATI = r"C:\Users\loren\OneDrive\Desktop\flappy-bird\NeuralNetwork\FileJson\risultati.json"
TRAINING_TIME = 50

# Crea una nuova generazione sulla base di quella passata e i suoi risultati
def generate_new_gen(old_gen, risultati_gen):
    # Controlli preliminari
    if not isinstance(old_gen, dict) or not isinstance(risultati_gen, dict):
        raise TypeError("Tipo non supportato: la generazione deve essere un dict")
    if not old_gen["generazione"] == risultati_gen["generazione"]:
        raise GenError("Generazioni errate: stai paragonando 2 gen diverse")

    # Calcola il fittnes e mette gli uccelli in ordine di chi ne ha di più
    fitness = calculate_fitness(old_gen, risultati_gen)
    fitness.sort(key=lambda item: float(item["fitness"]), reverse=True)

    # Riordina la popolazione della vechia generazione per avere id e indice della lista che corrispondono in modo da poter essere ripescati in base all'id dei 4 migliori
    old_gen["popolazione"].sort(key=lambda item: int(item["id"]))
    elite = []
    for member in fitness[:4]:
        elite.append(old_gen["popolazione"][member["id"]])
    # riassegna l'id
    for i in range(len(elite)):
        elite[i]["id"] = i

    # crea le nuove matrici
    new_pop = deepcopy(elite)
    while len(new_pop) < dimensione_popolazione:
        new_pop.append({
        "id": len(new_pop),
        "W1": nuovi_pesi(elite, "W1", (N_HIDDEN, N_INPUT)),
        "b1": nuovi_pesi(elite, "b1", N_HIDDEN),
        "W2": nuovi_pesi(elite, "W2", (N_OUTPUT, N_HIDDEN)),
        "b2": nuovi_pesi(elite, "b2", N_OUTPUT)
    })

    return {
        "generazione": old_gen["generazione"] + 1,
        "popolazione": new_pop
    }

# Crea W1, b1, W2 o b2 mescolando gli élite
def nuovi_pesi(elite, chiave, forma):
    nuovi = np.empty(forma)
    for posizione in np.ndindex(forma):
        genitore = np.array(rand.choice(elite)[chiave])
        nuovi[posizione] = muta(genitore[posizione])
    return nuovi.tolist()

# Ogni tanto modifica un valore, altrimenti lo lascia uguale
def muta(valore):
    if rand.randint(1, posibilità_mutazione) == 1:
        valore += rand.gauss(mutazione_media, cambiamento_mutazione)
    return valore

# clacola il fitness per ogni singolo membro del dizionario
def calculate_fitness(gen, risultati_gen):
    # Controlli preliminari
    if not isinstance(gen, dict) or not isinstance(risultati_gen, dict):
        raise TypeError("Tipo non supportato: la generazione deve essere un dict")
    if not gen["generazione"] == risultati_gen["generazione"]:
        raise GenError("Generazioni errate: stai paragonando 2 gen diverse")

    # Calcola il fitness
    fitness = []
    for bird_risultati in risultati_gen["risultati"]:
        fitness.append({"id": bird_risultati["id"], "fitness": bird_risultati["score"] * 10 + bird_risultati["tempo"]})
    return fitness

# Legge i file json e ritorna un dict intero
def get_shi_from_json(path):
    try:
        with open(path, "r", encoding="utf-8") as file:
            return json.load(file)
    except (FileNotFoundError, PermissionError,json.JSONDecodeError):
        return None

def save_shi_to_json(path, shi):
    file_temporaneo = path + ".tmp"
    with open(file_temporaneo, "w", encoding="utf-8") as file:
        json.dump(shi, file, indent=4)

    while True:
        try:
            os.replace(file_temporaneo, path)
            return
        except PermissionError:
            time.sleep(0.05)

# Aspetta che godot finisca e poi restituisce i risultati
def wait_risultati_udate(numero_gen):
    while True:
        risultati = get_shi_from_json(PERCORSO_RISULTATI)
        if risultati is not None and risultati["generazione"] == numero_gen:
            return risultati
        time.sleep(0.2)

# Funzione principale
def main():
    # Prende la prima generazione dal file
    current_gen = get_shi_from_json(PERCORSO_GENERAZIONE)

    # Allena tante volte quante scritte nel training time
    for _ in range(TRAINING_TIME):
        risultati_current_gen = wait_risultati_udate(current_gen["generazione"])
        new_gen = generate_new_gen(current_gen, risultati_current_gen)
        save_shi_to_json(PERCORSO_GENERAZIONE, new_gen)
        current_gen = new_gen

if __name__ == "__main__":
    main()