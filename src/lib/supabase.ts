import { createClient } from '@supabase/supabase-js';

const supabaseUrl = 'https://xllymmoqkerepgdxcoxz.supabase.co';
const supabaseKey =
	'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhsbHltbW9xa2VyZXBnZHhjb3h6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDA5NDc0MTcsImV4cCI6MjA1NjUyMzQxN30.eMVFfC4D7NLFfWhk19eulArKOURkh9Z8-l0oDNus4B8';

export const supabase = createClient(supabaseUrl, supabaseKey);
