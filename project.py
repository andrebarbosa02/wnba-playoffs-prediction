import pandas as pd
import sqlite3

"""from sklearn import tree
from sklearn.metrics import accuracy_score, precision_score, recall_score
dataset = pd.read_csv('Dataset/teams.csv')
sorted_dataset = dataset.sort_values(by='year',ascending=False)
last_year_rows = 13
total_rows = sorted_dataset.shape[0]
train_size = last_year_rows - 1

test = sorted_dataset[0:train_size]
train = sorted_dataset[train_size:]

y_train = train['playoff']
X_train =train[["o_fgm","o_fga","o_ftm","o_fta","o_3pm","o_3pa","o_oreb","o_dreb","o_reb","o_asts","o_pf"]]
y_test = test['playoff'] 
X_test =test[["o_fgm","o_fga","o_ftm","o_fta","o_3pm","o_3pa","o_oreb","o_dreb","o_reb","o_asts","o_pf"]]


clf = tree.DecisionTreeClassifier()
clf = clf.fit(X_train, y_train)

y_pred = clf.predict(X_test)


print(y_pred)
print(y_test)

print("Accuracy:",accuracy_score(y_test,y_pred))
print("Precision:",precision_score(y_pred,y_test,average="macro")) # ver o que é o average
print("Recall:",recall_score(y_test,y_pred,average=None))
"""
"""
team_dataset = pd.read_csv('Dataset/teams.csv')
player_dataset = pd.read_csv('Dataset/players_teams.csv')

team_dataset_geral = team_dataset[team_dataset['year'] == 6]
player_dataset = player_dataset[player_dataset['year'] == 6]
team_dataset = team_dataset_geral[team_dataset_geral['tmID'] == 'SEA']
player_dataset = player_dataset[player_dataset['playerID'] == 'jacksla01w']

team_dataset_geral['tmUpper'] = team_dataset_geral['tm']

for(columnName,columnData) in team_dataset.items():
    print("Column name is " + columnName + " with values: " + str(columnData.values)) 

for(columnName,columnData) in player_dataset.items():
    print("Column name is " + columnName + " with values: " + str(columnData.values)) 

for(columnName,columnData) in team_dataset_geral.items():
    print("Column name is " + columnName + " with values: " + str(columnData.values))


"""
conn = sqlite3.connect('basketballPlayoffs.db')

#query =
"""
CREATE TABLE merged_df AS
SELECT t.*, pt.playerID, pt.stint, pt.GP AS GPp, pt.GS AS GSp, pt.minutes AS minutesp, pt.points AS pointsp, pt.oRebounds AS oReboundsp,
       pt.dRebounds AS dReboundsp, pt.rebounds AS reboundsp, pt.assists AS assistsp, pt.steals AS stealsp, pt.blocks AS blocksp, pt.turnovers AS turnoversp, pt.PF AS PFp, pt.fgAttempted AS fgAttemptedp,
       pt.fgMade AS fgMadep, pt.ftAttempted AS ftAttemptedp, pt.ftMade AS ftMadep, pt.threeAttempted AS threeAttemptedp, pt.threeMade AS threeMadep
FROM teams t
JOIN players_teams pt ON t.year = pt.year AND t.tmID = pt.tmID;
"""

#"conn.execute(query)
#conn.commit()

merged_df = pd.read_sql_query('SELECT * FROM merged_df', conn)
teams_df = pd.read_sql_query('SELECT * FROM teams', conn)

merged_df.drop(['franchID','confID','divID','rank','seeded','firstRound','playoff','semis','finals','name'],axis=1,inplace=True)

def get_player_stat(playerID,year,tmID,stat):
    player = merged_df[(merged_df['playerID'] == playerID) & (merged_df['year'] == year) & (merged_df['tmID'] == tmID)]
    return player[stat].values[0]
print(get_player_stat('jacksla01w',6,'SEA','minutesp'))
print(merged_df.head())









