Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597461;
	b=V8EGU+nMtm0veTg+bOprza7d1PGWlnlKB108AL5+0cDjuOogHaTcyJA8Lu0CUUC8AAQB
	 YjvHyrv6a9aVfNn6ujQNVRTOin7IW6pxttP6n70H0C/nfoAKXe/x+5L3DJLFm0zgTbcJP
	 /cbtPEaxwjsddXVBKlpSsCtg9z4dlyI0Zwu9omIjdfxuwLCtsSkts1dwn58CUtEoMWVHR
	 swYNM1dne1PyQxqc7+wdYPT3B3II5+8+4u67b7RJ02EE1ZUzNYQ8dNAQXXnRABTjAiYb9
	 th3MVoNs7idLMpRX0AlvqEhHVssGM63jgUoiRl6XSaZKAP9hlr94lHtgyMF7V7fKOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=hDI1VkYTCD3IweljPcxT9fSJYuJCo500xw8yzgkBGhA=;
	b=ToOoBHGS0eVN5meD4h09kaktQXU68kb0xurdIMfJsZplw5yj02h9fLl+aQGRf11DbA5O
	 xHhhPBNz9YTghUt2d2giftQSI5toQs+w0x/p38gf7OHXe3BTESx4tCaYH0a0zx0e4lw9G
	 1EGCpJ4WnsTeZoVdZaCMbseTqZWLSmuPXVqr7VtRqiruUjfAC8+ouGVlfcpMnpLXYM8C9
	 0fEvzE6ehMP3BBTx3IYtQXT0S1CZwIGU3OZUi4seLeszH1G1CDoscqqU2vsgz7+u9DSeh
	 548JmGUyb5PI7MTC6btuxfCuKxKiAlbiaeTU/wzYVubH3Nxp8urBcjBKIFDFgkiS+Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k69IaMwu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A95606A31F;
	Sun,  6 Dec 2026 22:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k69IaMwu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD791F0092B;
	Sun,  6 Dec 2026 22:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597461;
	bh=hDI1VkYTCD3IweljPcxT9fSJYuJCo500xw8yzgkBGhA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k69IaMwu1wqyaHdSTYBF7D+xQrJe22v56WtEW6kGsIcqH2bzDsc8caoTDvukpqLLL
	 xP3V2Q3exkK8Ezw1mPzHjhChNEosdP0tx2SMJ3OBs0Ig63uCy9cTI0AAUZmM62t78K
	 WJJ9cRLvOIOKLA5lDFOVN68nBhV5uZmEJou/4RJcxNdSqNF8rCDZfsHg43sr9ot2mJ
	 0hbGUoiII/PxAsdsdMhYLIAT2Id6gxFoc+UM+tEcEsfv2FTaHwn9Onw5fzrw0YSBKh
	 KlURmBMbw1hBH3MAPGVKCRBmBVwxqIy1fLMIH36Kr84u54PgWj4oub1etK7ngBqgwe
	 PbUDhDb+tLrOg==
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
Subject: [PATCH 1/4] landlock: don't sleep uninterruptibly in the TSYNC task work
Date: Sun,  6 Dec 2026 23:49:13 +0100
Message-ID: <20261206-geimpft-bildschirm-hirse-11bc8481615a@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379; i=brauner@kernel.org; h=from:subject:message-id; bh=S/49iqJJMMxhPtqH80BBU7yOJdOwor0/SKXTb1XnsbA=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFeZre+3VxGcpvL9comXT2ofLX16GNsT3gLfh2 QGvfCX3OImJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxXmawAKCRCOsFbVPuyx LS9BEADN3Ygr/BtcSEah4oWW/WWDr+IOTCXWD86u9T2u9N8QxzY8gY1DCs9SP0QKD67ZPKyJtY5 Ri0INmHJ88gnO+Hg7K0VChHY+PcDAbwpUMiSf7KWQwyOoGOF0DZoBtloBBlyDKgF2OsqH6LT1LH SvD7uP65yjcnBM1BBffaT3NHdHckcuSnjnVHVPTOgYHUSqAGxkfgmmY0Ny9ZoRW+cy/aIUMigul M08tf3rne6XHj3pil0AFaMOwC9keyUPjUdUTnem8z6aycgh3pagiTzH56wMKXAxLwPgz2lcMkSq EoN6Y0+DULukBC78lJgkr6gwvzali29SjH7HcuFzhC4jUZ+1NyMxsWDIYAcyFjPjD22hyNWvJg9 4q46+bZfYwZlzGIMH1W7TleQ34jcimFOihnMVtBjAgm1Ml8V+352GW3HUC33UMw3tD2HRf7IHHT 0g/3hsVvP6nkti8yqosM7DnuZ5W9t81zssfi+aKMyBnQyFpcbhCMLHjesN/Kq2F7lOSm3g+jTb5 xOmg7l2vcF6qGcCn24n6U4X9+hCbHZqU+51cB/EWgtW/SO4EQfq/KsCLaNqf9jjeDfGFJLsRjkU c8cO1+xk3SkP5RxAXoeZqyMltXKN3QWlPZhm0j2o8GOT195ii+UUATO/uUhHGP+utxxjRC55GdB evCo/Aex3K
 q0v2g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Once a sibling prepared its credentials in restrict_one_thread() it
waits for the calling thread to tell it to commit or abort and it does
so in TASK_UNINTERRUPTIBLE. But the calling thread only gets there once
every other sibling prepared as well. A single sibling that sleeps in
vfork() keeps all of them waiting for as long as the vfork() child
likes.

The hung task detector reports TASK_UNINTERRUPTIBLE tasks that weren't
scheduled for hung_task_timeout_secs. So an unprivileged task can
produce hung task warnings at will and panic the machine if
kernel.hung_task_panic is set:

  INFO: task P-S1:183 blocked for more than 5 seconds.
  Call Trace:
   <TASK>
   __schedule+0x1694/0x4b10
   schedule+0xe0/0x2e0
   schedule_timeout+0x1ab/0x290
   wait_for_completion+0x199/0x3b0
   restrict_one_thread_callback+0x451/0xab0
   task_work_run+0x12c/0x240
   get_signal+0x1ab/0x1e80
   arch_do_signal_or_restart+0xc8/0x700
   exit_to_user_mode_loop+0xd8/0x560
   do_syscall_64+0x412/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

Wait killably instead. A fatal signal kills the calling thread as well
so the sibling can just abort its credentials and bail.

Fixes: 42fc7e6543f6 ("landlock: Multithreading support for landlock_restrict_self()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/tsync.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index cfa73a2a67ca..06e033c78222 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -131,8 +131,15 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
 	/*
 	 * Wait for signal from calling thread that it's safe to read the
 	 * preparation error now and we are ready to commit (or abort).
+	 *
+	 * A sibling that doesn't get to run its task work holds this up for
+	 * as long as it likes, so don't sleep uninterruptibly.  A fatal signal
+	 * kills the calling thread as well, so just abort then.
 	 */
-	wait_for_completion(&ctx->ready_to_commit);
+	if (wait_for_completion_killable(&ctx->ready_to_commit)) {
+		abort_creds(cred);
+		goto out;
+	}
 
 	/* Abort the commit if any of the other threads had an error. */
 	err = atomic_read(&ctx->preparation_error);

-- 
2.53.0

