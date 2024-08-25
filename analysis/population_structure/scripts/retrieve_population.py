import sys
import re


def retrieve_individual_population(individualIdFile: str, metadataFile: str):
    # open individual id file
    with open(individualIdFile) as individualIds, open(metadataFile) as metadata:
        idInfoDict = dict()
        content = individualIds.read().strip().split("\n")
        for x in content:
            idInfoDict[x] = ""

        metadataContent = metadata.read().strip().split("\n")
        for info in metadataContent:
            line = info.strip().split("\t")
            id = line[0]
            population = line[2]
            if id in content:
                pop = re.sub(r'\d', '', population).replace("_", "").replace("-", "")
                idInfoDict[id] = pop

        print(idInfoDict.values())


if __name__ == "__main__":
    inputs = sys.argv
    if len(inputs) != 3:
        print("[Usage]: retrieve_population.py individualIdFile metadataFile")
        exit(1)

    individualIdFile = inputs[1]
    metadataFile = inputs[2]
    retrieve_individual_population(individualIdFile, metadataFile)
