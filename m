Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596832;
	b=dBLO6JRhP29elgq5k0BnK8hCkb2NTnur3+kTx4Z8dgOU+zI6VO16ZG5730XSU8F7a082
	 3pZpQMgb5pLY9HHwMn0TTGwxosZmhzen3lmJ7nTFpcAVI+gPHAXYK1hoMGhUuP22e+iVS
	 7UpFfeP960p5pOg1k6LwEvA63Plwn1hIdVx5ordcvDszbkfvQDS5Nr5ZgcLWmFAsy5Ihh
	 Ph+ooT4IPZPFmHQTGiOpIsOfc/vRGSAiEVTB1Kpz8fz6/ohOoxy5q5ryIA/3664LwxJlI
	 gChTgGPPwsf5hoXxToCa095JqV9LJDB6tlQxfOVNOk3qVKyzCdwJP0q6uXEhp1n0EJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596832;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NDviQnJRelJl3MV5qVZ+CP/v+sMgXjpCzLJ/0dccYm0=;
	b=dSp/+7YyR6yYHiqazcyOHT6OaeNIB+a+aWvC1WSmcsSRg+hY4Qn/MMJk73h45W+y2BBB
	 iZnNzqNwgYShtQkkZcL+TDPl6pulGdnN2aNe2KAQH2MXXW2UfsrWPFAPRPzpKuZ38Gg3c
	 eiGw64siGsG2MM36lQj8Sd9BmC6KQgbwKq/BybTFoLC+VFoXovnFtMtxg0fnnAslFtZf2
	 5wW4vGPaTxGZVdAYU7DRC3yrLb/OtsT5RpvWKio+JuG/m+7jIMEP5BmHiILxG/W2EMSA8
	 mEPPTjq7BcyVoORFPbeVqJbPJKiZ8GfXhL75pmXNk6x18hnPDLShSIpMG613J0KLnrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMEn5B3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7EF606A31F;
	Sun,  6 Dec 2026 22:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMEn5B3W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796596832;
	b=BwVW43oiOXLagHSYCB/cHq4grDQhBvheOyNCG8ER9Ug/qt+7psV7oUuKXn+BuUZWM8OG
	 BCIBhMbtMK3Bv7f97nY++T0th04yIaMc16Wdd0St2Q9jQUoDt5/Kw3fMLnaVJfcDRqWT0
	 Q0qoKHRLR1JuUGz1kUtQVnjBthAOCs6okIHiJhL2y3Fif3xdfbeKJfh7ewghQcB78P8vv
	 6tfwmZ7LBgxhk5QRORjfn7qpwMyiSiwSt9XqIvPhf2zE5qWNtPWLheAdLsopQUHSsbrTW
	 DPnNzc6JYIbV1govQnh3ycNwXLnV3pIwDet05uV74nQOh5NcZ841Z1noTIhBNOz64+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796596832;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NDviQnJRelJl3MV5qVZ+CP/v+sMgXjpCzLJ/0dccYm0=;
	b=FPTAJqfcwtvFQOqhEzw7AswoeQid+rWJP+ww3jsau4XHv5aFrk38iusKkPmPhff2UnAX
	 rMpqrr3tJrMoBYqrYGFjJAZXZuD+0zGCx0OerInIfoYaO7rlfUFEQpXAQDRtfn9+rxdz0
	 AiwUFOiAbjSwnP5WT997rUaWnV3NVTSPkKVT4CN4aBY4Y4PJxsYCQMjOygNqVsq8EXeTz
	 Gms5T2AeFP4ix2tTZSc/6cMIztzotfhEldg8dCyVxH4sx8klu0f9a2uD3sq6Da5KAgeqV
	 4bSEzSgaXG9QZvsBO2L+hvnn0SnYOlRls8L08Pd1R64QxG87FpICIEv50tO0N+1xH9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F0911F0093B;
	Sun,  6 Dec 2026 22:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596832;
	bh=NDviQnJRelJl3MV5qVZ+CP/v+sMgXjpCzLJ/0dccYm0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AMEn5B3WRDi0bcLF4CDYxN/g8ixD/bJ7/tv4UPKwqY+oV3ZNoRIRV8NVYU6NCxUcy
	 nckmCZhmWw1N/c7ALyVn831+XY3x2m58Fx/xDWLA8sNNXYVlqZOl0unkPQ5B+lCwwx
	 qKSzOcTQUw5XUfgzdYY4hbX6eDyBUIwwWGenDpsgMPTVsNWP5aBw30dW+govGOXnTA
	 gf1OygJFOgXt1kqkan5E1gfFUwt93gLBW9+OZSaXd3BtPbs9P2utCECpRWs2wl37Of
	 XC6gCtJV1iAA6fVgNISx14Zc7fBkQ6JB98dQrBWMY5/lTz+EsWC8Lget9zT2mfYmR2
	 caykWjyEg8yjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 033215098B;
	Sun,  6 Dec 2026 22:40:31 +0000 (UTC)
