import numpy as np


class Layer:
    def __init__(self, n_input: int, n_output: int):
        if not isinstance(n_input, int) and not isinstance(n_output, int):
            raise TypeError("Tipo non supportato: il numero di input e di output deve essere un int")

        self.X = np.empty(n_input, dtype=float)
        self.W = np.empty((n_output, n_input), dtype=float)
        self.b = np.empty(n_output, dtype=float)

    def forward(self):
        return np.dot(self.W, self.X) + self.b