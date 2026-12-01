report.html: report.Rmd code/table.R code/figure.R output/region_summary.rds
	Rscript -e "rmarkdown::render('report.Rmd')"

output/region_summary.rds: code/clean_data.R data/vaccination.csv
	Rscript code/clean_data.R
	
.PHONY: clean 
clean:
	rm -f output/*.rds report.html
	rm -f report/report.html

.PHONY: install
install: 
	Rscript -e "renv::restore(prompt = FALSE)"
	
.PHONY: docker-run
docker-run:
	mkdir -p report
	docker run --rm --platform linux/amd64 -v "$(CURDIR)/report:/project/report" kristybaus/data550-final
