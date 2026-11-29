/* cap input rows for the captured run */
options obs=100;

/* Macro variables the program expects the user to set (see Code/README.md). */
%let user=varamdas;
%let repo=teams-webhook-test;
%let token=unused;
%let weekly_wind="N";

/* Stand-in for the datasets that libname git json fileref=resp builds from the
   GitHub events response: small hand-written rows with the same variable names. */
libname git ".";

data git.root;
  input ordinal_root id :$12. type :$12. created_at :$20.;
  datalines;
1 100 PushEvent 2023-12-04T10:00:00Z
2 101 IssuesEvent 2023-12-05T11:30:00Z
3 102 PushEvent 2023-12-06T09:15:00Z
4 103 WatchEvent 2023-12-06T14:45:00Z
;
run;

data git.actor;
  input ordinal_root ordinal_actor id login :$12. display_login :$12. url :$40. gravatar_id :$4. avatar_url :$40.;
  datalines;
1 1 11 alice alice https://api.github.com/u/a x https://a/1
2 2 12 bob bob https://api.github.com/u/b x https://a/2
3 3 11 alice alice https://api.github.com/u/a x https://a/1
4 4 13 carol carol https://api.github.com/u/c x https://a/3
;
run;

data git.payload;
  input ordinal_root ordinal_payload;
  datalines;
1 1
2 2
3 3
4 4
;
run;

data git.payload_commits;
  length message $40;
  input ordinal_payload ordinal_commits url :$30. message & $40.;
  datalines;
1 1 https://api.github.com/c/1  Add JSON parsing step
3 2 https://api.github.com/c/2  Fix weekly window filter
;
run;

data git.payload_issue;
  length title $40;
  input ordinal_payload id url :$30. title & $40.;
  datalines;
2 900 https://api.github.com/i/1  Card shows wrong week
;
run;
