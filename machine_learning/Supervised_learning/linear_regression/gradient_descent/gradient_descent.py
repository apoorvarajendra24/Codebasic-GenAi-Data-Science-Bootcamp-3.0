import numpy as np
import pandas as pd

def gradient_descent(x, y, epochs=3000, lr=0.01):
    m , b = 0.0, 0.0
    
    for epoch in range(epochs):
        y_pred = m*x + b
        error = y - y_pred

        cost_func = np.mean(error**2)

        dm = -2*np.mean(error*x)
        db = -2*np.mean(error)

        m-= dm*lr
        b-= db*lr

        print(f"m : {m}, b : {b}, epoch = {epoch}, cost : {cost_func}")

if __name__ == "__main__":
    x = np.array([1,2,3,4,5])
    y= np.array([5,7,9,11,13])

    df = pd.read_csv("home_prices.csv")
    

    gradient_descent(x, y)