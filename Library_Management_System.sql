Create Database Library_Database_Analysis;
Use Library_Database_Analysis;

-- Table: tbl_publisher
CREATE TABLE tbl_publisher (
    publisher_PublisherName VARCHAR(255) PRIMARY KEY,
    publisher_PublisherAddress TEXT,
    publisher_PublisherPhone VARCHAR(15)
);

-- Table: tbl_book
CREATE TABLE tbl_book (
    book_BookID INT PRIMARY KEY,
    book_Title VARCHAR(200),
    book_PublisherName VARCHAR(255),
    FOREIGN KEY (book_PublisherName) REFERENCES tbl_publisher(publisher_PublisherName)
);

-- Table: tbl_book_authors
CREATE TABLE tbl_book_authors (
    book_authors_AuthorID INT PRIMARY KEY AUTO_INCREMENT,
    book_authors_BookID INT,
    book_authors_AuthorName VARCHAR(255),
    FOREIGN KEY (book_authors_BookID) REFERENCES tbl_book(book_BookID)
);

-- Table: tbl_library_branch
CREATE TABLE tbl_library_branch (
    library_branch_BranchID INT PRIMARY KEY AUTO_INCREMENT,
    library_branch_BranchName VARCHAR(255),
    library_branch_BranchAddress TEXT
);

-- Table: tbl_book_copies
CREATE TABLE tbl_book_copies (
    book_copies_CopiesID INT PRIMARY KEY AUTO_INCREMENT,
    book_copies_BookID INT,
    book_copies_BranchID INT,
    book_copies_No_Of_Copies INT,
    FOREIGN KEY (book_copies_BookID) REFERENCES tbl_book(book_BookID),
    FOREIGN KEY (book_copies_BranchID) REFERENCES tbl_library_branch(library_branch_BranchID)
);

-- Table: tbl_borrower
CREATE TABLE tbl_borrower (
    borrower_CardNo INT PRIMARY KEY,
    borrower_BorrowerName VARCHAR(255),
    borrower_BorrowerAddress TEXT,
    borrower_BorrowerPhone VARCHAR(15)
);

-- Table: tbl_book_loans
CREATE TABLE tbl_book_loans (
    book_loans_LoansID INT PRIMARY KEY AUTO_INCREMENT,
    book_loans_BookID INT,
    book_loans_BranchID INT,
    book_loans_CardNo INT,
    book_loans_DateOut DATE,
    book_loans_DueDate DATE,
    FOREIGN KEY (book_loans_BookID) REFERENCES tbl_book(book_BookID),
    FOREIGN KEY (book_loans_BranchID) REFERENCES tbl_library_branch(library_branch_BranchID),
    FOREIGN KEY (book_loans_CardNo) REFERENCES tbl_borrower(borrower_CardNo)
);

--                                    Task Questions

-- 1. How many copies of the book titled "The Lost Tribe" are owned by the library branch whose name is "Sharpstown"?
Select b.book_Title AS Book_Name,
       bc.book_copies_no_of_copies AS No_of_copies
From tbl_book b
Join tbl_book_copies bc
ON b.book_bookID = bc.book_copies_bookID
Join tbl_library_branch lb
ON bc.book_copies_branchID = lb.library_branch_branchID
Where b.book_title = 'The Lost Tribe'
   And lb.library_branch_branchname = 'Sharpstown';
   
-- 2. How many copies of the book titled "The Lost Tribe" are owned by each library branch?
Select lb.library_branch_branchname AS Branch_Names,
       bc.book_copies_no_of_copies AS Total_Copies
From tbl_book b
Join tbl_book_copies bc
On b.book_bookID = bc.book_copies_bookID
Join tbl_library_branch lb
On bc.book_copies_branchID = lb.library_branch_branchID
Where b.book_title = 'The Lost Tribe';

-- 3. Retrieve the names of all borrowers who do not have any books checked out.
Select br.borrower_borrowername
From tbl_borrower br
Left Join tbl_book_loans bl
On br.borrower_cardno = bl.book_loans_cardno
Where bl.book_loans_CardNo IS NULL;

-- 4. For each book that is loaned out from the "Sharpstown" branch and whose DueDate is 2/3/18, retrieve the book title, the borrower's name, and the borrower's address. 
Select b.book_title,
       br.borrower_borrowername,
       br.borrower_borroweraddress
From tbl_book b
Join tbl_book_loans bl ON
b.book_bookid = bl.book_loans_bookid
Join tbl_library_branch lb ON
bl.book_loans_branchid = lb.library_branch_branchid
Join tbl_borrower br ON
bl.book_loans_cardno = br.borrower_cardno
Where lb.library_branch_branchname = 'Sharpstown'
  And bl.book_loans_duedate = '2/3/18';
  
-- 5. For each library branch, retrieve the branch name and the total number of books loaned out from that branch.
Select lb.library_branch_branchname AS Branch_Name,
       count(bl.book_loans_loansid) AS Books_Loaned_Out
From tbl_library_branch lb
Left Join tbl_book_loans bl ON
lb.library_branch_branchid = bl.book_loans_Branchid
Group By lb.library_branch_branchName;

-- 6. Retrieve the names, addresses, and number of books checked out for all borrowers who have more than five books checked out.
Select br.borrower_borrowername,
       br.borrower_borroweraddress,
       count(bl.book_loans_bookid) AS Books_Checkedout
From tbl_borrower br
Join tbl_book_loans bl
ON br.borrower_Cardno = bl.book_loans_Cardno
Group By br.borrower_borrowername, br.borrower_borroweraddress
Having Count(bl.book_loans_bookid) > 5;

-- 7. For each book authored by "Stephen King", retrieve the title and the number of copies owned by the library branch whose name is "Central".
Select b.book_title,
       bc.book_copies_No_Of_Copies AS Total_Copies
From tbl_book b
Join tbl_book_authors ba
ON b.book_bookid = ba.book_authors_bookid
Join tbl_book_copies bc
ON b.book_bookid = bc.book_copies_bookid
Join tbl_library_branch lb 
ON bc.book_copies_branchid = lb.library_branch_branchid
Where ba.book_authors_authorname = 'Stephen King'
  And lb.library_branch_branchname = 'Central';

