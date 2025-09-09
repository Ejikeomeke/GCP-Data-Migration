-- Adding FOREIGN KEY to the account TABLE
ALTER TABLE accounts
ADD CONSTRAINT sales_acc_fk 
FOREIGN KEY (sales_rep_id)
REFERENCES sales_reps (id);

-- Adding FOREIGN KEY to the order TABLE
ALTER TABLE orders
ADD CONSTRAINT orders_acc_fk
FOREIGN KEY (account_id)
REFERENCES accounts (id);

-- Adding FOREIGN KEY to the sales_rep TABLE
ALTER TABLE sales_reps
ADD CONSTRAINT sales_reg_fk
FOREIGN KEY (region_id)
REFERENCES region (id);

-- Adding FOREIGN KEY to the web_events TABLE
ALTER TABLE web_events
ADD CONSTRAINT web_acc_fk
FOREIGN KEY (account_id)
REFERENCES accounts (id);
