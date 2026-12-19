Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717602;
	b=QPbRr9c9cLchLR7LhhYZ5UDRFTc/hhs8zf7NG6VJEtpNTnZRnL3ku9IVC3RZwTStFeR5
	 sWI2DNn5u91ElgJMAdPqzAG19VsoDEkoxoDegLZ/ouc3QcxKsbWk0cqTEHbo0NHvy2Ee4
	 LhL152sYTiL6iv7/a7ZspPStQkGnceDloV2OA/MnxALmArn+8cdol4B5uXiE1wKj2FaQs
	 7IaxG0cOp6okhSKpFcGl/Zlu2dBrS3sAK33IaXiq3bQEN4FDba96Zeljn67KEVs9prhbO
	 xK5sgIh9BCMJgZrUAW9M1U/nhvCgg8cBCUVaiFmKstejJEXZYQNKZYh15vmC6wxnR4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=wZQi9m1hU5sC6+v1VE2IUqHJlEZjUx0QTKJnfRjqZqs=;
	b=aRB/FenrhPfLQhgtEnJCJvA5Otgxcxt+rft10exvzhQtgF3rlLlrFRJY6NXpb6ibz/w4
	 0dpN+JRE9GBlXRidX7TzWZeWxK8BJBP3weVzhE1B7eUtjHs3yPb972VbBspnzMR3bi92/
	 Jrx2ldYcMW7j2G4j8K5sj2+TKlAZxUygokwRcRyOmnkPUOYTh1dwGTNYHPAIYQ9SI97vj
	 YGY9Xg8Fa99WcbEDh28/QZPK6MjR3Mx2eVJxrsRaUXGT1TD61BEspiyja4UqSHQ8UjPNo
	 bkXBZSy60YU1LRrZw7ZFUOYtQqiU+jgTfLwzXd50NmwmPu/JIB6aHW2d8ZpGJQ341hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b="Dr/mzw4s";
	arc=none smtp.remote-ip=45.157.188.15
