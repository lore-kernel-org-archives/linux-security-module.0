Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597465;
	b=ukJ4Dpy/I6qqAvKDDCTig/ZrBkINsOB93QvwoAW50xw62lolSg6GydBtVPNhTyNAMhH/
	 cj09OktcWekMIWctndSLllFDxyFbq3YHFPSUs59L2tFsu4D3hPnXgERzxqNfgLMQElF4t
	 7NPyNIlm76OCN/3mF8lJX9Fo+yMiBkWWWQs/ZToJE7SWE8uONu4PPZ9RtuDgjviWVIMED
	 k2QGS6fk/1kW9zCxEq2caK9LMOuKufIxxGotK9M5LWpy4ZZAxFGm9OANCoJYXFilUFFJj
	 NlbF8zhVwdD/gT6FlfOraDbCM93KokfDIkVeSepdNgA9ZLDE5OvgW4Vc97hNUV3nriw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=br7od7By5014gZylkaSNhEz8EHr1W2WNrKpb9kY8HnY=;
	b=V82YsVPEJCyFOU68QmympnNraDEEdJyguchbzVIwvVCn6zJC0sbE2cZy1gOby97GeOXn
	 RVOfpJa+ayrYM3eK5goi9P0uTDMguCtL+krI7J4WAqvIlSE9EzozKHECcPngyuasICG17
	 ouS3d0IZswtJsC9PUPcBTzS1hY1pQkwoIx+dVhr3SbsdFJoC/BHu/6exW6VleHDDkbWf/
	 7Enz3+jjRbzJ5K7U3lTeSQGIHPXiMe6+7jQuVV9JzV5b6SbJg6/jVTqDettwAOACKiFEE
	 Fv4GU8RdRCBJq9ne1rJu/cjC/fRKrhgA5Xjt1r6KilDybAcGxTBe5eGIABVMFNxANUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JKZVER9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AEA606A31F;
	Sun,  6 Dec 2026 22:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKZVER9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43401F0092B;
	Sun,  6 Dec 2026 22:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597464;
	bh=br7od7By5014gZylkaSNhEz8EHr1W2WNrKpb9kY8HnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JKZVER9/7vT80LVCYL2xfauK6pw6oxR8gJ3Aiusvr9IYH3LZiAcKw+mlNzxTQ7hfR
	 Qk41e5xwWDCSCwSympzNgMLwIEfOYUeEW4LcC6Dmn7ba0QoQED+Ge3wicPP2PzjMbl
	 RyaOIOlnQxG20lA3L8L9FJ20oBCVHiu8l5QxKZEkUI7Zf9wdsstprItJPrVrR1vcOD
	 dbA8nmm36Jr0+ww9v99gPo3TAhfh04Cik39OG0D3pZdLXJsuXAr685jNFqNcsci8xQ
	 phaNxLnfyK9B4sDACoN2Us6Nm3RqJtCFs/VAu2S8RKNcMh7gTsSQAsw2476Ngbxd3V
	 0U/iY6pJ1PHSA==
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
Subject: [PATCH 2/4] landlock: wait for the TSYNC siblings in TASK_IDLE
Date: Sun,  6 Dec 2026 23:49:14 +0100
Message-ID: <20261206-ausladend-wenngleich-mitten-76f7047ca493@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2285; i=brauner@kernel.org; h=from:subject:message-id; bh=IYnaNH5oht0+LDlHF0/I1XB1LGB9dQenZ3Vm1wzA7vc=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFeZt2jkhth8NkGz7vQH+bu2/RMM2d4fkCmpGM PFzd1nK9fiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxXmbQAKCRCOsFbVPuyx LS2TEAC0+YKYSEkCZGfAafUllQrXBQQPiXgTZYzasd+XPqHtRIt3imrMQlASVI2BOYhlFFzww1V rPtg/SvTTa/1TQXcGgll9RJIb7vGgTHXWKdfQ6nPy6+0DvaP62wCOGxOdcW4hbkfLNc0ibuJxZc iMdPKrGHlmzQv2ywJzPah+7aqUw+yXjE9tTOl8M86HA1KrkZiyPLjMpKwNbNzOvMI6X1EWSAluJ EA5F+xWrBnWswSf0Xz7M37Va41FYPgy8fbyQnjcK/6IsHchgZBBJwFjaP2AS31s8Tmc15wdOKc3 1Gf3iDTsDRLpB+z7yIoZOCRxnI5xud6G36x1Au0oPvjdkJglPHn8SkccrvDcHMBCaXFw6OLfKk5 hGktAVDY0K19sz9SlgVTL97XcTFgC6MY+WKknWQP5bnfV6lBP+oKJcyQmH4c6WUOlhJgg0arQUF IKL20VB++6adnYR+jH6wLHnViPTzq8N+MO3MLGb73lV5dUTDnzTKdwsWD8UsLfqoNP/HwoyY2KV pi1MU1diKj1uGK2SKWirIfmAxPmOUq60Ctz8Ap8cE3H5lcSiFMvXx+Civp8DEZ8M0RLz0zL74iz 1yBIBujAbaZxTvTgB3fquT2d483Gv5V20mq46E934pMEW+00cKFdZh7IRFZWcJcSjnP2vMPHQpX 9JF7N14Nrq
 JWzNg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

If the calling thread gets interrupted while waiting for its siblings to
prepare their credentials it cancels the task work that hasn't started
yet and waits for the rest in TASK_UNINTERRUPTIBLE. A sibling that
already dequeued the task work holds that up for as long as it likes.
task_work_run() runs the most recently queued work first, so if the
sibling's final fput() of a TCP socket got queued after our task work it
only gets to ours once the socket's linger timeout expired:

  INFO: task B-T:186 blocked for more than 5 seconds.
  Call Trace:
   <TASK>
   __schedule+0x1694/0x4b10
   schedule+0xe0/0x2e0
   schedule_timeout+0x1ab/0x290
   wait_for_completion+0x199/0x3b0
   landlock_restrict_sibling_threads+0xc2c/0x14f0
   __do_sys_landlock_restrict_self+0x754/0xca0
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

So an unprivileged task can still produce hung task warnings at will,
only through the calling thread instead of the siblings. The siblings
use the shared context on the caller's stack so the caller can't bail
out early. Wait in TASK_IDLE instead.

Fixes: 42fc7e6543f6 ("landlock: Multithreading support for landlock_restrict_self()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/landlock/tsync.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
index 06e033c78222..c2075f54aa00 100644
--- a/security/landlock/tsync.c
+++ b/security/landlock/tsync.c
@@ -636,9 +636,13 @@ int landlock_restrict_sibling_threads(const struct cred *old_cred,
 	/*
 	 * Decrement num_unfinished for current, to undo that we initialized it
 	 * to 1 at the beginning.
+	 *
+	 * The siblings use shared_ctx on our stack, so we can't bail out.  A
+	 * sibling that already dequeued its task work may first run other task
+	 * work for as long as it likes, so don't trip the hung task detector.
 	 */
 	if (atomic_dec_return(&shared_ctx.num_unfinished) > 0)
-		wait_for_completion(&shared_ctx.all_finished);
+		wait_for_completion_state(&shared_ctx.all_finished, TASK_IDLE);
 
 	tsync_works_release(&works);
 	up_write(&current->signal->exec_update_lock);

-- 
2.53.0

