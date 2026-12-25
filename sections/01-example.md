
# Olar

Some nice text about [@msp430] that you should know. 

## What is Lorem Ipsum?

Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.

## Why do we use it?

It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like), see figure \ref{lena}.

![Lena is over here \label{lena}](assets/lena.png "lena")


## Where does it come from?

Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and [Why do we use it?](#why-do-we-use-it) of "de Finibus Bonorum et Malorum" (The Extremes of Good and Evil) by Cicero, written in 45 BC. This book is a treatise on the theory of ethics, very popular during the Renaissance. The first line of Lorem Ipsum, "Lorem ipsum dolor sit amet..", comes from a line in section 1.10.32.

$$ y = mx +b $$

The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum" by Cicero are also reproduced in their exact original form, accompanied by English versions from the 1914 translation by H. Rackham.

  
\begin{equation} \label{eq1}
\begin{split}
A & = \frac{\pi r^2}{2} \\
 & = \frac{1}{2} \pi r^2
\end{split}
\end{equation}

When $a \ne 0$, there are two solutions to $(ax^2 + bx + c = 0)$ and they are

$$ x = \frac{-b \pm \sqrt{b^2-4ac}}{2a} $$


# Introduction

Digital computing is based on the representation and manipulation of information using discrete values. Most modern computers use the binary system, in which information is represented by two possible states: `0` and `1`.

These states can be physically implemented using electronic circuits, such as transistors, which operate as switches.

A binary digit is called a *bit*. A collection of eight bits forms a *byte*.

# Images

Images can be included directly using Markdown syntax.

![Lena test image.](assets/lena.png "Lena")

The image above is a classic test image frequently used in image processing and computer vision experiments.

# Mathematical Expressions

Mathematical expressions can be written inline, such as \(f(x) = ax + b\), or displayed as independent equations.

For example, the conversion of a binary number into its decimal representation can be expressed as:

$$
N = \sum_{i=0}^{n-1} b_i 2^i
$$

where \(b_i\) represents each binary digit.

Numbered equations can also be written using native LaTeX environments:

\begin{equation}
\label{eq:ohm}
V = R \cdot I
\end{equation}

Equation \ref{eq:ohm} represents Ohm's law, where voltage is the product of resistance and electric current.

# Source Code

## Markdown Code Blocks

Pandoc can convert fenced code blocks into LaTeX listings.

The following example implements a simple binary-to-decimal conversion:

```python
def binary_to_decimal(binary):
    return int(binary, 2)


value = "1011"
result = binary_to_decimal(value)

print(f"{value} = {result}")
```

## External Source Files

It is also possible to include source code stored in separate files.

The following example includes a Python file directly from the project:

\lstinputlisting[
    style=academic,
    language=Python,
    caption={Binary conversion example},
    label={lst:binary}
]{src/example.py}

This approach is useful when documenting source code that is maintained independently from the document.

## Diagrams


Diagrams like: 

```latex
\begin{tikzpicture}
    \node[draw] (A) {Input A};
    \node[draw, right=of A] (B) {AND};
    \node[draw, right=of B] (C) {Output};

    \draw[->] (A) -- (B);
    \draw[->] (B) -- (C);
\end{tikzpicture}
```

would be rendered like:

\begin{tikzpicture}
    \node[draw] (A) {Input A};
    \node[draw, right=of A] (B) {AND};
    \node[draw, right=of B] (C) {Output};

    \draw[->] (A) -- (B);
    \draw[->] (B) -- (C);
\end{tikzpicture}

# Conclusion

This document demonstrates some of the features available when using Markdown as the primary source format for a LaTeX document.

Text, images, mathematical expressions, source code, and generated diagrams can coexist in the same document while preserving the flexibility of the LaTeX typesetting system.
