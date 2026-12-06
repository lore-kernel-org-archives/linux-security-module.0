Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597471;
	b=3xJJhEn+VvmuS/xQTK3+cQsKOJZ1aryAnlwoYiUTEHQ/GSJ/x376ccZmAYZRwocmd/j6
	 b2ayTfHvTmD7aZeA0Pfk8XyOGovC1jm1oXU0nDVdy5AAiT9W0H9VoiqkZM+a83xQE21In
	 Sz5s8A5jlgzqvCfX/fyeVqFojYPNNUYgXQddbzXuo1GFItze4uOuesc+y7TQBEeA00FUx
	 TwLbxSHWumKL441pIPafIwYPgMDql5rX8VG+psKbNyvarCnu7q0YLlE1LqG0L8R4vMBFT
	 6nHIssR0I6j77xSvzXsx7NOWRUZk0SZYWsZjxLAumimTzGS9cFxhfDrxsrZocpSnwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=HGA2wLwpuyK/chldPup/LE1X8IIXoWSRtWNJrE0COmQ=;
	b=0apXlnP1WX9EwWD8GITwUTfnFyqIbV7AcYPlHkOzxOpC6LirKIi9yx/d2WNhbCcA2nF6
	 XFGQJBYMUMktvu67+Mom6x2Ac3DvtqIF0zZLf4U40QzCZ36Znhrd8nip9y2SEXq0nNECd
	 qr/93bD0cSx89M1EfTW64U1JQR3so9lhM9yYsN/WHfGxQqOYGJNmyJvAHnHOZsAlFkZBK
	 Z6JtSg28r12L2LBzFYfQ3ebFVcOB2MJ0tuWbkIK+WBIRUKMCjttZK2CHfEQAVv/EeZkt+
	 PP2UAuNvsfBZq61vPaqOQDAeIt3WDC5zl53qwnxaqx++9ODiTAww28d3juzVI0hMr4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgKUBIuv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEAA606A33E;
	Sun,  6 Dec 2026 22:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgKUBIuv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D661F00A15;
	Sun,  6 Dec 2026 22:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597471;
	bh=HGA2wLwpuyK/chldPup/LE1X8IIXoWSRtWNJrE0COmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgKUBIuvwTtXiqA/oBjPwsbRuuZoOyPBlTPOKsiQgeZVB2/bwYivnYcPNjQDnRGHB
	 X040HRxegipwI7HOPcqKo2ROTazhPn07VxRu1SXjCxcb7WwsccXtiyv1rQZfHMF8vk
	 fQZdLD2X7o78KkMQUxROr9sbrxGn9s24i82PgHfvzFJGzcHEYUwuotxRQlaOzqgxvU
	 IWELn3t91HfvMe6+9eZVnLk3i7HyQHYn00kuWKERt2rihhxKshnh48rOGKLgOZ9wcN
	 2nVaUyMS1iXgJH7N6MtLCYs9lAkiwTPikqm+obGB/ITC26OX3Qk0G8OWxUOCjCylVg
	 Na5PQ3ng3ctLA==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	stable@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Oleg Nesterov <oleg@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 4/4] selftests/landlock: add a TSYNC test with a sibling in vfork()
Date: Sun,  6 Dec 2026 23:49:16 +0100
Message-ID: <20261206-tricksen-pfade-alufolie-ea2543b74c72@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
References: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3971; i=brauner@kernel.org; h=from:subject:message-id; bh=2bNwl5vHOHOZzZUqk1HLLM4t9pkm6OWaccbUiX/Rupw=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFeZxYFuLcCdg1etqRIUMyfpHDt0ofipXnV1D6 eDsW70Frb2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxXmcQAKCRCOsFbVPuyx LfquD/4yVxYBkotjZwnM/CL7T16nyxJ65/8X8mS2mORR7VYtB96TpSfPmi6d+F05Ydl0/9trPfA Y6k5i+P2eY85EYgY9ytZ4EBMrIt3R57hHIJJAri0H+/P0OI7LlLJY0fYGLRBQwu6/1r1CFG4QrU TE/hh0SbJAe9QnXsui/61FCAQPlP6T8m6FzRVZxcV2Iogk+K1zqj5CRzv1mXpjCNZ/oGrIS3HyB jGcdZqmM+5tBmlQf1vTL1mRHFnTO7bNgu17afXVHmZhCLt/hCZEXrQxF6YCiKrNfBxxnWB5XDn8 ydiGmozRfXOt2VTb2m2b7FW+0fQ3Bcxd5uWCQiOoMTgl1seOmLaGnk1oQQUmadpyRMdtFe0ygAc AFfnUqmKIvdW2kTDnwLWgnWmKGBISLeBN0ZjfhIFmZyYhTvWZwV5mzHvCZ2mAnYnrJp3a+oW1aM /YMfTy+q5R9DPUHdcouV8HEODETHVGN2tjQLirKV2eBh7PoIZo1IAT2+fuBgFkDWch3A8dYAevY 5PkzVggkBnFnHupGXzCyD6qv9u5k12mUvaTtH/XfNK8fSzv/mqfJaUZbBVt9bl6OS0GA9nsknEP SqxC+Z6s+vJOJN6Gm3d7cgpNSuMxesuP+ANGrCpKQCdadl7z5sqtX9IvPcC6/klk7yPNxkzn0XF w/BLKJtza0
 skdog==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Add a test where a sibling sleeping in vfork() holds up a TSYNC
