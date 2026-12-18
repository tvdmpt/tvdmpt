<img src="./assets/cover.svg" width="100%" alt="Vladislav Grekov · QA Engineer · Web and API Testing">

**Open to QA roles** &nbsp; · &nbsp; Moscow or remote &nbsp; · &nbsp; [Telegram](https://t.me/sightlessshadow) &nbsp; · &nbsp; [Email](mailto:t_v.d.grekov@mpt.ru)

My first project helped my teammates dial in espresso. I went on to build three tools for **ONE AND DOUBLE** while studying software testing. Two of them are now used in **18 coffee shops**. I still get feedback from staff almost every day.

## Projects

**Shift** &nbsp; / &nbsp; 18 shops  
Staff submit photo checklists in Telegram. Managers review them and request corrections. I also integrated my [espresso trainer](https://github.com/tvdmpt/espresso-trainer) into the app.  
[Explore the test cases →](./qa/shift.md)

**Barista Lab** &nbsp; / &nbsp; 18 shops  
A recipe trainer with step-by-step exercises, hints and a leaderboard. A correct answer earns half a point if the player used a hint.  
[Source code →](https://github.com/tvdmpt/Barista-Lab) &nbsp; · &nbsp; [Scoring tests →](https://github.com/tvdmpt/Barista-Lab/blob/main/test.cjs)

**Inventory Transfers** &nbsp; / &nbsp; 3 shops  
Teams track products moving between locations. A sample SQL check flags missing or duplicate entries on either side of a transfer.  
[Try the SQL example →](./qa/transfers.sql)

## Tools and skills

<p>
  <img src="./assets/postman.svg" width="76" alt="Postman">
  <img src="./assets/googlechrome.svg" width="76" alt="Chrome DevTools">
  <img src="./assets/microsoftsqlserver.svg" width="76" alt="SQL Server">
  <img src="./assets/postgresql.svg" width="76" alt="PostgreSQL">
  <img src="./assets/python.svg" width="76" alt="Python">
  <img src="./assets/javascript.svg" width="76" alt="JavaScript">
  <img src="./assets/csharp.svg" width="76" alt="C#">
  <img src="./assets/cloudflare.svg" width="76" alt="Cloudflare">
</p>

**Testing** &nbsp; Manual testing, regression testing, REST APIs, boundary value analysis and decision tables.  
**Verified on hh.ru** &nbsp; English B2 · SQL, Python, JavaScript and C# at basic level.

<details>
<summary>How I test a scoring rule</summary>

A player gets the correct answer on the second try. How many points should they get? In Barista Lab, the answer depends on the type of exercise.

| Scenario | Expected points |
| --- | ---: |
| Correct on the first attempt without a hint | 1 |
| Used a hint before answering correctly | 0.5 |
| Corrected a wrong pump dose | 0.5 |
| Corrected a wrong multiple-choice answer | 0 |

For a round with these four steps, I expect **2 out of 4 points (50%)**. I would also check that the progress indicator reaches 100% because the player completed every step.

</details>
