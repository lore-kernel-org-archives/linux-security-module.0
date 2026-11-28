Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795901476;
	b=M3/PcDcKz1msE+bwXhsQTCBL9EfSR+YwpfOj2S1E7+M1OGpXK/pGGtxdxpQ/CVq9DykX
	 ny05WMwYZTJYR6r0s5YXdZmmaQG2+sY0dLDsIZ+6R30TIJbSRfRQokwxtkMEo+AHcFAL3
	 oIFtM43c8EMZxo6ia2Cu764djhu3QCM26IiSK+kAY92ewk28YId+0rM/hPdvDn6Gw73Jo
	 9+CdB0w5yE4s7wGzM4oh9i2jdNuv0uALF9rS7lg55ohR5kaHZI+ATbsdgnhL9XykO8P6d
	 Z7foX+Qfe3NBjnsyhSqU8glir/SJCF1rnwrK13TE+873gCaDuc9TIdZNAhBmoWrRIqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795901476;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qUPrCc/aXi+Eo6lAniQGxqrQOvbWK7EIJ3nKmmGn5Wk=;
	b=1Ds5885xjsTa88yr10fGq+BPa+O508jVyoqC50+IXp4skRe8LapfMtGBlkVo3ckngi9l
	 eamtiYaDLa5EfrMHK6YHdpUFnxfyCkkI57BioJSqGAyvaqomMPLyGCdc7rvFJTVzZD6TJ
	 i0ZUarjAGk77Fapydd6r0kW9kjPgd9o9QT6O94vdmOHP+E1LkgNCtdwZONvC2P2LIGmv2
	 P/lFj/0SjXkU09SuI9hiEQ/RftyRUqMW4sva8MCMeYMPnY2KrXCSDdqNXDtDX0fYsx8ju
	 5GKKD74AlNg/6hlfGLU8/3WvQzBW/kWKSg3ufHI1UZaHYfuTnIJI/iR5nAmRR6w51pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fxt2jS36;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CC7606A321;
	Sat, 28 Nov 2026 21:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fxt2jS36
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795901476;
	b=IxAEHbO427J7Odn7rZC5Mcf+FGPV9smO2kKWcWBYyPPXFAzdXSSoUSTGBWGVuPhcmgWZ
	 BdNqCo/kaeoQr5DxKFxAKr9JHU9TZmSLxobe+HvA9JTsahuRWldQ+9e1Li7x9fAe62Dfi
	 3qUNsupHYgmO11kcWSrGlTitobSr3S0HYq58zFH+WBBbAwsFGsdZAYb4C53lfyT19lwp5
	 /SulA5lC1FZB5ZtOCcjojAvsbvLBu8vIzhsFDM4QVFjC9YSsQkzmqVVX73nvM1iuET1yu
	 UusQ03sZm2pheDXYkvgYhWx4FFu/lHFoJ7gQkofcqVQWMDj0PG6z170Z9Li0GDtQQ5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795901476;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qUPrCc/aXi+Eo6lAniQGxqrQOvbWK7EIJ3nKmmGn5Wk=;
	b=i2ktBYnFG24wrM0Zi5lTKXWap6XcGEYutYYUi12fcohyIXkmli7axV/VrtvrRYTUKS4C
	 AvJ28otEJrwhXCGEErkqNpiS8PlHUxlKP33asKGeThzQQlaalwf20n4SprqYb52FsI9dV
	 5vnTHlQtn9FWAgRKBrEctDPcEaALazMG0Ua6XZBGsPTBIgHuYniNZj7sGXKDWyBzvT2Re
	 88C+2nHSC4B+gxl+jYsyMphz8M7Rczoln6LkBMA/UjsPkrM1+mnZkj5V0036OewVHCYph
	 KRJi+wWTNkXX/UfSP5/W54tbVCp/tRaTpWOuxwr6KSkZSTgDwHWkg9SWCDxp4MMrDfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 490BB1F00897;
	Sat, 28 Nov 2026 21:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795901475;
	bh=qUPrCc/aXi+Eo6lAniQGxqrQOvbWK7EIJ3nKmmGn5Wk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Fxt2jS36XGdQoLhSxo4oWdcppwhROU6xIOZVdBwUu3uLctg/nqcj4L6TFhK7TL6d8
	 0Etuvo79kbS3AL6wqvufPumKJgfW3fFIc7YXSqc0LQ7bT9AOsZLO3lApF8tlHXN+Tr
	 WouDkQxPX8YveV6rSI4fcmgHTCv2iUUw0CaONz9+3z3U0JDXSnIiBDATZttVi2w5Uf
	 tK7JLi4hctEJuWMDuobclpOBSpictEyKCtFXNklSE3RPRxXq3BIS0LBHKiLFmAaHkO
	 y+13rUzMe3KzCsau+hv/yedbrimnWdefEVqNbZWW2YcSFj/NxUZG9UzER2u0aXkcse
	 BI4CjrmflZeoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D10964E247;
	Sat, 28 Nov 2026 21:31:14 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sat, 28 Nov 2026 16:31:12 -0500
