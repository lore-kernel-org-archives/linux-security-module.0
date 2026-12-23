Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014254;
	b=2/o2cJoRIZens4Qf7LKuamkS9bsPm3Rb5gVL4pU3FA2Obj93OxWsLIwEXUFKKfX4RZMJ
	 7lN3jLC4lhVbBJVYVTH3xBYDra+aNYeWYUUjFdsm6gq1FedmbPtKAPswlBO4/bdDjJ+qZ
	 sp2ai/OQrnxk5zn2Mi1P7YAHY4OFcekljp2TBUU5br4fG6KHqBKFo0Tvg1UrnNh8oFr0A
	 xpjjTSlVGRofT8zQkZT+GR4RR0j9d1U+RB5nNl8lo28lhZfnKe5AMj1GBPoHMYF5f/dFL
	 Zn7NGxLwEvH04/utM0HH90J+3UlAaxAsaQgx/imbRT7Mr9hx3OXy3eT0wiEI9Znw18Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014254;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OGvLgH0nyejKfO39fXnUe/AIo0jRysdYJX6WwXFUaZ8=;
	b=HpVGLtX++kkoVbbSzWPOzcA0CkVvACfqtkYtvvjeAyVymU4SG9T78TcFKgjCHMSoVnpY
	 ApfTaDTF4e+mt8qXVAHKQYqTrBOAolwL7n6Nif9hod3c09UUCVGLXCxO+gFEsKLVqDEgY
	 ECp+Ln0r4f5eu5sxeNbW0jqFUaAMjhcW0hOVZtJU1wUnM0cEBW86H108k+giaZsYjJLsG
	 nXte65AchvInSl0L7XyKboM5JU3Hs6w7yltlgkUiScG7JB4aCVB+DLZ0JPG5JcN/wVN/5
	 fP3KBiOU8GFGymKpDcDD8h5Xlgp/1v+umK8fCD/0XZbEKRuQkYlXIdg3TzhBTGGTCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GbohAG+q;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C63B606A31A;
	Wed, 23 Dec 2026 08:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C63B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GbohAG+q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=OG
	vLgH0nyejKfO39fXnUe/AIo0jRysdYJX6WwXFUaZ8=; b=GbohAG+qaduroGp//O
	GmIoB2l9SQCVF8+u5U//dDYV50RuOTkSLpNNqM3fBZkQozeBRohwF1JSUwjzDidb
	03fJ722LKLoazJmIZO5nvgaeNDskUqiyHueLHG3+8xjHAsvApNBdFkmZFTs3+XfL
	49mMNMJDzeKLG75I8UDvNrpDU=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3f40AhStr+GJDMA--.27297S2;
	Wed, 23 Dec 2026 16:23:29 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Casey Schaufler <casey@schaufler-ca.com>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] smack: avoid leaking fs_context submount label strings
Date: Wed, 23 Dec 2026 16:23:28 +0800
Message-ID: <20261223082328.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PCgvCgD3f40AhStr+GJDMA--.27297S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGr4fAFWftw45tw18JF17Awb_yoW5GrWDpF
	sxKFn3KFWFqF1qvFZ7CF1ayFW3Cana9Fy5GryDurWfJF13t3s7Ww4YqF10qFyxWr92vr4Y
	vr4UWrn5ZF1qkrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zi0eHkUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QEHRWsrhQFh0AAA3b

smack_fs_context_submount() uses kstrdup() to copy the default, floor,
hat and transmute Smack labels into a struct smack_mnt_opts.  The
generic cleanup calls smack_free_mnt_opts(), which only frees the
container, so each submount leaks those strings; error paths during
submount setup also leak earlier copies.  smack_fs_context_dup() copies
the pointers without taking ownership.

Labels stored in struct smack_known are global and never freed, and
normal mount-option parsing already borrows the smk_known pointers.
Store those pointers directly in the submount options instead of copying
them.  This removes the allocations, avoids the error-path partial
cleanup, and keeps smack_free_mnt_opts() and smack_fs_context_dup() as
simple pointer handling.

Fixes: 2febd254adc4 ("smack: Implement filesystem context security hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 security/smack/smack_lsm.c | 34 ++++++++++++----------------------
 1 file changed, 12 insertions(+), 22 deletions(-)

diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
index 3a4a335..5085c8e 100644
--- a/security/smack/smack_lsm.c
+++ b/security/smack/smack_lsm.c
@@ -639,31 +639,21 @@ static int smack_fs_context_submount(struct fs_context *fc,
 	sbsp = smack_superblock(reference);
 	isp = smack_inode(reference->s_root->d_inode);
 
-	if (sbsp->smk_default) {
-		ctx->fsdefault = kstrdup(sbsp->smk_default->smk_known, GFP_KERNEL);
-		if (!ctx->fsdefault)
-			return -ENOMEM;
-	}
+	/*
+	 * Labels in struct smack_known live for the lifetime of the kernel;
+	 * store borrowed pointers, as normal mount-option parsing does.
+	 */
+	if (sbsp->smk_default)
+		ctx->fsdefault = sbsp->smk_default->smk_known;
 
-	if (sbsp->smk_floor) {
-		ctx->fsfloor = kstrdup(sbsp->smk_floor->smk_known, GFP_KERNEL);
-		if (!ctx->fsfloor)
-			return -ENOMEM;
-	}
+	if (sbsp->smk_floor)
+		ctx->fsfloor = sbsp->smk_floor->smk_known;
 
-	if (sbsp->smk_hat) {
-		ctx->fshat = kstrdup(sbsp->smk_hat->smk_known, GFP_KERNEL);
-		if (!ctx->fshat)
-			return -ENOMEM;
-	}
+	if (sbsp->smk_hat)
+		ctx->fshat = sbsp->smk_hat->smk_known;
 
-	if (isp->smk_flags & SMK_INODE_TRANSMUTE) {
-		if (sbsp->smk_root) {
-			ctx->fstransmute = kstrdup(sbsp->smk_root->smk_known, GFP_KERNEL);
-			if (!ctx->fstransmute)
-				return -ENOMEM;
-		}
-	}
+	if ((isp->smk_flags & SMK_INODE_TRANSMUTE) && sbsp->smk_root)
+		ctx->fstransmute = sbsp->smk_root->smk_known;
 	return 0;
 }
 
-- 
2.53.0

