import { describe, it, expect } from "vitest";
import { render, screen } from "@testing-library/react";
import { App } from "./App.jsx";

describe("App shell", () => {
  it("renders the TeamExpense title and API notice", () => {
    render(<App />);
    expect(screen.getByRole("heading", { name: "Welcome to TeamExpense!" })).toBeTruthy();
    expect(screen.getByText("The API is not connected yet.")).toBeTruthy();
  });
});
