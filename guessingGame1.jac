"""AI-powered Number Guessing Game"""

import random;
import byllm.llm;

glob llm = None;

# give_hint inlined below to avoid dialect-specific function declaration
walker GuessGame {
    has guess: int;

    can start with root entry {
    }
    can process_guess with turn entry {
        if guess == turn.correct_number {
            print(f"🎉 Correct! The number was {turn.correct_number}.");
        } else {
            hint = f"Try something {( 'higher' if guess < turn.correct_number else 'lower' )}!";
            print(f"❌ Wrong guess: {guess}. Hint: {hint}");
        }
    }
}

node turn {
    has correct_number: int = random.randint(1, 10);
}

with entry:__main__ {
    # Initialize LLM at runtime
    llm = byllm.llm.Model(model_name="gemini/gemini-2.0-flash", verbose=False);

    root spawn GuessGame(3);
    root spawn GuessGame(7);
    root spawn GuessGame(5);
    root spawn GuessGame(2);
}