Subject: [PATCH] selftests/landlock: Test io_uring requests against the
 submitter's domain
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
Message-Id: <20261128-b4-io-uring-v1-1-60c17b60023c@northecho.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqAIBAF0KsMf91AmlR4lWiRNdVsLJQikO4e9
 A7wCrIklQxPBUluzXpEeDIVYd6nuAnrAk+wtW2NsT0Hx3rwlTRuHOouNGs/O2kEFeFMsurzb8P
 4vh8TTnKDXQAAAA==
X-Change-ID: 20261128-b4-io-uring-b07b3f8c4e3e
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
Cc: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, linux-security-module@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795901474; l=6670;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=/8hFSQakz5zJ1BwlSFxs9KX3K0HOcDGLFGO7ccGJoxM=;
 b=tMjgF5TNxYW/MU62NExSlMVm5Xztwyv1Hi3fLgvTATcku2LmhADKpmXq4OYusO3NDyqQmBt0f
 Ak//MlX7KzHA4JTNKlJ6UzptyqfNE1DXlbs7W/PV0uoKvF4JXQ2RGlK
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 8bit

From: Christopher Lusk <clusk@northecho.dev>

No Landlock test covers requests submitted through io_uring.  Add one
that opens a file the ruleset allows and a file it denies with
IORING_OP_OPENAT, on a ring set up after the restriction, with the
request run inline, on an io-wq worker (IOSQE_ASYNC), and on the SQ
thread (IORING_SETUP_SQPOLL).

Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
Passes 3/3 on the Landlock next branch and v7.4-rc4; a kprobe confirms
the opens run on the io-wq worker and the SQ thread.  Without the
restriction, all three fail.  It only covers rings set up after the
restriction.  It skips on ENOSYS or EPERM, for kernels without io_uring
or with it disabled.

Drafted with LLM assistance; I reviewed, tested and edited it.
---
 tools/testing/selftests/landlock/config          |   1 +
 tools/testing/selftests/landlock/io_uring_test.c | 169 +++++++++++++++++++++++
 2 files changed, 170 insertions(+)

diff --git a/tools/testing/selftests/landlock/config b/tools/testing/selftests/landlock/config
index 5568d7a4b2d7..c8adb413ed34 100644
--- a/tools/testing/selftests/landlock/config
+++ b/tools/testing/selftests/landlock/config
@@ -5,6 +5,7 @@ CONFIG_CGROUP_SCHED=y
 CONFIG_ENABLE_DEFAULT_TRACERS=y
 CONFIG_FTRACE=y
 CONFIG_INET=y
+CONFIG_IO_URING=y
 CONFIG_IPC_NS=y
 CONFIG_IPV6=y
 CONFIG_KEYS=y
