Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181092;
	b=Vg3ZUD3Py4dXq2rPEa7gDvJaBE0EYIOVfbjksQrjiyT9Y2sZQ7achg/nGSklT659vg/G
	 UU6EWneHOMSFzoN1cSWnBvL5Z84RKCOxY5XnmF3QElRg4VWlj/W2SX0WiLB+736AvBjCg
	 ssI3OwZ6DDGph+TSptSsqtHDWPO+OQgsiKdXuop62xu7hglGLC6uIjcthoLHA4bPmeLMK
	 jkLjXGvQAEwenfncelwbRc6hrqZ7t8K/PmOUvAx2UcwFJKCHXu83EBulHalW6AbYTSDMV
	 iamSe7CiQJl1f8Q2YNh0oqbFOe3Jzq8cWTpvYY2luByWcq/8cblJD+FByokY6nmO5Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P86BBfbDvrgD/ukVNgjIjdRK3d8USDUVaN1Hk5VnYic=;
	b=SHEOKF/9sqlJ5QcLr2QpsFnZgUGZCaz1vuRos83/MwYHLfLIvGJPS7KgMIJEovWZvK6W
	 A9gH6F6onIJo1ejMw+tD+p9WfzJjQVK5VuLJcX/ExxCAF7NoQggpTT8vTvK2cr1Tz8bwE
	 my4YJdonbhKj+XaQjzFitWs8L5mjs1qWj9CZw+oO97ISLZPWGSwVlgFpoC/cCENrOIMbT
	 2CPRBujoppjl00XjRl4mGLny5RlFgPbgglaVW0hmtLiINjLCP6Ed7roVYQ3tQR1b1mfnq
	 /hM7Z+V7YQ0eo6uNvAnMiy00+LmLvbDFvtGWRzLA+9j5npWeKZmMuKqz63oHiOUWs/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=IoW4mec8;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB92606A31D
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 16:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=IoW4mec8
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 3F0E23F2D2
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 16:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797181083;
	bh=P86BBfbDvrgD/ukVNgjIjdRK3d8USDUVaN1Hk5VnYic=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=IoW4mec87Ak8QXImncoaxD/Cr867AjVHwq6nPca/Xzitr9qTudUQ/P4knU4R1B/zN
	 84ruXJI50vKwGXeZI4iIW3fwOonhRUqVhuy9tFIxi6CVRnzcggmxr+X+W0X1CWN67V
	 MourBEQzS4nArRHtnoMtNDi6JIJtaZV1aQ/rQ0iQZFHEdKnbTDSySlNmrFPhqX0gC9
	 NXd0SPgMyUs5zghq8hH/BrjdyIAY7XNcEJPPURRd4ilPmNE2tIrfRCVzPvc3CCWQPz
	 sxIJWP6mhBSw050Ke5OGx3b9evSBPMi28Lh/ed5iHO2Qd73csmTWFNfC62V8GIjxvO
	 GsJLWr0fxTtvBtofS9Q+wekCEruHLWwPwTEGOIWJFjT4Wwjrg8pBKjMttfAC1JIJX/
	 jrZHw0EeQVm5bMIVK/f8Du+Pl/X0vKO50Jst8CHzgOwiR5nZyYZj6332a1JJu6uLXo
	 YhFSr4MLE6zL12UuTUPZ4qYwoz+kQoehzt1734Gz8vzx8cUZm0XhLdq48ij6SDItZN
	 UxV7PMWhsEmjV1RcwpkCSIlj/woXPX40mNcE+KD+TtVCjd6gbkq/U/wmBTk8PrUj6p
	 yGrC6H7m4RFZpPaGsjPsbb6OcUxL3J5hmKOeccWYbXV/4FKsVPSHK02GZ9Dk6BMzIK
	 frgp7szKWg1oE7r4JOrB2Ez0=
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc3a3f2161so5172435e9.3
        for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 08:58:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181083; x=1797785883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P86BBfbDvrgD/ukVNgjIjdRK3d8USDUVaN1Hk5VnYic=;
        b=VwHXsYRVe5aR3d2F9nfrVCi64DmLcc+XwySrQ7acpi4ufex7HrG93cWpb0tStkuomt
         6Q/SHoU3NIZ1urbgNMir9Xvx5kNV3qcrwfNKOJDsKa10sIROjqzIANW0+abr6lqoqQZ+
         sRk+ecrG0THytVS22g60qGXuQGJSIbHZ2SkSYWiYKcDaOHo9jwvFCs1IMWmJaOafHwZE
         p6Pc227rzESfJYNrqFyNM0nfMer6MIFfRO8/oRDaeMb491J7TdnB9x4J87awFOs3JOpC
         6KD0td8h9nrqjG/Oghz2d/8odIqhDTEyGUF3KuD0vVer7hDpDLZ67EdOXFYGlHCLs0HH
         4rRQ==
