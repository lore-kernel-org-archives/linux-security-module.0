Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597458;
	b=uNYcpwBMvF1D+z3ctmQ05uLTQbb/3JB+Xxqj90rErhqLvW0xahHez9WivfjoFFLCV9+8
	 MalBHhEsX1sSTn7XOi3tElU4AWH/fUG/L7mPZRWqF4U1SJC0Umnc0L7sYNH9G+GJx2A4g
	 I8zRoIx/fZ/OmEdc7F+KCDPcd+oJhVFLbJzdj1QHNd580O/vcgKR6Ar0zIyBt9NoW+HmA
	 zfzOksSCZ5WHJ0Xa1PT02uX45aZu0dDOVwa3Ara7j+XoUBgq1qHdThAUpH5V+A64KvYet
	 f5fONK2CxHKqStcGYff5Vg3yEfxSgHsDPRiL6jVYyukHjLrnIlRwhZ8ZdMh1IbxUhOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Change-ID:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=jIIKuGT0DyU0O4OkWHhZ50NB9zHxWPFSsSGsRSyULCg=;
	b=QFrLNwqm8Sm6RXvtj2NHWugt0PK0fnAAVQc8AaewmZwKk/L6pG25wuYqBOSvmrGcy3k7
	 OG6AgWGNIkdph92uqF/qOK9RY9YlZKE2NvtOTlqGruCYB2nZ5SLn3LkI2by3aqblANgWG
	 KH2azjdKs1V7V4Z8d/RwoUndF9wMhYGwLix0M6ST7JJv7QGKc465tOCVoca1VEh7ZG/Ap
	 X0a/Bg7FTxD6fOohT+HMxi10x4yADCw0hit6/ipRjRt8/pHWZaEx8hLqGElvd1QdyH9kB
	 LI1tRLakKB7faAq9gjehp9uYjOJmnVFSZ6ISOk92vWequefOYGsF+HhwzhOFTWa1f1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFLf8LVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02019606A31F;
	Sun,  6 Dec 2026 22:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFLf8LVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D98B1F0092B;
	Sun,  6 Dec 2026 22:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597457;
	bh=jIIKuGT0DyU0O4OkWHhZ50NB9zHxWPFSsSGsRSyULCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PFLf8LVzJC1PxrZqLUfrIImC/mfHGy7LksxUPVsx18ZhXw8xD71z6McjPfTB6eIpS
	 1EBRD7r6gCh1tCZ3gbUXbZ/5ROAVCZjydZwqfSy3p3yfI7We1I6gqJerllAHSPenos
	 ItQNvKz8afTxRH/8qhu57MyIWVgqY1jgt04quK28R5qxvLP74aWXHQqBuAfclcNJ4m
	 59vyVELfsVKyOc/Xd+dMt4R19Bv1/LHCbAYv0igu/KJvXxnlF8zgKhpSYRwVBe/w/+
	 OGXRZEN006L3whks2NT6ltoIDwyLRV0r6zR5Ly8aoLu9PVh6Cn0HhBsHv3rAETkToF
	 CyLBveIeNnUCQ==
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
Subject: [PATCH 0/4] landlock: serialize TSYNC without exec_update_lock
Date: Sun,  6 Dec 2026 23:49:12 +0100
Message-ID: <20261206-hasst-kalium-vergolden-0c5b7efcf7bd@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHk-=wiFpAs8A23FZs3hTExauwPd4d-Bvuu-Y-oA-2NDKut+Cg@mail.gmail.com>
References: <CAHk-=wiFpAs8A23FZs3hTExauwPd4d-Bvuu-Y-oA-2NDKut+Cg@mail.gmail.com>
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
X-Change-ID: 20261206-work-landlock-tsync-d2f45db3e76a
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4940; i=brauner@kernel.org; h=from:subject:message-id; bh=rsA4j39p6XOufhdI3vZjxppmg7opjLPUQSKYLgiL0p8=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFeZqGaAyQpVdG6nJsjcdsoXz5zJS0fpb7PMYV GjGv658+6+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxXmagAKCRCOsFbVPuyx LcsuEAC/167j4MuKmJo7Wwi4DJsE+Iio+ofmj+UgNzxtWGThWc4gCIIqN60r7ilbx+ykAuC8qru 8PUMrFB4+08IwbndENxRlHoJ7kWAB0dqshzovze2tXiG8IkVhvxKIYEtbY54vhTn9rNuoicP0hk R9WE8bOOCxhsbKun7D8q+S6ybfnxnkAA2ooIwWKQu+/R9gFPjphbJ2v//LZbPEqGeAMperDxVQQ 3KwWBGTHOCOPFg9bZ55fqrp0OVLLJd3V1NGWFnkI6ERwC6n9GKf+I1D6eRVeGpYUxG0EiVMW94S GNrTPBq4EeydY0xCv/H5fjO3c16uBYu9jDEgI784jiJBhikbBeaMiq8VI3GBbECI0Yk25D4cI4I W45jdIz2GLhjPcGx2MuRV/VxauE5wUDp2glzYJnU6G17SUByJgfByxV+6XMmJm70hNOkQXHxfde Ju5ZEjiiYgKZOe9/O/Hg7vr4bdVDb4ShW2EURmNCdiazauMAzQ2udGUMmk49XgEnbhZGOylwHqB jI1eQr2Bw5fVlRONAu1hxEljCNxtr6Mv0+IOtioEbI3kvAmkebNJnAsrl3OIBDwomRyXWqRxzkp cYG7bozQ7SVGMtA3LklyOFpmgPmZnhlZwvIJnHie/9u1s/WXxogu9aFwDDX5huUfomoP/y6+9o9 PEEiisdwrF
 Uln3Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Landlock's TSYNC holds exec_update_lock for writing until every sibling
