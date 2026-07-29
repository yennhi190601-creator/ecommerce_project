# import duckdb
# from tabulate import tabulate

# conn = duckdb.connect("ecommerce.db")

# df = conn.execute("""
# SELECT *
# FROM raw.raw_geolocation
# LIMIT 2
# """).fetchdf()

# print(tabulate(df, headers="keys", tablefmt="psql"))

# conn.close()

## Xem tổng quát mỗi file csv trong thư mục dataset có bao nhiêu dòng và bao nhiêu cột
# import os
# import pandas as pd

# summary = []

# for file in os.listdir("dataset"):
#     if file.endswith(".csv"):
#         df = pd.read_csv(os.path.join("dataset", file))

#         summary.append({
#             "file": file,
#             "rows": len(df),
#             "columns": len(df.columns)
#         })

# print(pd.DataFrame(summary))

## List tất cả các cột trong mỗi file csv trong thư mục dataset
import os
import pandas as pd

for file in os.listdir("dataset"):
    if file.endswith(".csv"):
        path = os.path.join("dataset", file)

        df = pd.read_csv(path, nrows=0)  # chỉ đọc header, rất nhanh

        print(f"\n📄 {file}")
        for col in df.columns:
            print(f"  - {col}")