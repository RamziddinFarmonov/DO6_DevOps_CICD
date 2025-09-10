stages:
  - build
  - style
  - integration_test  # 👈 Yangi bosqich

build-job:
  stage: build
  script:
    - sudo apt update && sudo apt install -y make
    - cd code-samples
    - make
  artifacts:
    paths:
      - code-samples/build/
    expire_in: 30 days
  tags:
    - CI_CD

style_check:
  stage: style
  script:
    - if ! command -v clang-format &> /dev/null; then echo "Clang-format yo'q, test o'tkazildi"; exit 0; fi
    - cd code-samples
    - if [ -n "$(ls *.c 2>/dev/null)" ]; then
        clang-format -n -Werror --style=Google *.c
        echo "success" > style_status.txt
      else
        echo "Hech qanday .c fayl topilmadi" > style_status.txt
      fi
  artifacts:
    paths:
      - code-samples/style_status.txt
    expire_in: 30 days
  tags:
    - CI_CD