X-Forwarded-Encrypted: i=1; AL+hErGYxfhZyNQF3BBk1YaQVDRWudNNFAlmKK9B5//Gw064nMLWl8X/hv3zEZuRn2bJ1QbMtmzlG5Vu4c2ln4o6Uyuwkiy5Xu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ewVn2hOZztQ6pCaxJDIhPrvY6Ev3DBctcbEUXZlKHG3EjrY2c
	3y+u87bkqaC9YBBVmcDvg+VCGWDOHv9sq35aGl0arrzGKi9FMrPvLWoBpiBxpGycUMC2Qc+GY4f
	ZIloC6t8E3p17XVK8xkBrSf7dkj0Z9Xfq19Bq+cARTcFd+8NfOlvmd05+6moMbiA1ywNu+im3ss
	NJ+7vDxtxJ4rniTWVzwA==
X-Gm-Gg: AZFdTZdWW8F/c9Z062XqgVBbZbAXr1ZfsT5guveTOgysGnm6aWC1wKKTDGXqH2/E4wl
	39uYNmnUPOgeGAaIYCStUbVJR4NdeNQP8ZpgAIPZOmw7/G28KDDIzVkRCGuaIxosa8QBTZclFKy
	QFsxA9TdtTCwt8lzNWcpNFRcwJkC2fBbwA7d21fgzZB9pBA4Sawqx0wC8X+zu16bxk6E8hjnRW/
	No68Dy0dfIl5wg3MKYqa3GK9LTvAUX5jiIIHWgG5INksDB3gzNzEUCtUHD7VCshihjkQBgGz67U
	F5D1GkApGv3DFkeZYqoyZ15tS8rn4aEPHX+Rw8UMZ11CpZnBoYs6mnlD4LrOqN7jKWhUQeYmE7s
	aBiFD25RSLktHDLRPjpBWMoQ2nD8ZT4jCBRcYcRZoCC6stn6nm9akG/1ZHrKn64FpTwwAjFpZGn
	Z6uLLQWtocZhF17c96710lc/T1NrVdwCGiYHhLitn47CrtWuiHRC9/e/AAGzKspmw1OeJNQ0sIx
	Fg3+Wsy62Y=
X-Received: by 2002:a05:600c:4f82:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bc34d58b34mr89762925e9.23.1797181082745;
        Sun, 13 Dec 2026 08:58:02 -0800 (PST)
X-Received: by 2002:a05:600c:4f82:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bc34d58b34mr89762745e9.23.1797181082325;
        Sun, 13 Dec 2026 08:58:02 -0800 (PST)
