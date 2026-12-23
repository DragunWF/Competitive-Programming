# https://leetcode.com/problems/change-data-type/description/

import pandas as pd

def changeDatatype(students: pd.DataFrame) -> pd.DataFrame:
    df = students.copy()
    df["grade"] = df["grade"].astype(int)
    return df