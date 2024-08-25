import string
import sys


def retrieve_sample_id(file_paths: list[str]):
    nimr_samples: list[str] = []
    row_number: int = 0

    # read file
    for file_path in file_paths:
        with open(file_path) as file:
            for line in file.readlines():
                if row_number == 0:
                    row_number += 1
                    continue

                line = line.split("\t")
                print(line)
                sample_id = line[0]
                external_id = line[2]

                if is_subset_of_any(external_id, ["NGOG", "NGOS", "IJEDE", "NGO"]):
                    nimr_samples.append(sample_id)

                row_number += 1

    print(len(nimr_samples))
    print(",".join(nimr_samples))


def is_subset_of_any(string: str, string_list: list[str]) -> bool:
    print(string)
    print(string_list)
    print("------------")
    for s in string_list:
        if set(s).issubset(set(string)):
            return True
    return False


if __name__ == '__main__':

    excel_file_paths: list[str] = []
    for i in sys.argv[1:]:
        excel_file_paths.append(i)

    retrieve_sample_id(excel_file_paths)