diff --git a/tools/testing/selftests/landlock/io_uring_test.c b/tools/testing/selftests/landlock/io_uring_test.c
new file mode 100644
index 000000000000..725b3e693bea
--- /dev/null
+++ b/tools/testing/selftests/landlock/io_uring_test.c
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Landlock tests - io_uring
+ *
+ * Copyright © 2026 Christopher Lusk <clusk@northecho.dev>
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/landlock.h>
+#include <signal.h>
+#include <sys/prctl.h>
+#include <sys/stat.h>
+
+#include "../../../include/io_uring/mini_liburing.h"
+
+#include "common.h"
+
+static const char dir_allowed[] = TMP_DIR "/allowed";
+static const char file_allowed[] = TMP_DIR "/allowed/f";
+static const char dir_denied[] = TMP_DIR "/denied";
+static const char file_denied[] = TMP_DIR "/denied/f";
+
+static void create_file(struct __test_metadata *const _metadata,
+			const char *const path)
+{
+	const int fd = open(path, O_CREAT | O_WRONLY | O_CLOEXEC, 0600);
+
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, close(fd));
+}
+
+/* Allows LANDLOCK_ACCESS_FS_READ_FILE beneath dir_allowed only. */
+static void restrict_reads(struct __test_metadata *const _metadata)
+{
+	const struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	struct landlock_path_beneath_attr path_beneath = {
+		.allowed_access = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	int ruleset_fd;
+
+	ruleset_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
+	ASSERT_LE(0, ruleset_fd);
+	path_beneath.parent_fd = open(dir_allowed, O_PATH | O_CLOEXEC);
+	ASSERT_LE(0, path_beneath.parent_fd);
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH,
+				       &path_beneath, 0));
+	ASSERT_EQ(0, close(path_beneath.parent_fd));
+	ASSERT_EQ(0, prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0));
+	ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
+	ASSERT_EQ(0, close(ruleset_fd));
+}
+
+/* Submits an IORING_OP_OPENAT for @path and returns its CQE result in @res. */
+static void ring_openat(struct __test_metadata *const _metadata,
+			struct io_uring *const ring, const __u8 sqe_flags,
+			const char *const path, int *const res)
+{
+	struct io_uring_sqe *sqe;
+	struct io_uring_cqe *cqe;
+
+	sqe = io_uring_get_sqe(ring);
+	ASSERT_NE(NULL, sqe);
+	memset(sqe, 0, sizeof(*sqe));
+	sqe->opcode = IORING_OP_OPENAT;
+	sqe->flags = sqe_flags;
+	sqe->fd = AT_FDCWD;
+	sqe->addr = (unsigned long)path;
+	sqe->open_flags = O_RDONLY | O_CLOEXEC;
+	ASSERT_EQ(1, io_uring_submit(ring));
+	/* mini_liburing does not wake an idle SQ thread. */
+	if ((ring->flags & IORING_SETUP_SQPOLL) &&
+	    (*ring->sq.kflags & IORING_SQ_NEED_WAKEUP))
+		ASSERT_LE(0, io_uring_enter(ring->ring_fd, 0, 0,
+					    IORING_ENTER_SQ_WAKEUP, NULL));
+	ASSERT_EQ(0, io_uring_wait_cqe(ring, &cqe));
+	*res = cqe->res;
+	io_uring_cqe_seen(ring);
+	if (*res >= 0)
+		EXPECT_EQ(0, close(*res));
+}
+
+/* clang-format off */
+FIXTURE(uring) {};
+/* clang-format on */
+
+FIXTURE_VARIANT(uring)
+{
+	const unsigned int setup_flags;
+	const __u8 sqe_flags;
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(uring, inline) {
+	/* clang-format on */
+	.setup_flags = 0,
+	.sqe_flags = 0,
+};
+
+/* Runs the request on an io-wq worker. */
+/* clang-format off */
+FIXTURE_VARIANT_ADD(uring, async) {
+	/* clang-format on */
+	.setup_flags = 0,
+	.sqe_flags = IOSQE_ASYNC,
+};
+
+/* Runs the request on the ring's SQ thread. */
+/* clang-format off */
+FIXTURE_VARIANT_ADD(uring, sqpoll) {
+	/* clang-format on */
+	.setup_flags = IORING_SETUP_SQPOLL,
+	.sqe_flags = 0,
+};
+
+FIXTURE_SETUP(uring)
+{
+	umask(0077);
+	ASSERT_EQ(0, mkdir(TMP_DIR, 0700));
+	ASSERT_EQ(0, mkdir(dir_allowed, 0700));
+	ASSERT_EQ(0, mkdir(dir_denied, 0700));
+	create_file(_metadata, file_allowed);
+	create_file(_metadata, file_denied);
+}
+
+FIXTURE_TEARDOWN(uring)
+{
+	EXPECT_EQ(0, unlink(file_allowed));
+	EXPECT_EQ(0, unlink(file_denied));
+	EXPECT_EQ(0, rmdir(dir_allowed));
+	EXPECT_EQ(0, rmdir(dir_denied));
+	EXPECT_EQ(0, rmdir(TMP_DIR));
+}
+
+/*
+ * A request on a ring that a sandboxed task sets up runs with that task's
+ * credentials, so the task's Landlock domain applies to it, wherever the
+ * request runs.
+ */
+TEST_F(uring, openat_after_restriction)
+{
+	struct io_uring_params params = {
+		.flags = variant->setup_flags,
+		.sq_thread_idle = 1000,
+	};
+	struct io_uring ring;
+	int ret, res;
+
+	restrict_reads(_metadata);
+	ASSERT_EQ(-1, open(file_denied, O_RDONLY | O_CLOEXEC));
+	ASSERT_EQ(EACCES, errno);
+
+	ret = io_uring_queue_init_params(8, &ring, &params);
+	if (ret == -1 && (errno == ENOSYS || errno == EPERM))
+		SKIP(return, "io_uring is not available");
+	ASSERT_EQ(0, ret);
+
+	ring_openat(_metadata, &ring, variant->sqe_flags, file_allowed, &res);
+	EXPECT_LE(0, res);
+	ring_openat(_metadata, &ring, variant->sqe_flags, file_denied, &res);
+	EXPECT_EQ(-EACCES, res);
+	io_uring_queue_exit(&ring);
+}
+
+TEST_HARNESS_MAIN

---
base-commit: bb872036147b78498276986ac54634fbc609efa3
change-id: 20261128-b4-io-uring-b07b3f8c4e3e

Best regards,
-- 
Christopher Lusk <clusk@northecho.dev>


