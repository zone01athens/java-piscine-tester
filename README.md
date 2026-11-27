# Java Full Stack | Zone01 Athens

Complete the [Java piscine and specialization](PATH.md) in Platform order. Use your repository to develop and test solutions, your GitHub Project to track progress, and the Platform to submit work.

## Set up your workspace

1. Copy the [cohort board](https://github.com/orgs/zone01athens/projects/9) to your GitHub account. Select **Make a copy** and enable **Copy draft issues**.
2. Fork this repository. If forking is unavailable, select **Use this template → Create a new repository** and set visibility to **Private**.
3. Clone your copy. Open the Maven project in IntelliJ IDEA, select JDK 17 or later, and sync Maven.
4. Run `mvn test` from the repository root. Expect `GreetingTest` to pass. Run `Greeting.main` without arguments to verify console output: `Hello, Athens!`.

## Install the Zone01 tester once

Sign in to GitHub with the account invited to the Zone01 starter. In your browser, download both the archive and its checksum from the [Zone01 tester release](https://github.com/zone01athens/java-full-stack-starter/releases/tag/java-tester-a0f74962). Use your existing GitHub session. No personal access token or registry login is required. Verify the archive in the download directory:

```sh
# Linux
sha256sum -c java-piscine-tester-a0f74962.tar.gz.sha256
# macOS
shasum -a 256 -c java-piscine-tester-a0f74962.tar.gz.sha256
```

After the checksum passes, load the image into the engine that will run the tests. For Docker:

```sh
docker load -i java-piscine-tester-a0f74962.tar.gz
docker image inspect zone01athens/java-piscine-tester:a0f74962 --format '{{.Os}}/{{.Architecture}}'
```

Expected output: `linux/amd64`. For Podman, replace `docker` with `podman` in both commands.

## Test a piscine exercise

Use the exact exercise name, filename, package, and Java version specified in the Platform brief. Place the Java files directly under `exercises/<exercise>/`. For example, use `exercises/HelloWorld/HelloWorld.java`.

Start Docker or Podman with `linux/amd64` support. On Apple Silicon, enable amd64 emulation. Run the tester from the repository root:

```sh
./tools/test-exercise HelloWorld
```

For a different solution directory, pass its path as the second argument. To select Podman explicitly, prefix the command with `CONTAINER_ENGINE=podman`.

**IntelliJ IDEA.** Enable the Shell Script plugin and select **Java Piscine → Run**. The configuration runs `HelloWorld` by default. To switch exercises, set **Run → Edit Configurations → Java Piscine → Script options** to the exercise name.

The runner uses the verified local image and returns the tester’s exit code. If the image is missing, install it from the Zone01 release. Submit each solution as specified in its Platform brief and update your board.
