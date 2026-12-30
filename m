Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671879;
	b=fdh0oujcMC2WSSID52H5T3lrzipQtOG7ohjrSLXVz3dzMTkyVWN5Bs+rauOoBIxopiLK
	 miTc3iUDJPGoNTmgspsfuEgA4RU3jL215pFJ50foEZ2tEKA6Unsryajp08HYpKhBu7Wdy
	 bhtFf1++joqsJcOwQuGonny6cPmBfM7t7lWMPzPQZBbwMrAZRC9HWcwFBa2vCZwCBnqDG
	 Dp0U+YinL76uYRSGuvLwhNVjpBLI1DFvmdyI6dcJkg8q5Vt7BRAtElc+RAUVguSZC4Sps
	 NFxzXFCmFG3d500222sEcDa7AKFtRq/bIx9tTauzukt/pQYgPgAIFbfnNSi9dletYlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671879;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=twqtTgPEKCSMxRtT9CXoYHS9m82E+Rc5QmGFGdhwrLs=;
	b=W6Kp9zdHWGHoR/FDdMb+qHW5mJ9ImSNCZaMMu4DKu42YrdSm5IOjd1gQsjvm00J52K9K
	 ASw7jWTnJeamt/TDAKp3IV5sgeU1WmYdHoMieTrN9gnycp/5gySQ3eqvsO04GrFMBjhdG
	 9jrJlWuRSTSJ4FAo7InGOHdFOLNfzevtNSClpwhEwJNUYKuszV+spumZn5wQ2Np0M7tap
	 EBcQQzjz6/wlRP7yG+7FJcpKTPL3cL+HvBgym+T/zmnM8EC4qkkUrK1murji/eqDQuQU8
	 5kHLj9/t/N6uJxI/h04waPsuEHssHJ+9G2Idh9iblRbNlR5mwFJ/qAa8uoPF7nyyJZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=rxeBVlEN;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41345606A31F;
	Wed, 30 Dec 2026 23:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41345606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=rxeBVlEN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798671879; x=1830207879;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=twqtTgPEKCSMxRtT9CXoYHS9m82E+Rc5QmGFGdhwrLs=;
  b=rxeBVlENAu+952sGss076IF5vK7bcskKepnZa2/eWjnDGnqq4SXV01no
   84HnBIzspUT9wyMH3pduo35EBq6Eg1vq+F8mAd1VJX4jrA8BaWhWVsqND
   UAv2fAT+kJWqFTa3/uF5QBYCIvEBKFa/Yw8jPU0rI3RkCrQHGAiwsko48
   dipHw5CC4xx1iME7GmQX7rCQCcYURuqGHWAWZIi2xYoTcgH6ZR8Tp2I8s
   prP9HdHFZz36PIig2v/d51GJkQLqDoPbrFzC93hjZc3pyF6JW7GD+Pjmg
   vL2C2PWGvIXQV4FhnouZ8U0AC4wC19CO+VhmTE/+wDteFgVsY7WULlSl1
   w==;
X-CSE-ConnectionGUID: O7GdoDkGSdOMMsnPnf5+wA==
X-CSE-MsgGUID: lwI95PXFR6OmTqVh806xCg==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38436214"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:04:38 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:6831]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.5.24:2525] with esmtp (Farcaster)
 id c9b0a268-aa8d-4aaa-80ff-1fd8bf366cd6; Wed, 30 Dec 2026 23:04:38 +0000 (UTC)
X-Farcaster-Flow-ID: c9b0a268-aa8d-4aaa-80ff-1fd8bf366cd6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 23:04:38 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 23:04:38 +0000
From: Jay Wang <wanjay@amazon.com>
To: Fan Wu <wufan@kernel.org>, <linux-security-module@vger.kernel.org>
CC: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge
 E . Hallyn" <serge@hallyn.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH] ipe: copy the whole plain-text policy in ipe_new_policy()
Date: Wed, 30 Dec 2026 23:04:36 +0000
Message-ID: <20261230230436.6280-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

ipe_new_policy() stores textlen for a plain-text policy but duplicates
the text with kstrdup(), which stops at the first NUL byte. When the
text has a NUL before textlen bytes, p->text is shorter than
p->textlen claims, and ipe_parse_policy() then reads past the end of the
allocation, because it calls kmemdup_nul(p->text, p->textlen).

The in-tree KUnit test ipe_parser_widestring_test() does exactly that:
it passes a UTF-16 string, whose second byte is NUL, together with the
full byte length. With KASAN enabled the test fails:

  BUG: KASAN: slab-out-of-bounds in kmemdup_nul+0x51/0xb0
  Read of size 116 at addr ffff888002324b80 by task kunit_try_catch/115
   kmemdup_nul+0x51/0xb0
   ipe_parse_policy+0xfa/0x840
   ipe_new_policy+0xca/0x1f0
   ipe_parser_widestring_test+0x17a/0x280
  The buggy address belongs to the object at ffff888002324b80
   which belongs to the cache kmalloc-8 of size 8
  The buggy address is located 0 bytes inside of
   allocated 2-byte region [ffff888002324b80, ffff888002324b82)

The other callers pass either a signed policy, whose text points into
the PKCS#7 blob, or the boot policy with strlen(), so only the test
reaches this today.

Copy exactly textlen bytes with kmemdup_nul(), so that p->text and
p->textlen agree and a policy with an embedded NUL is rejected by the
parser, as the test expects.

Fixes: 54a88cd25920 ("ipe: add policy parser")
Signed-off-by: Jay Wang <wanjay@amazon.com>
---
 security/ipe/policy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/security/ipe/policy.c b/security/ipe/policy.c
index e542329726bc..aa851c26eb4b 100644
--- a/security/ipe/policy.c
+++ b/security/ipe/policy.c
@@ -193,7 +193,7 @@ struct ipe_policy *ipe_new_policy(const char *text, size_t textlen,
 			goto err;
 	} else {
 		new->textlen = textlen;
-		new->text = kstrdup(text, GFP_KERNEL);
+		new->text = kmemdup_nul(text, textlen, GFP_KERNEL);
 		if (!new->text) {
 			rc = -ENOMEM;
 			goto err;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

