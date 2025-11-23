package io.github.yangping0211.timecraft;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;

@Import(TestcontainersConfiguration.class)
@SpringBootTest
class TimecraftApplicationTests {
  @Test
  void contextLoads() {}
}
