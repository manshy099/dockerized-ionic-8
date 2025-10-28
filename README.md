# dockerized-ionic-8
Dockerfile, compose-yaml for run ionic app in local machine

## Installation

Add those files „Dockerfile, compose.yaml, .dockerignore“ in your project absolute path

you can run 

```docker compose up –build```

Or 

build an image:

```docker build -t ionic-docker .```

Then run this image:

```docker run -p 8100:8100 --name ionic-docker-app ionic-docker```

your ionic app will be reachable under 
```localhost:8100```


## License

[MIT](https://choosealicense.com/licenses/mit/)