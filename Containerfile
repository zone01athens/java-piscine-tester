# Build with the verified java-tester-a0f74962 release loaded locally.
FROM docker.io/zone01athens/java-piscine-tester:a0f74962
RUN set -eu; for exercise in Cat CatInFile; do \
      file="/app/tests/${exercise}_test/${exercise}_test.java"; \
      grep -Fxq 'import org.assertj.core.internal.bytebuddy.asm.Advice.Origin;' "$file"; \
      sed -i '/^import org\.assertj\.core\.internal\.bytebuddy\.asm\.Advice\.Origin;$/d' "$file"; \
    done
