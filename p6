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




#bar plot
import pandas as pd
import matplotlib.pyplot as plt
from google.colab import files
uploaded = files.upload()
df = pd.read_csv("Boston - Boston.csv")
df.columns = df.columns.str.strip().str.upper()
print("Columns:", df.columns.tolist())
chas_counts = df["CHAS"].value_counts().sort_index()
# Create bar plot
plt.bar(chas_counts.index, chas_counts.values, edgecolor="black")
# Add title and labels
plt.title("Properties on the Bank of Charles River")
plt.xlabel("CHAS (0 = No, 1 = Yes)")
plt.ylabel("Number of Observations")
# Set x-axis labels
plt.xticks([0, 1], ["No", "Yes"])
plt.tight_layout()
plt.show()
# Display counts
print(chas_counts)


#NOX and Medv
import pandas as pd
import matplotlib.pyplot as plt

# Upload CSV file
from google.colab import files
uploaded = files.upload()

# Load the dataset
df = pd.read_csv("Boston - Boston.csv")

# Clean column names
df.columns = df.columns.str.strip().str.upper()

# Create 4 scatter plots using subplots
fig, axes = plt.subplots(2, 2, figsize=(12, 10))

# 1. NOX vs MEDV
axes[0, 0].scatter(df["NOX"], df["MEDV"])
axes[0, 0].set_title("NOX vs MEDV")
axes[0, 0].set_xlabel("NOX")
axes[0, 0].set_ylabel("MEDV")

# 2. LSTAT vs MEDV
axes[0, 1].scatter(df["LSTAT"], df["MEDV"])
axes[0, 1].set_title("LSTAT vs MEDV")
axes[0, 1].set_xlabel("LSTAT")
axes[0, 1].set_ylabel("MEDV")

# 3. RM vs MEDV
axes[1, 0].scatter(df["RM"], df["MEDV"])
axes[1, 0].set_title("RM vs MEDV")
axes[1, 0].set_xlabel("RM")
axes[1, 0].set_ylabel("MEDV")

# 4. NOX vs DIS
axes[1, 1].scatter(df["NOX"], df["DIS"])
axes[1, 1].set_title("NOX vs DIS")
axes[1, 1].set_xlabel("NOX")
axes[1, 1].set_ylabel("DIS")

# Display all plots
plt.tight_layout()
plt.show()