Received: from smtp-bc0f.mail.infomaniak.ch (smtp-bc0f.mail.infomaniak.ch [45.157.188.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82546606A338
	for <linux-security-module@vger.kernel.org>; Sat, 19 Dec 2026 22:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82546606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=Dr/mzw4s
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch [10.7.10.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jsJNB4Rz2zDsy;
	Sat, 19 Dec 2026 22:59:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797717594;
	bh=wZQi9m1hU5sC6+v1VE2IUqHJlEZjUx0QTKJnfRjqZqs=;
	h=From:To:Cc:Subject:Date:From;
	b=Dr/mzw4sIZuiap6o2mfDd95xtNEIN9+fnVlK4YssEncrebJXG3HtOUc9j452FvBOX
	 1WObvpzezZCqr5ma6168BQH2avM4ykMdemNr0oqnRcfj6q2Ule1RrXXfr8MKa/PrZq
	 ROwfBCgesV1vHpZNE5PpeLolzIzteZJnlMKY1YEY=
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jsJN92nhGzcJG;
	Sat, 19 Dec 2026 22:59:53 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Tingmao Wang <m@maowtm.org>,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [GIT PULL] Landlock updates for v7.5-rc1
Date: Sat, 19 Dec 2026 22:59:50 +0100
Message-ID: <20261219215950.957777-1-mic@digikod.net>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha

Hi,

This fixes Landlock thread synchronization and updates the selftests
and documentation:

 - serialize thread synchronization (TSYNC) without holding
   exec_update_lock across waits, so unrelated operations such as
   procfs reads can proceed. Let concurrent callers sleep instead of
   spinning and avoid spurious hung-task warnings;

 - clean up the selftests by catching missed failures, fixing resource
   leaks, and using fatal assertions where later checks depend on
   success;

 - document Landlock's threat model to distinguish policy bypasses
   from deliberate limits, and explain what authority sandbox authors
   can delegate by sharing an io_uring ring.

Please pull these changes for v7.5-rc1 .  These commits merge cleanly
with your master branch, and kernel changes have been tested in the
latest linux-next releases.

Test coverage for security/landlock is 91.9% of 2945 lines according to
LLVM 23, and it was 91.8% of 2894 lines before this PR.

Regards,
 Mickaël

--
The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mic/linux.git tags/landlock-7.5-rc1

for you to fetch changes up to 72f1b2f6248c1dad29624e0eee904310fce09adf:

  landlock: Document that FD_CLOEXEC is set on new rulesets (2026-12-17 16:43:43 +0100)

----------------------------------------------------------------
Landlock updates for v7.5-rc1

----------------------------------------------------------------
Christian Brauner (4):
      landlock: Use TASK_IDLE in the TSYNC task work
      landlock: Wait for the TSYNC siblings in TASK_IDLE
      landlock: Serialize TSYNC without exec_update_lock
      selftests/landlock: Add a TSYNC test with a sibling in vfork()

Günther Noack (21):
      selftests/landlock: Propagate grandchild failures in unix_scoping
      selftests/landlock: Check the thread result in audit.thread
      selftests/landlock: Zero-initialize the buffer in inconsistent_attr
      selftests/landlock: Fix the openat() success check in fs_bench
      selftests/landlock: Fix the reported clock tick rate in fs_bench
      selftests/landlock: Fix the ruleset_fd check in empty_or_same_ruleset
      selftests/landlock: Handle a missing control message in recv_fd()
      selftests/landlock: Assert tracefs_extract_field() results that are used
      selftests/landlock: Assert audit initialization in fixture setups
      selftests/landlock: Fix memory leak in audit_init_filter_exe()
      selftests/landlock: Make audit_message large enough for any exe filter
      selftests/landlock: Close leaked file descriptors
      selftests/landlock: Check errno for combined VERSION and ERRATA flags
      selftests/landlock: Fix SIGURG handler setup in scoped_signal_test
      selftests/landlock: Fix regex_escape() error handling in matches_log_fs_extra()
      selftests/landlock: Fix off-by-one in regex_escape()
      selftests/landlock: Use a signed result in matches_log_fs_extra()
      selftests/landlock: Use _exit() in the named_pipe_ioctl child
      selftests/landlock: Fix messages and comments in helper programs
      selftests/landlock: Size the audit domain ID buffer for 16 hex digits
      landlock: Document that FD_CLOEXEC is set on new rulesets

Mickaël Salaün (4):
      landlock: Clarify namespace and capability permission boundaries
      landlock: Document the risks of sharing io_uring rings
      landlock: Document the access-control threat model
      landlock: Recommend the Rust and Go userspace libraries

Tingmao Wang (1):
      landlock: Document missing errno cases

 Documentation/security/landlock.rst                | 104 +++++++++++++-
 Documentation/userspace-api/landlock.rst           | 159 +++++++++++++--------
 include/uapi/linux/landlock.h                      |  12 +-
 security/landlock/setup.c                          |   2 +
 security/landlock/syscalls.c                       |  22 ++-
 security/landlock/tsync.c                          | 152 ++++++++++++++++++--
 security/landlock/tsync.h                          |   3 +
 tools/testing/selftests/landlock/audit.h           |  20 ++-
 tools/testing/selftests/landlock/audit_test.c      |  14 +-
 tools/testing/selftests/landlock/base_test.c       |   8 +-
 tools/testing/selftests/landlock/cap_test.c        |   2 +-
 tools/testing/selftests/landlock/common.h          |  24 ++--
 tools/testing/selftests/landlock/fs_bench.c        |   5 +-
 tools/testing/selftests/landlock/fs_test.c         |  25 ++--
 tools/testing/selftests/landlock/net_test.c        |   2 +-
 tools/testing/selftests/landlock/ns_test.c         |   4 +-
 tools/testing/selftests/landlock/ptrace_test.c     |   6 +-
 .../selftests/landlock/sandbox-and-launch.c        |   6 +-
 .../selftests/landlock/scoped_abstract_unix_test.c |  17 ++-
 .../selftests/landlock/scoped_signal_test.c        |  14 +-
 tools/testing/selftests/landlock/trace_test.c      |  22 +--
 tools/testing/selftests/landlock/tsync_test.c      | 110 ++++++++++++++
 .../testing/selftests/landlock/wait-pipe-sandbox.c |  16 +--
 tools/testing/selftests/landlock/wait-pipe.c       |   2 +-
 24 files changed, 597 insertions(+), 154 deletions(-)
