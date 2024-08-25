import sys


def retrieve_valid_sample_id(file_path: str, missingness_threshold: float):
    good_samples: list[str] = []
    row_number: int = 0

    with open(file_path) as file:
        for line in file.readlines():
            if row_number == 0:
                row_number += 1
                continue

            line = line.strip().split("\t")
            frequency = float(line[4])
            if frequency <= missingness_threshold:
                good_samples.append(line[0])
            row_number += 1

    print(",".join(good_samples))


if __name__ == '__main__':
    if len(sys.argv) < 3:
        print("[Usage]: python sample_missingness.py sample_file missingness_threshold")
        exit(1)
    file_path = sys.argv[1]
    threshold = float(sys.argv[2])
    retrieve_valid_sample_id(file_path, threshold)
