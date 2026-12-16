---
theme: '@kenichirog/slidev-theme-stack'
themeConfig:
  look: thinking
title: Internet Voting in Norway
exportFilename: internet-voting-norway
layout: cover
---

# Internet Voting in Norway

Zhang Chenyu / Kenichiro Goto<br />Ritsumeikan University<br />e-Society · December 2026

<img src="/icons/ritsumeikan.png" class="absolute bottom-12 left-24 h-[36px]" />

---

# Norway's internet voting trials

<div class="text-[22px]">

Norway allowed voters in selected municipalities to vote online in the 2011 local election and the 2013 parliamentary election.

The system let voters verify their ballot and override a coerced vote, and voter support remained high.

However, turnout did not rise, a 2013 bug weakened the encryption of thousands of votes, and the trials ended in 2014. Since 2024, the law no longer allows new trials.

</div>

<!--
One-minute version of the whole talk. Everything after this is evidence for these three sentences.
-->

---

# Background and goals of the trials

- Norway sought to make voting more accessible for young voters, citizens abroad, and voters with disabilities [1].
- The government hoped an online channel alongside digital public services would raise turnout [1].
- Any remote voting system had to protect ballot secrecy, allow vote verification, and resist coercion [1].

<!--
Before looking at the timeline, why did Norway try internet voting at all? Voting in Norway was already easy, but turnout among young voters lagged and accessibility for voters with disabilities or abroad was a recurring concern. At the same time, remote internet voting faces a hard design tension: voters must be able to verify their vote without being able to prove how they voted to someone coercing them.
-->

---

# Internet voting in Norway, 2011–2024

Timeline of the two trials and the policy decisions that followed [1–4]

<img src="/figures/timeline.svg" class="w-full" />

<!--
Two trials, two years apart, then a quick stop. The long gap after 2014 is the point: nothing happened in elections, only reports, and then a new law.
-->

---

# Scope of the 2011 and 2013 trials

Map of the 2013 trial municipalities and comparison of both trials [1, 5, 6]

<div class="grid grid-cols-[220px_1fr] gap-10 items-center">

<img src="/photos/trial-municipalities-2013.png" class="h-[300px] mx-auto" />

<div class="text-[23px]">

| | 2011 | 2013 |
|---|---|---|
| Election | Local | Parliamentary |
| Municipalities | 10 | 12 |
| Internet voting | Advance only | Advance only |
| Paper ballot | Available | Available |

</div>

</div>

<!--
The 2011 municipalities were Bodø, Bremanger, Hammerfest, Mandal, Radøy, Re, Sandnes, Tynset, Vefsn and Ålesund. In 2013 Larvik and Fredrikstad joined. They span the whole country, from the far north to the south coast.
Internet voting was an extra channel during advance voting, not a replacement for paper. Run by the Ministry of Local Government. Scytl built the system, Evry was the main contractor. Voters logged in with MinID.
-->

---

# Casting an internet vote

Steps to cast an internet vote in advance voting; return code highlighted [7]

<img src="/figures/voting-steps.svg" class="w-full mt-4" />

<!--
Voters logged in with MinID, the national login for public services: national ID number, password, and a PIN sent by SMS. They chose a party in the browser, and a few seconds later an SMS with a return code arrived. The next two slides explain what that code is for, and why voting again was allowed.
-->

---

# Re-voting to prevent coercion

Sequence of votes cast by a single voter, with the counted ballot highlighted [7]

<img src="/figures/revoting.svg" class="w-full mt-6" />

<!--
Say someone forces you to vote for their party at home. You can vote again online later, alone, and only the last internet vote counts. And a paper vote at a polling station cancels every internet vote. The person who watched you vote can never know whether that vote is the one that counts.
-->

---

# Return codes for vote verification

Illustrative return-code check: the SMS after voting and the voter's poll card [7, 8]

<img src="/figures/return-code-example.svg" class="w-full" />

<!--
Every voter got a poll card by mail with a different four-digit code for each party. After voting online, an SMS arrives with one code. If it matches the party you chose, the system recorded your vote as intended. The codes are computed cryptographically, so the server that sends the SMS does not learn your vote. The codes on this slide are made up.
-->

---

# Internet votes in the 2013 election

Bar chart of internet voting uptake in the 12 trial municipalities [9, 10]

<img src="/figures/votes-2013.svg" class="w-full" />

<!--
About 70,000 people voted online. Out of everyone who actually voted in those municipalities, that is roughly a third (reports give 36 to 38 percent). The eligible-voter count is approximate.
-->

---

# Turnout before, during and after the trials

Turnout trends in the trial municipalities and Norway overall, by election [11]

<img src="/figures/turnout.svg" class="w-full" />

<!--
Trial municipalities pooled: total votes over total eligible voters. If internet voting had brought new voters, the orange line would jump toward the blue one in the shaded year. It does not: both lines move together, in local and in parliamentary elections.
-->

---

# Evaluation of voter behavior and attitudes

- Post-trial evaluation surveys found most internet voters would have voted anyway, bringing few new voters [12, 13].
- Support for internet voting stayed high, even when voters were informed of the risks to ballot secrecy [12].
- Trust in the election process rose slightly from 2011 to 2013 [12].

<!--
From the evaluation by the Institute for Social Research (ISF). The researchers' point: voting in Norway is already easy, so a new channel mostly served people who were going to vote anyway.
-->

