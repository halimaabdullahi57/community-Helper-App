# Community Helper App – Shop Stock Helper

**Power Learn Project | Dart Lesson 1 and Lesson 2**

## 1. Problem statement

Small shop owners can find it difficult to remember how many products remain in stock. They may fail to notice products that are running low or are already out of stock.

**Who:** A small shop owner  
**Finds it hard to:** Keep track of products and know what needs restocking  
**Because:** Stock quantities are sometimes recorded from memory or on paper  
**My program helps them to:** Store product details, check stock status, list products that need attention, and calculate stock value.

## 2. Sustainable Development Goal

This project supports **SDG 8 – Decent Work and Economic Growth** by helping a small business organize its stock and make better day-to-day decisions.

## 3. Features

- Stores eight sample products in a list.
- Uses a `ShopProduct` class to describe each product.
- Gives each product an `OK`, `LOW`, or `OUT` status.
- Displays products in alphabetical order.
- Filters products that need attention.
- Counts products by stock status and category.
- Calculates the total value of the stock.
- Handles a missing supplier phone number safely.
- Uses made-up sample contact numbers only.

## 4. Project files

```text
Community_Helper_App/
├── main.dart
└── README.md
```

## 5. Requirements

Install the Dart SDK or Flutter SDK and make sure the `dart` command works in your terminal.

Check the installation:

```bash
dart --version
```

## 6. How to run the program

1. Open the `Community_Helper_App` folder in VS Code.
2. Open the terminal in VS Code.
3. Run:

```bash
dart run main.dart
```

You can also run:

```bash
dart main.dart
```

The program prints a stock report in the terminal. It does not need internet access or a database.

## 7. Important code concepts explained

| Dart concept | How this project uses it |
|---|---|
| Variables | Store counts, categories and total stock value |
| Data types | `String`, `int`, `double` and `String?` |
| Class | `ShopProduct` describes a product |
| Object | Each product in the list is an object |
| List | Holds all eight products |
| If / else | Decides whether stock is OK, LOW or OUT |
| Loop | Goes through products and prints information |
| Function | `printHeader()` and `formatMoney()` are reusable |
| `where()` | Filters products that need attention |
| `sort()` | Arranges products alphabetically |
| `map()` | Gets category names from products |
| `fold()` | Adds the total value of all stock |
| Null safety | `supplierPhone` can be null; `??` displays a safe message |

### Understanding the stock status

- `OUT`: quantity is 0.
- `LOW`: quantity is between 1 and 3.
- `OK`: quantity is more than 3.

### Understanding null safety

The supplier phone for Sandals is deliberately set to `null`. This line prevents the program from displaying a missing value or crashing:

```dart
final phone = product.supplierPhone ?? 'Not available';
```

The `??` operator uses `Not available` when the phone number is null.

## 8. Three Day 0 reflection questions

Answer honestly before studying or changing the program. It is acceptable to write “I don't know yet.”

1. **You have 50 product names and prices. How would you keep them in a program?**  
   My Day 0 answer: ______________________________________

2. **One shop has no phone number. What could go wrong, and how would you handle it?**  
   My Day 0 answer: ______________________________________

3. **Why is it useful to put code inside a function?**  
   My Day 0 answer: ______________________________________

## 9. Day 10 reflection

Return to the same three questions and answer them again using what you have learned. Compare your Day 0 and Day 10 answers. Write down:

- What I understand now.
- Which part of my program I can explain confidently.
- What I learned from Lesson 2.
- What I still need to practise.

Do not fill in Day 10 answers before you have completed the learning.

## 10. Suggested GitHub progress

The assignment asks for at least five commits on different days. Make real changes and commit them as you work; do not make five empty commits.

Example progress:

1. `Day 1: Add project problem statement and README`
2. `Day 2: Create ShopProduct class`
3. `Day 3: Add sample product list and stock status`
4. `Day 4: Add sorting and low-stock filter`
5. `Day 5: Add category summary and total stock value`
6. `Day 6: Add null safety and improve output`
7. `Day 7: Update explanations and test the program`

To upload your project to GitHub, create a repository first, then use the repository URL in the commands below:

```bash
git init
git add .
git commit -m "Create community helper app"
git branch -M main
git remote add origin YOUR_GITHUB_REPOSITORY_URL
git push -u origin main
```

For later updates:

```bash
git add .
git commit -m "Describe the change you made"
git push
```

## 11. AI use declaration

I used ChatGPT to help me plan the project, understand Dart concepts, and prepare an example structure. I will run the program, study the code, test it, make my own changes, and explain how each part works. I will only submit work that I understand.

## 12. Final checklist

- [ ] I can run `main.dart` without errors.
- [ ] I can explain the `ShopProduct` class and its fields.
- [ ] I can explain how the list stores product objects.
- [ ] I can explain the `if` and `else` stock status rules.
- [ ] I can explain the loop, functions, `where`, `sort`, `map` and `fold`.
- [ ] I understand why the supplier phone can be null.
- [ ] I have answered the Day 0 questions honestly.
- [ ] I have made at least five meaningful GitHub commits on different days.
- [ ] I will answer the same questions again on Day 10.
