# From Colab:
import pandas as pd
import matplotlib.pyplot as plt


from google.colab import files
uploaded = files.upload()

df = pd.read_csv("Boston - Boston.csv") # or else put the path here.csv

numeric_columns = df.select_dtypes(include="number")

# Plot histograms
numeric_columns.hist(
    figsize=(15, 12),
    bins=20,
    edgecolor="black"
)

plt.suptitle("Histograms of All Numeric Columns", fontsize=16)
plt.tight_layout()
plt.show()

#KDE plot:
import pandas as pd
import matplotlib.pyplot as plt

from google.colab import files
uploaded = files.upload()

df = pd.read_csv("Boston - Boston.csv")

numeric_columns = df.select_dtypes(include="number")

numeric_columns.plot(
    kind="kde",
    subplots=True,
    layout=(4, 4),
    figsize=(16, 12),
    sharex=False,
    legend=False
)

plt.suptitle("KDE Plots of All Numeric Columns in Boston Dataset", fontsize=16)
plt.tight_layout()
plt.show()