From: Yihan Yang via B4 Relay <devnull+yihany5.illinois.edu@kernel.org>
Date: Sun, 06 Dec 2026 16:40:31 -0600
Subject: [PATCH] apparmor: fix NULL dentry deref in policy_get_link()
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
Message-Id: <20261206-kbug-l1060-apparmor-v1-1-9e7c13239775@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAF7kFWsC/yXMQQqDMBBA0avIrB2YRBDsVcRFEkcdWzVMaimId
 2+qy7f4/4DEKpzgURyg/JEk25phygLC5NaRUfpssGRrY8ng0+8jvgzVhC5Gp8um6N3Q9L6yVaA
 GchmVB/le17a7nXY/c3j/V3CeP4GB/3Z3AAAA
X-Change-ID: 20261201-kbug-l1060-apparmor-baf9db323c09
To: John Johansen <john.johansen@canonical.com>, 
 Georgia Garcia <georgia.garcia@canonical.com>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>, 
 Seth Arnold <seth.arnold@canonical.com>, apparmor@lists.ubuntu.com, 
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Yihan Yang <yihany5@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796596830; l=3092;
 i=yihany5@illinois.edu; s=20261202; h=from:subject:message-id;
 bh=j3bQ/0Q8W5qpdMMzJc0VtIXR7X3Gsm/wSZ06nfw5U0k=;
 b=AJz2qkyzcreS1lgbYLgDXOb893yf3HWM6Yp+qu0lynogBbudS0jUw0XkYcErIB6HZILxiaeQ+
 ctANSJPyCwgAFZdwPZ4vazLsMeOrwwkDdaEfQ8xvwIanP/+xX26Qy5D
X-Developer-Key: i=yihany5@illinois.edu; a=ed25519;
 pk=ARRu2uE58lMxOa0a0T9PhX70oHN1wkRQMsWDfHrM3tE=
X-Endpoint-Received: by B4 Relay for yihany5@illinois.edu/20261202 with
 auth_id=1716
X-Original-From: Yihan Yang <yihany5@illinois.edu>
Reply-To: yihany5@illinois.edu
Content-Transfer-Encoding: 7bit

From: Yihan Yang <yihany5@illinois.edu>

policy_get_link() jumps to the directory of the caller's policy
namespace with dget(ns_dir(ns)), without holding ns->lock and without
checking the result. When a namespace is removed, __aafs_ns_rmdir()
clears ns->dents[] under ns->lock, so a task whose label still
resolves to the removed namespace gets a NULL dentry here.
nd_jump_link() then dereferences path->dentry->d_inode and the kernel
oopses on a lookup of the apparmorfs "policy" link.

This happens without any race with nested namespaces: destroying a
child namespace redirects its unconfined label to the parent's, and
aa_get_newest_label() follows only one proxy hop, so a task labelled
in the removed child resolves to the removed parent, whose dents have
been cleared. It can also happen when the lookup races with the
removal.

  KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
  RIP: 0010:nd_jump_link+0x15b/0x320
  Call Trace:
   policy_get_link+0xd3/0x1a0
   pick_link+0xa4e/0x1390
   step_into_slowpath+0x77f/0xf10
   path_lookupat+0x480/0xa70
   filename_lookup+0x1d1/0x560
   vfs_statx+0xb3/0x340

Read ns_dir() and take the dentry reference under ns->lock, and fail
the lookup with -ENOENT if the namespace directory is gone.

Found by a static analysis tool.

Fixes: a481f4d91783 ("apparmor: add custom apparmorfs that will be used by policy namespace files")
Cc: stable@vger.kernel.org
Signed-off-by: Yihan Yang <yihany5@illinois.edu>
---
Tested on next-20261201 (x86_64, KASAN, QEMU): with :foo: removed while a task
confined in :foo//bar: stats /sys/kernel/security/apparmor/policy, the unpatched
kernel hits a KASAN null-ptr-deref from policy_get_link() and panics; patched,
stat() fails with ENOENT. A control run without the removal is clean on both.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  security/apparmor/apparmorfs.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 security/apparmor/apparmorfs.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/apparmorfs.c b/security/apparmor/apparmorfs.c
index a99366467217..a4bbd47613c8 100644
--- a/security/apparmor/apparmorfs.c
+++ b/security/apparmor/apparmorfs.c
@@ -2872,8 +2872,15 @@ static const char *policy_get_link(struct dentry *dentry,
 		return ERR_PTR(-ECHILD);
 
 	ns = aa_get_current_ns();
-	path.mnt = mntget(aafs_mnt);
+	/* ns->lock serializes against __aafs_ns_rmdir() clearing ns->dents */
+	mutex_lock_nested(&ns->lock, ns->level);
 	path.dentry = dget(ns_dir(ns));
+	mutex_unlock(&ns->lock);
+	if (!path.dentry) {
+		aa_put_ns(ns);
+		return ERR_PTR(-ENOENT);
+	}
+	path.mnt = mntget(aafs_mnt);
 	error = nd_jump_link(&path);
 	aa_put_ns(ns);
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261201-kbug-l1060-apparmor-baf9db323c09

Best regards,
--  
Yihan Yang <yihany5@illinois.edu>


