#include <iostream>
#include <fstream>
#include <sstream>
#include <string>

using namespace std;

const string PREV_FILE = "prev.txt";
const int MAX_SIZE = 10;

double read_prev() {
    ifstream file(PREV_FILE);
    if (!file) {
        return 1.0;
    }

    string prev;
    getline(file, prev);
    return stod(prev);
}

void write_prev(double result) {
    ofstream file(PREV_FILE);
    file << result;
}

int main() {
    string input;
    cout << "Enter numbers (with space separator): ";
    getline(cin, input);

    string echo_command = "echo You entered: " + input;
    system(echo_command.c_str());

    istringstream stream(input);
    double nums[MAX_SIZE];
    int index = 0;
    double num;

    while (stream >> num) {
        nums[index++] = num;
    }
    double total = 0;
    for (double num : nums){ 
        total += num;
    }

    double prev = read_prev();
    double result = total / prev;

    if (result == 0) {
        result = 1;
    }

    cout << "Result: " << result;
    write_prev(result);

    return 0;
}