---

# Encryption bug in the 2013 voting client

<div class="grid grid-cols-[1fr_170px] gap-10 items-center">

<div>

- A programming error in the voting client weakened the encryption of about 29,000 votes [14].
- An administrator with access to the ballot box could have decrypted those votes without the secret key [14].
- The government fixed the client, tightened server access, and stated that the election result was not affected [14].

</div>

<img src="/icons/lock-open.svg" class="w-full" />

</div>

<!--
A cryptographer on the electoral committee judged the encryption so weak that those votes were close to plaintext. Nothing suggests anyone read them, but ballot secrecy depended on nobody trying.
-->

---

# Reasons for ending the trials in 2014

<div class="grid grid-cols-[1fr_280px] gap-10 items-start">

<div>

- Turnout did not rise, so further trials were judged not worth the cost [2, 15].
- Security concerns persisted, and broad political consensus was never reached [2].
- Political trust, more than voter trust, decided the outcome [13].

</div>

<figure>
<img src="/photos/erna-solberg-2014.jpg" class="w-full rounded" />
<figcaption>Erna Solberg, Prime Minister from October 2013 [16]</figcaption>
</figure>

</div>

<!--
The 2013 election brought a Conservative-led government under Erna Solberg. In June 2014 its Ministry of Local Government said there was no broad political wish for internet voting, and that more trials would be a waste of money and time.
-->

---

# Internet voting in Norway after 2014

<div class="grid grid-cols-[1fr_320px] gap-10 items-start">

<div>

- No national or local election has used internet voting since 2013.
- In 2020, the Election Act Commission concluded that the technology was not sufficiently secure [3].
- The May 2024 Election Act contains no provisions for trials, despite ongoing calls from disability organizations for accessible internet voting [4].

</div>

<figure>
<img src="/photos/advance-voting-oslo-2021.jpg" class="w-full rounded" />
<figcaption>Paper advance voting in Oslo, 2021 [17]</figcaption>
</figure>

</div>

<!--
Today advance voting looks like this: a booth in a park, paper ballots, bring your ID. A government study in 2023 looked at electronic voting again, but the new Act removed the legal basis for pilots. Any new trial would need a change in the law.
-->

---

# Trade-offs of the Norwegian system

Comparison of strengths and drawbacks observed in the 2011 and 2013 trials

<div class="text-[21px] mt-4">

| Pros | Cons |
|---|---|
| Coercion resistance through re-voting | No measurable increase in turnout |
| Vote verification via return codes | High cost relative to the benefit |
| Strong voter support and convenience | Single client bug risked ballot secrecy |
| Potential accessibility for disabled voters | Difficult to sustain broad political trust |

</div>

<!--
Putting both sides together: the technical design solved real usability and coercion problems, and voters liked it. Yet the downsides were decisive: no turnout gain to justify the cost, and a single implementation error was enough to undermine political trust.
-->

---

# Lessons and our perspective

<div class="text-[22px]">

Norway showed that internet voting can let voters verify their ballot and override a coerced vote, and that voters will use it. Yet it brought few new voters, and a single bug helped erode the political support the trials depended on.

In our view, replacing paper ballots with general internet voting is not justified while paper voting is already accessible and trusted. Future efforts should focus on targeted accessibility for voters with disabilities or citizens abroad, backed by open security audits and cross-party consensus.

</div>

<!--
Leave this slide on during questions.
-->

---

# References

<div class="text-[12.5px] leading-snug columns-2 gap-8">

1. Ministry of Local Government and Modernisation, "The e-vote trial", regjeringen.no.
2. Ministry of Local Government and Modernisation, "Internet voting pilot to be discontinued", 2014.
3. NOU 2020: 6, "Free and secret elections: New Election Act", 2020.
4. OSCE/ODIHR, "Norway, Parliamentary Elections 2025: Election Expert Team Final Report", 2026.
5. Teknisk Ukeblad, "Alvorlige feil i e-valgsystemet", 2012.
6. K. Vangen, "Parliamentary election 2013, Norway, internet voting", Wikimedia Commons, CC BY-SA 3.0.
7. Council of Europe, "Norway e-voting report", GGIS(2010)10.
8. K. Gjøsteen, "The Norwegian Internet Voting Protocol", IACR ePrint 2013/473.
9. H. Nore, "Internet voting in Norway: Can we trust", KRD presentation, OAS seminar.
10. ITProPortal, "Norway abandons e-voting trial while UK presses ahead with similar scheme", 2014.
11. Statistics Norway, tables 09475, 08243 and 08093, data.ssb.no.
12. Institute for Social Research, "Internet voting: English summary", evaluation of the 2013 trial.
13. Science Norway, "No more online voting in Norway".
14. OSCE/ODIHR, "Norway, Parliamentary Elections 2013: Election Assessment Mission Report".
15. NPR, "Norway does a Ctrl-Alt-Delete on e-voting experiment", 2014.
16. P. Ingebrigtsen / Arctic Frontiers, "Erna Solberg 2014-01-21", Wikimedia Commons, CC BY 3.0.
17. H. A. Rosbach, "Stortingsvalget 2021, valglokale bydel Frogner i Oslo", Wikimedia Commons, CC BY-SA 4.0.

Icons: Lucide, ISC License. MinID logo: Wikimedia Commons, public domain.

</div>
