use libass;
-- 1- Basic Retrieval
select b.BookID, b.Title, b.PublisherName
from books b
ORDER BY b.Title asc;
-- ----------------------------------------------------
-- 2- Counting Records
 select b.BookID, bk.Title, SUM(b.Number_Of_Copies) as TotalCopies
from book_copies b
JOIN books bk on b.BookID = bk.BookID
where b.BookID = 1      
GROUP BY b.BookID, bk.Title;
--   -------------------------------------------------------------------
-- 3- Joining Tables
select DISTINCT br.CardNo, br.Name
from borrower br
JOIN book_loans bl ON br.CardNo = bl.CardNo
where bl.DateOut IS NOT NULL
  AND bl.DateDue >= CURDATE();
 -- --------------------------------------------------------------------
 -- 4- Filtering with Conditions
select bk.BookID, bk.Title, bc.BranchID, bc.Number_Of_Copies
from books bk
JOIN book_copies bc ON bk.BookID = bc.BookID
where bk.PublisherName = 'Inks Pubs' 
  AND bc.Number_Of_Copies > 5;
  
  -- ----------------------------------------------------------------------
  -- 5- Multiple Joins 
select bk.Title, lb.BranchName, bc.Number_Of_Copies
from books bk
JOIN book_authors ba ON bk.BookID = ba.BookID
JOIN book_copies bc ON   bk.BookID = bc.BookID
JOIN library_branch lb ON bc.BranchID  = lb.BranchID
where ba.AuthorName  = 'Stephen King'   
  AND lb.BranchName  = 'Central'       
  AND bc.Number_Of_Copies > 0;
  -- ---------------------------------------------------------------------------
  -- 6- Aggregate Functions
select lb.BranchName, SUM(bc.Number_Of_Copies) AS TotalCopies
from book_copies bc
JOIN library_branch lb ON bc.BranchID = lb.BranchID
GROUP BY lb.BranchID, lb.BranchName
ORDER BY TotalCopies DESC
LIMIT 1;
-- ------------------------------------------------------------------------------
-- 7- Date Operations 
select bl.BookID, bk.Title, bl.DateDue,br.Name, br.Phone
from book_loans bl
JOIN borrower br ON bl.CardNo = br.CardNo
JOIN books  bk ON bl.BookID = bk.BookID
where bl.DateDue < CURDATE();
-- --------------------------------------------------------------------------
-- 8 — Subqueries
select br.CardNo, br.Name
from borrower br
where br.CardNo not in  (
    SELECT DISTINCT CardNo
    FROM book_loans);
    -- ------------------------------------------------------------------------
    -- 9 — Grouping Data
   select AuthorName, COUNT(*) AS BookCount
from book_authors
GROUP BY AuthorName
ORDER BY BookCount DESC;
-- -------------------------------------------------------------------------------------
-- 10 — Complex Query 
select lb.BranchName
FROM library_branch lb
where NOT EXISTS (
    SELECT b.BookID
    FROM books b
    WHERE b.PublisherName = 'X'
      AND NOT EXISTS (
          SELECT 1
          FROM book_copies bc
          WHERE bc.BookID = b.BookID
            AND bc.BranchID = lb.BranchID
            AND bc.Number_Of_Copies > 0
      )
);
-- -------------------------------------------------------
