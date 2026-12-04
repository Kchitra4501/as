import pandas as pd
import matplotlib.pyplot as plt

data = {
    'Number': [1, 2, 3, 4, 5, 6],
    'State': ['Maharashtra', 'Karnataka', 'Gujarat', 'Delhi', 'Madhya Pradesh', 'Kerala'],
    'Active_Cases': [2000, 1278, 694, 235, 548, 1836],
    'Positive': [36, 45, 100, 150, 65, 87]
}

COVID_TESTS = pd.DataFrame(data)

print("Original COVID_TESTS DataFrame:")
print(COVID_TESTS)


# Show the last 2 records

print("\nLast 2 Records:")
print(COVID_TESTS.tail(2))


# Sort in desc
print("\nDataFrame Sorted by Positive Cases (Descending):")
sorted_data = COVID_TESTS.sort_values(by='Positive', ascending=False)
print(sorted_data)


# Print cases >= 100

print("\nStates with Positive Cases >= 100:")
print(COVID_TESTS[COVID_TESTS['Positive'] >= 100]['State'])


# Positive cases < 100
# and Active cases > 1000

print("\nRecords where Positive < 100 and Active Cases > 1000:")
result = COVID_TESTS[
    (COVID_TESTS['Positive'] < 100) &
    (COVID_TESTS['Active_Cases'] > 1000)
]
print(result)


# Bar chart

COVID_TESTS.plot(
    x='State',
    y=['Active_Cases', 'Positive'],
    kind='bar',
    figsize=(12, 6),
    edgecolor='black'
)

plt.title("Active and Positive COVID Cases by State")
plt.xlabel("States")
plt.ylabel("Number of Cases")
plt.xticks(rotation=45)
plt.legend(["Active Cases", "Positive Cases"])
plt.tight_layout()
plt.show()
