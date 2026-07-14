#align(center)[#text(size: 16pt, weight: "bold")[Declaration]]
#v(24pt)

I declare that the work presented in this dissertation is, to the best of my
knowledge and belief, original and my own work. The material has not been
submitted, either in whole or in part, for a degree at this, or any other
university.
// Typst has no LaTeX-style live word count; insert manually if required.
#v(24pt)

Name: *First (Middle) Last name* \
Date: *#text[#{
  let m = ("January", "February", "March", "April", "May", "June",
           "July", "August", "September", "October", "November", "December")
  m.at(datetime.today().month() - 1) + ", " + str(datetime.today().year())
}]*
