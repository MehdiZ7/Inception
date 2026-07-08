NAME = inception
SRCS = ./srcs/docker-compose.yml
DATA_PATH = /home/$(USER)/data

all:
	mkdir -p $(DATA_PATH)/mariadb $(DATA_PATH)/wordpress
	docker compose -f $(SRCS) up -d --build

clean:
	docker compose -f $(SRCS) down

fclean:
	-docker compose -f $(SRCS) down -v --rmi all
	sudo rm -rf $(DATA_PATH)/mariadb $(DATA_PATH)/wordpress

re: fclean all

.PHONY: all clean fclean re