thread ran its task work. That can take forever and in the meantime
every reader of exec_update_lock blocks. The current implementation
is suboptimal and so are the other proposal as Linus pointed out.

So here's another option. The loser doesn't have to spin. TWA_SIGNAL
wakes TASK_INTERRUPTIBLE sleepers and signal_pending() reports
TIF_NOTIFY_SIGNAL. So the loser can sleep interruptibly and get kicked
out once to run the winner's task work and then go back to sleep until
the winner is done. That's no different from an execve() that gets
interrupted in prepare_bprm_creds().

The whole serialization mechanism doesn't need to be visible outside of
Landlock. The TSYNC operations in flight are tracked in a small
hashtable keyed by the signal_struct. The entry lives on the caller's
stack so there's nothing to allocate.

I looked at cred_guard_mutex as well. It works but ptrace_attach() takes
it. So strace -p and friends would wait for a TSYNC that may never
finish and a debugger that stopped one sibling before attaching to the
caller deadlocks. And seccomp takes it killably for its own TSYNC so a
sibling doing that would never run Landlock's task work. So no.

While looking at this I noticed that the siblings wait for the commit in
TASK_UNINTERRUPTIBLE. That trips the hung task detector as soon as a
sibling sits in vfork() for long enough. I'm fixing that too while at
it.

So I've testted this with lockdep and KASAN kernel agains
(1) mainline
(2) the other proposal
(3) a cred_guard_mutex variant

                                |    base     |    v3    | cred_guard_mutex |  This Series    |
--------------------------------|-------------|----------|------------------|-----------------|
 root's /proc/<pid>/stat,       |             |          |                  |                 |
 pidfd_getfd, process_vm_readv  | block 4.5 s | ≤0.3 ms  | ≤0.3 ms          | ≤0.3 ms         |
 during a 5 s TSYNC             |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 TSYNC while kcmp+userfaultfd   | spins, 2.7  | 0.1 ms   | 0.1 ms           | 0.1 ms          |
 holds the lock 3 s             | s CPU       |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 realtime loser, default fair   | ~950 ms     |          |                  |                 |
 server                         | spin per    | same     | sleeps           | sleeps          |
                                | round       |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 realtime loser, fair server    | livelock    | livelock | completes        | completes       |
 off                            |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 hung-task reports              | yes         | yes      | yes              | none            |
--------------------------------|-------------|----------|------------------|-----------------|
 debugger stopped a sibling,    | ok          | ok       | deadlock         | ok              |
 then attaches to the caller    |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 sibling already in seccomp     | ok          | ok       | deadlock 5/5     | ok              |
 TSYNC                          |             |          |                  |                 |
--------------------------------|-------------|----------|------------------|-----------------|
 5000 threads, 64 concurrent    | 42–45 s     | 46 s     | –                | 2.4 s           |
 callers                        |             |          |                  |                 |

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (4):
      landlock: don't sleep uninterruptibly in the TSYNC task work
      landlock: wait for the TSYNC siblings in TASK_IDLE
      landlock: serialize TSYNC without exec_update_lock
      selftests/landlock: add a TSYNC test with a sibling in vfork()

 security/landlock/setup.c                     |   2 +
 security/landlock/tsync.c                     | 147 ++++++++++++++++++++++++--
 security/landlock/tsync.h                     |   3 +
 tools/testing/selftests/landlock/tsync_test.c | 103 ++++++++++++++++++
 4 files changed, 247 insertions(+), 8 deletions(-)
---
base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
change-id: 20261206-work-landlock-tsync-d2f45db3e76a

