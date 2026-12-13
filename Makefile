.PHONY: test demo grafico clean

test:
	./bin/ara359 test

demo:
	./bin/ara359 demo

grafico:
	./bin/ara359 grafico > assets/grafico.svg

clean:
	rm -rf build