Received: from t-14 (2a01cb040dd62200acd87ec2fba55acc.ipv6.abo.wanadoo.fr. [2a01:cb04:dd6:2200:acd8:7ec2:fba5:5acc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47d8e8sm180010255e9.7.2026.12.13.08.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:58:01 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: John Johansen <john.johansen@canonical.com>,
	John Johansen <john@apparmor.net>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] apparmor: keep the onexec stack flag out of the change_hat token
Date: Sun, 13 Dec 2026 17:57:51 +0100
Message-ID: <20261213165752.1477921-1-fabrice.derepas@canonical.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

struct aa_task_ctx uses its token field for two things. While a task
is in a hat, ctx->token holds the secret that aa_change_hat() requires
before it returns the task to ctx->previous. aa_set_current_onexec()
also stores the stack flag of a pending onexec transition there, and
apparmor_bprm_creds_for_exec() passes ctx->token to handle_onexec() as
that flag.

So when a task in a hat sets an onexec transition, the secret is
replaced with 1 for a stacked target or 0 otherwise. Code running in
the hat then no longer needs the secret to return to the parent
profile (stacked case) or to switch to a sibling hat (non-stacked
case), and the kill on a token mismatch, which defends against
guessing, is not reached. The hat's profile has to allow the onexec
transition: it needs a change_profile rule that matches the stacked
("&"-prefixed) target in the first case and the plain target in the
second. A hat whose rules also allow a plain change_profile to the
parent, such as "change_profile -> **,", can already leave without the
token, so the defect matters for hats whose rules only allow stacked or
specific targets.

This has been possible since commit 3b529a7600d8 ("apparmor: move task
domain change info to task security"), v4.17. Before it,
aa_set_current_onexec() cleared the whole transition state, including
ctx->previous, before writing the flag.

Store the flag in its own onexec_stack field, cleared wherever
ctx->onexec is cleared and copied in aa_dup_task_ctx(), so that
setting an onexec transition no longer changes the change_hat token.

Found with AWP (https://github.com/canonical/awp) using the
Common Criteria driver (--driver cc).
AWP drives the Frama-C analyzer; the analysis, the fix and this
changelog were prepared with AI assistance (Claude Opus 5.5).

Fixes: 3b529a7600d8 ("apparmor: move task domain change info to task security")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---
Testing: v7.4-rc6 was built with and without this patch (Ubuntu
config reduced with localmodconfig; W=1 build of security/apparmor/
has no warnings) and run in a QEMU guest with Ubuntu 26.10 userspace.
Without the patch, a task in a hat whose only change_profile rule is
"change_profile -> &X," (or "-> &**,") gets back to its parent profile
without the token, and one with "change_profile -> X," can switch to a
sibling hat. With the patch, both hit the existing token-mismatch
kill. change_hat round trips with the token, and stacked and plain
onexec transitions followed by exec, behave as before. A reproducer
and a detailed report go separately to the AppArmor maintainers.

Affected: v4.17 (the first release with 3b529a7600d8) through
v7.4-rc6 and torvalds/master 09a36f3815fa. The patch applies to both.
For stable: trees before v7.3 lack label_replacement_tw and
label_replacement_pending in struct aa_task_ctx and copy the context
with "*new = *old" in aa_dup_task_ctx(), so the backport drops the
aa_dup_task_ctx() hunk and needs the struct hunk adjusted.

 security/apparmor/domain.c       | 5 +++--
 security/apparmor/include/task.h | 4 ++++
 security/apparmor/task.c         | 3 ++-
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/security/apparmor/domain.c b/security/apparmor/domain.c
index af9e8431e..3da75478d 100644
--- a/security/apparmor/domain.c
+++ b/security/apparmor/domain.c
@@ -1026,8 +1026,9 @@ int apparmor_bprm_creds_for_exec(struct linux_binprm *bprm)
 
 	/* Test for onexec first as onexec override other x transitions. */
 	if (ctx->onexec)
-		new = handle_onexec(subj_cred, label, ctx->onexec, ctx->token,
-				    bprm, buffer, &cond, &unsafe);
+		new = handle_onexec(subj_cred, label, ctx->onexec,
+				    ctx->onexec_stack, bprm, buffer, &cond,
+				    &unsafe);
 	else
 		new = fn_label_build(label, profile, GFP_KERNEL,
 				profile_transition(subj_cred, profile, bprm,
diff --git a/security/apparmor/include/task.h b/security/apparmor/include/task.h
index a8030ed78..9ea5a7a6d 100644
--- a/security/apparmor/include/task.h
+++ b/security/apparmor/include/task.h
@@ -28,6 +28,7 @@ static inline struct aa_task_ctx *task_ctx(struct task_struct *task)
  * @token: magic value the task must know for returning to @previous_profile
  * @label_replacement_tw: for aa_schedule_stale_label_replacement()
  * @label_replacement_pending: is @label_replacement_tw pending?
+ * @onexec_stack: whether @onexec is to be stacked at exec
  *
  * When changing this, check if aa_dup_task_ctx() needs to be updated.
  */
@@ -38,6 +39,7 @@ struct aa_task_ctx {
 	u64 token;
 	struct callback_head label_replacement_tw;
 	bool label_replacement_pending;
+	bool onexec_stack;
 };
 
 int aa_replace_current_label(struct aa_label *label);
@@ -72,6 +74,7 @@ static inline void aa_dup_task_ctx(struct aa_task_ctx *new,
 	new->onexec = aa_get_label(old->onexec);
 	new->previous = aa_get_label(old->previous);
 	new->token = old->token;
+	new->onexec_stack = old->onexec_stack;
 }
 
 /**
@@ -87,6 +90,7 @@ static inline void aa_clear_task_ctx_trans(struct aa_task_ctx *ctx)
 	ctx->previous = NULL;
 	ctx->onexec = NULL;
 	ctx->token = 0;
+	ctx->onexec_stack = false;
 }
 
 #define AA_PTRACE_TRACE		MAY_WRITE
diff --git a/security/apparmor/task.c b/security/apparmor/task.c
index e16ff4130..b8a6739e8 100644
--- a/security/apparmor/task.c
+++ b/security/apparmor/task.c
@@ -129,7 +129,7 @@ void aa_set_current_onexec(struct aa_label *label, bool stack)
 	aa_get_label(label);
 	aa_put_label(ctx->onexec);
 	ctx->onexec = label;
-	ctx->token = stack;
+	ctx->onexec_stack = stack;
 }
 
 /**
@@ -168,6 +168,7 @@ int aa_set_current_hat(struct aa_label *label, u64 token)
 	/* clear exec on switching context */
 	aa_put_label(ctx->onexec);
 	ctx->onexec = NULL;
+	ctx->onexec_stack = false;
 
 	commit_creds(new);
 	return 0;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

