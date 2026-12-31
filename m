Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743633;
	b=yVW1tosnue7mQmJfV/MjQERFmFKL+Vp5OlprmkEho1AXOU4i42/gyOxWQI9hAuDoN7Id
	 h968hXGRAGM/mvgB3a0mwzQOtxHK3b78cNeTgkeEKDFVpanAjvalifgKCRRDhfBsHA8ZH
	 J537wme+dK4wQxxlFx202dH1/I6XFJMv5ADjEEPIhr7C/5rtCt3iS1i/GEcvaqcc+YSE+
	 9Qx60psijzNaOnGwazODjO7rSEsGEdUE90QgYLYnydi8hod8LhpCoiddqFbCLRcaTykBr
	 1jSrcCJT8Y+gv0fWwDCabQCCRNGLHLN9dAO210AUivCSE7Nf6hvmbZYt65ESlAJ36VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
	b=bSczv2Gmd2sAyOjnAHXnqBecBI9p7OBaKnzHqJp6Piq867oM1o21qpiuMnqdgfTUJqGh
	 yObumi56zNdOZ/TXE5RNErnFqGURO8pxgDWjLK2Ad7GYAoTDGY55fSUOUND1ZIhMY+eVA
	 jk2JFX3ku5er75twurBg0RGU/f9HhsRHIpiBFt/PXOXd35K4vU9kG5kQsleKL9IfwmhZD
	 jf1H+HgNNAbCLZdkftk0VbJagYVCg4bVOEYxRvMdNMtlI7mXUg598EL0uFBQ5fj2Vimqw
	 EOb7vqmNd4JyCWeKp1jERrRQPlw0FALKArjBZ2XjkxqC/oaKsKpVsykLcrCUTFkHwOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWQarWHI;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E557A606A685
	for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 19:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E557A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWQarWHI
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86882c3d721so1775173a34.0
        for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 11:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743632; x=1799348432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=ZWQarWHI8+nSxTUVFwj6NpPxcWbDPdS6XyOyFCCjJRNadtqcUnDfY7qcWhGhhxC8z4
         EJn4MHKVTl9EP08CUkeL1iDeophrmE3gUr8vtCAtIcvxW1PGgOR9+VeeuwchNdxOIR+6
         20XHnOEho/wpKEEW8xqKpc2QtO188oBHyh8TFtTurUJaNETkDiFny8ejswbytO+LKqq6
         0fKPr+KM7GYA22Qd5bqsKtWp0++8gPZWLkzQJ6dETImKjj/bRMi44Qf2RYPIroggU6sI
         QsspjIIGDS8j1NoKfTrGim//5lwqxwOBccpp0bKxQX1kXuQIRMsUPnxXXmBDeY26QiRS
         hJ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743632; x=1799348432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=sHv33qDxZ5bzk4EqpKMF4zKJ4KAO8P05N4eMdx6/4MoDfbeEyNfm4EczQJpJR0/+Kj
         ftVYLENxeqeE1m3Cb0xxh6mDItHdKkOd5kvTPFcVUum3xC+v3W3c8WMQwXd10I2MpC17
         evrF88JkFT3bZywvd3p7c0KZC3CENe+uZAtzJ5ZAGx61gxgdddw+lE0lk+mnG4GOzYAK
         KkgWm1c6KO38fGDoG7Pf3kDsXuFHyV/VGjLjR847QHRQPEZ5plwD9Zlm9rLPqSIFl2bH
         s49VLVBzGN0oGM3YuTRpMg571zD6EM61UJvPsey8wFgkSwElNA3e7t7WQjpOAWSswWvm
         yDvQ==
X-Forwarded-Encrypted: i=1; AL+hErFD1xjHeMSRm18GWHoTm6Bzc2O0tVzqqPjsw/nRRbC9v7ljLZl9HXz4OJ2bqzNUnRVlU9j9KyFgqKKfIA/QSvFyoLjlsxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJAEn7Raebgt66/0pMJR8jLlwDXBuUkaqDruWfG0jpee319zY8
	rRBtjrCF5aZk6GEMb29iQG397WPdzNxdLXiYTkQjmkzH+t1zN5ul9iXK
X-Gm-Gg: AZFdTZcfDjNNvZgnCPFddusEJ1O/67KoKi0wI0PBJyWx0z3Y2aK6gpSLb+37Wp1BeP0
	/PFzLOCrmFFAXv+d9t73PMtQY2Q3fwI2hph7fCDgcmdUtxLBELACaXfYcl9k6gMo0W30QHaMc88
	tfQ5fYaPomCFrSLfU+4Vb5MnUFKhF3eXz31tl1Emy41By+i4SW5pu759iINWKJPSGTEVuZfRGNf
	xtW456lJ2g38OzCNLq+RlIs+ER/z48op/jgCYdug/Q+X3QHjJOb36yFQgIHl1Dq8hYdUT0Jw9sR
	H9TwjNn0Bz6SIiz3p72/gNMMZRTEFEAxmGkzV1Fk3Z503uhB5OLGFm8QXbgfDiwCCziyTGigS1N
	Uz3QfxhS+db7+7wXdYrH96oryNi4YYE4CDXmAmoRILdsHMd8UKd8qaxPPg3ZImffM+OMynBPzCY
	bT6gGtHKFZk56hU2UnwEz9vlGR6FpF6C7Zn1OHnQ409TqFi6rmOZPy3HIln98if0uk8/hSYXxhI
	Tnkph9tgnvoWicqxgUQPTA0nK4/T87iBgOS3Mtrr+Bhpz1SSdVzABVbVvwTBXHrX7CY71Snbyr3
	ySzLseojimHdc9sWvqlxLS6oYP4pQd42MMgN+eqDklMoUhgx3Ojv6rra+c5pyUZt47orPL6tiAp
	tUNoTB6J8JL61eER63g==
X-Received: by 2002:a05:6820:200a:b0:735:90de:a0fb with SMTP id 006d021491bc7-73abcd62dc6mr21297318eaf.3.1798743631846;
        Thu, 31 Dec 2026 11:00:31 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:30 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 13:00:22 -0600
Message-ID: <20261231190023.147890-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231190023.147890-1-danishkhateeb03@gmail.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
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

This reverts commit 8db7265b44a2fcf613aaf0666573b256bb94520b.

The next patch removes the only check that passes CAP_OPT_USERNS_CREATE,
and no LSM looks at it.

Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 include/linux/security.h | 2 --
 kernel/user_namespace.c  | 3 +--
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/include/linux/security.h b/include/linux/security.h
index 16483d552be6..1b58f53cce16 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -75,8 +75,6 @@ struct nsset;
 #define CAP_OPT_NOAUDIT BIT(1)
 /* If capable is being called by a setid function */
 #define CAP_OPT_INSETID BIT(2)
-/* Is capable being called from the user namespace creation path? */
-#define CAP_OPT_USERNS_CREATE BIT(3)
 
 /* LSM Agnostic defines for security_sb_set_mnt_opts() flags */
 #define SECURITY_LSM_NATIVE_LABELS	1
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 2a5ae7f338f9..46e0ea2bcad0 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -134,8 +134,7 @@ int create_user_ns(struct cred *new)
 	 * audit: the creator may never map uid 0.
 	 */
 	ns->parent_could_setfcap =
-		!security_capable(new, parent_ns, CAP_SETFCAP,
-				  CAP_OPT_NOAUDIT | CAP_OPT_USERNS_CREATE);
+		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
 
 	ret = ns_common_init(ns);
 	if (ret)
-- 
2.56.1