operation:

- the operation waits until the vfork() child exits
- another process can read /proc/<pid>/stat in the meantime

The second check fails as long as TSYNC holds exec_update_lock.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/landlock/tsync_test.c | 103 ++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/tools/testing/selftests/landlock/tsync_test.c b/tools/testing/selftests/landlock/tsync_test.c
index 2b53596c986e..554ce41cff59 100644
--- a/tools/testing/selftests/landlock/tsync_test.c
+++ b/tools/testing/selftests/landlock/tsync_test.c
@@ -6,10 +6,12 @@
  */
 
 #define _GNU_SOURCE
+#include <fcntl.h>
 #include <linux/landlock.h>
 #include <pthread.h>
 #include <signal.h>
 #include <sys/prctl.h>
+#include <time.h>
 
 #include "common.h"
 
@@ -319,6 +321,107 @@ TEST(tsync_interrupt)
 	EXPECT_EQ(0, close(ruleset_fd));
 }
 
+/* How long a sibling in vfork() holds up a TSYNC operation, in ms. */
+#define VFORK_STALL_MS 2000
+
+static long long now_ms(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec * 1000LL + ts.tv_nsec / 1000000;
+}
+
+/* Sleeps in vfork() until the child exits; the child signals @data first. */
+static void *vfork_sibling(void *data)
+{
+	const int *ready_fd = data;
+	const struct timespec stall = {
+		.tv_sec = VFORK_STALL_MS / 1000,
+	};
+	pid_t child;
+
+	child = vfork();
+	if (child == 0) {
+		/* One for the TSYNC caller and one for the reader. */
+		if (write(*ready_fd, "..", 2) != 2)
+			_exit(1);
+		nanosleep(&stall, NULL);
+		_exit(0);
+	}
+	if (child > 0)
+		waitpid(child, NULL, 0);
+	return NULL;
+}
+
+/*
+ * A sibling in vfork() holds up a TSYNC operation until its child exits.
+ * Readers of the process must not have to wait for that.
+ */
+TEST(sibling_in_vfork)
+{
+	const int ruleset_fd = create_ruleset(_metadata);
+	long long start, tsync_ms, read_ms;
+	int ready[2], result[2], status;
+	pthread_t sibling;
+	pid_t reader;
+	char c;
+
+	disable_caps(_metadata);
+
+	ASSERT_EQ(0, prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0));
+	ASSERT_EQ(0, pipe2(ready, O_CLOEXEC));
+	ASSERT_EQ(0, pipe2(result, O_CLOEXEC));
+
+	reader = fork();
+	ASSERT_LE(0, reader);
+	if (reader == 0) {
+		char path[64], buf[4096];
+		int fd;
+
+		/* Waits for the vfork() child and for the TSYNC call to start. */
+		if (read(ready[0], &c, 1) != 1)
+			_exit(1);
+		usleep(200 * 1000);
+
+		snprintf(path, sizeof(path), "/proc/%d/stat", getppid());
+		start = now_ms();
+		fd = open(path, O_RDONLY | O_CLOEXEC);
+		if (fd < 0 || read(fd, buf, sizeof(buf)) <= 0)
+			_exit(1);
+		read_ms = now_ms() - start;
+		if (write(result[1], &read_ms, sizeof(read_ms)) !=
+		    sizeof(read_ms))
+			_exit(1);
+		_exit(0);
+	}
+
+	ASSERT_EQ(0, pthread_create(&sibling, NULL, vfork_sibling, &ready[1]));
+	ASSERT_EQ(1, read(ready[0], &c, 1));
+
+	start = now_ms();
+	EXPECT_EQ(0, landlock_restrict_self(ruleset_fd,
+					    LANDLOCK_RESTRICT_SELF_TSYNC));
+	tsync_ms = now_ms() - start;
+
+	ASSERT_EQ(sizeof(read_ms), read(result[0], &read_ms, sizeof(read_ms)));
+	ASSERT_EQ(reader, waitpid(reader, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
+	ASSERT_EQ(0, pthread_join(sibling, NULL));
+
+	/* The TSYNC operation waited for the sibling... */
+	EXPECT_LE(VFORK_STALL_MS / 2, tsync_ms);
+	/* ...but reading /proc/<pid>/stat didn't wait for the operation. */
+	EXPECT_GT(VFORK_STALL_MS / 2, read_ms);
+
+	EXPECT_EQ(0, close(ready[0]));
+	EXPECT_EQ(0, close(ready[1]));
+	EXPECT_EQ(0, close(result[0]));
+	EXPECT_EQ(0, close(result[1]));
+	EXPECT_EQ(0, close(ruleset_fd));
+}
+
 /* clang-format off */
 FIXTURE(tsync_without_ruleset) {};
 /* clang-format on */

-- 
2.53.0

