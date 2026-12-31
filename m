Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743637;
	b=of8wIDiYNhNv68Zw5pedEorP6IPCUH+c+UYSnuiTEHZpYgBNqZcocBs3HrelA5n+Fftw
	 vl/VW3c01enFzmkZeKe8ZEYeUcOqc5R9cQ159EdSifYDcLXC494j4cpvPrYb/qmMY1xV3
	 hfU95UJC2Q2K99XRTu6ZCMzjO9/f/GzSRgOBBOrIEy8cD6dPSlPXBivMipU6O5529Uct+
	 YUrJDt/qsImNd2ufJ9JhwB4BpefyybYS3s4ArDrqE16qvHxmO5REJF/+P2s2k9+OEBON3
	 BTVFAADWlvaBc4g2NpbDqVw0NCON+wz2oSDmJ7Hd/6TyZ2QNvTdRqWUBet1ixcsu7Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
	b=FNKhPiIth/hkh0rAZ1SGP/jzoStFs4d96XskinZ96x00bDU/Yy0V+IhAN8XlWofkY5qT
	 9LCwFDDMne9/2dhFB8+Dp3PxKecEBMP/N/ZWW2Ua806T7dBHtVqEfuIRLDNcONWP48QbO
	 f7FE7CIs4bPnjTUKD/DN1uLUwAiGKEmgEbYFm1rxqOMBKj2+aQwLrmSfDhXgwa3Mb3FaP
	 BslpITsbrihvewyoQsqQFJR4FU0uPgWa2/epWnNh+fhNmf3Kw6bDJirfw98FpZZbqrQEX
	 qBcUg4VzuX6gc6quW1m8bvLMtEcEBfTxMhDyg5fA79wGAKqoCX9j8AK09KF58rJt60A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fW4DouGX;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5D8606A685
	for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 19:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5D8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fW4DouGX
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7206decfbc3so4657364eaf.2
        for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 11:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743636; x=1799348436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
        b=fW4DouGXtOIFaQAO2xJzDVoh/ymom9qhJKkCIaenWz3DSiFqswgVnyCgjb4hu8KT0H
         OKrqh4O1SSu92zAnMvDtYkMu4U2IJ2CscQ9q8Woo7HUbom+ieljAc9dao+p85Hhf1BcR
         hf76dNuZ+Qmw0jtMBxpUe9hfKvSwOLe+3WTO6Y1A/Xd/BJJLJksem3wkgCk8G/sVH6mL
         RXmyZf0RN/nGNX13Hqwji0s8p9/N9+1uc217Ka9SDB8YTrbfOrx5PoTAiOJJtGIzSoqy
         xxBVpux+gCFFW1rrXJG6WAODTD4eQ9MtzvCmDjwPCFAWfO4eNdeyg5lyL3BwnCu5Pcjg
         v3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743636; x=1799348436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rOBk/sI2QrzleHAnKTnKQfnX1BbUrj/JVQQBMe9q+Zg=;
        b=b1Ma1BDKw8NeLP7n5NL5CKPzh2ixvbhCxCMVpVRMniyH51cQCrhLu3gp40Nj2hWY5P
         HvhuYbWc0SgaEwvp2kr2TG+eu8QxbWZJo7HXKh0P7wN1bH8qQS9pf+Quyk29WTpMoOC2
         fiiQAMJAHkoE/h17xPRfcZZniZM8NIFFx4yw7vm0Kgb+X4Z8VsysyuW0GXgMUQnEA1bF
         Sh9C7EszEm787URisQSRQFmV+08llJ6hTkrSt9x9tDVkXwTIG3wA/DzvAoGQQNt2EmUG
         bedxkENba2PoCPWXYLwyAKDS0KKsIp5SKJP2LwnNfiMOXa4JMx7tzB7fly5Lzd3GyJeg
         6p2w==
X-Forwarded-Encrypted: i=1; AL+hErGpPe+6hScMwIKwV6d8/L4VTv+i4z7QQ71Y6b5a+K4V9bgKuj9eGorYWNWmbenTGVkoTh6P8EGobgTu0SETE0vbHWdsOK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE19IK7VYoSTSmpV44O4frYLaSebyUbfr/vsOeoEEkS9H2ha4Mk
	WWdmj9mf4L4EbpTl1sEa3qUSBs1A2ZPWpo4W4B7qQ8Rix1L6sTPlxlAX
X-Gm-Gg: AZFdTZfrJt+9ZucqZuMHRr5OpLsIGbrYOgZ+Ws2FlQtUrdgA/rdeLPZVRGeb6AnZDYa
	+GrEiuawmWh3PURtQ3ujEIDkkPnHK7vGluHiNpoL4QYHqbjQsq7mwIkD8L2ATbG4k6qfbhwxg2z
	1h3UD6FYCrPnbcPlx8+qfq+IncUFfuLcPP26JeeHBENCueho7TXhLUXcoAiaIweHS4MJzG3hVOV
	3/ZymhCUYFpV5hALrPCUJlcj1nZgN4W5LDsntE/U8Sl4EdTa/YY8UzxPwoqHa3L1/mg0EYh1w2L
	UfuoMbScegurmMPVB10xq0FDzEl52bEHT4wK88tb3ZAWVx+klPSsIWOKr2NLlbRPZ2SmQM49/xT
	pP9WL5JYRwqxcJam8scgjnhQtsRJj1zgEJuf98zdwvpqCbLxjSkdIRtywNLx9c6WWRzN2dszE0A
	FLce2J1K2XMDIFzmAwNMQh7hk3T+coGgT+VZRqT69vgFDbcVhjqmT6uN4q7LQ4MPwtzBzdfn/cF
	szUgt78xUOwPF3osW+n6CPZ2trBIrCjFrQ/1fKh9W1M5kO/uej0y/kNm3CKtV4ToQhH3bghnGgp
	SR80nMvRoJyl7t/c2krmDpTaLC159UthPQhRWZdmarCjxhFhcL7xqFAFfuLSo7UyWZSik0LpJXx
	0bw1Kyt+saWCHXKGS/w==
X-Received: by 2002:a4a:ee0a:0:b0:750:d75d:c46a with SMTP id 006d021491bc7-750d75dca0dmr12792475eaf.37.1798743635565;
        Thu, 31 Dec 2026 11:00:35 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:34 -0800 (PST)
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
Subject: [PATCH v3 2/2] Revert "userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0"
Date: Thu, 31 Dec 2026 13:00:23 -0600
Message-ID: <20261231190023.147890-3-danishkhateeb03@gmail.com>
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

This reverts commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7.

That commit asks the LSMs for CAP_SETFCAP whenever a user namespace is
created, and if they deny it, the namespace can't map uid 0. Existing
policies never had to allow that. In Fedora, xdm_t can create user
namespaces but lacks cap_userns { setfcap }, so bubblewrap, which nests
two of them, fails there:

  bwrap: setting up uid map: Operation not permitted

GTK loads images in such a sandbox, so lightdm-gtk-greeter aborts and
there is no login screen.

This reopens the gap that the commit closed. As in v7.4, a task can map
uid 0 in a namespace it creates even if an LSM denies it CAP_SETFCAP.
Fixing that needs a way that doesn't break existing policies.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
Suggested-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in VMs on 98540d5e5c12, with KASAN and lockdep:
    
                                          before    after
      Fedora 45, SELinux enforcing:
        lightdm login screen              missing   shown
        in xdm_t, as user lightdm:
          bwrap --unshare-all --dev       EPERM     ok
          unshare -r unshare -r           EPERM     ok
        in xdm_t, as root:
          unshare -r                      EPERM     ok
      AppArmor, profile without setfcap:
        bwrap --unshare-all --dev         EPERM     ok
        unshare -r unshare -r             EPERM     ok
      Landlock without CAP_SETFCAP:
        mapping uid 0                     EPERM     ok
    
    The root and Landlock lines are the gap that this reopens. The namespaces
    setfcap_test selftest passes, and the results of Landlock's cap_test are
    the same before and after.
    
    An LLM was used to help with this patch.

 include/linux/user_namespace.h | 5 ++---
 kernel/user_namespace.c        | 8 +-------
 2 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index 370961fde45f..91232053775d 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -86,9 +86,8 @@ struct user_namespace {
 	kgid_t			group;
 	struct ns_common	ns;
 	unsigned long		flags;
-	/* parent_could_setfcap: true if the creator of this ns could use
-	 * CAP_SETFCAP in the parent ns at the child ns creation time.
-	 */
+	/* parent_could_setfcap: true if the creator if this ns had CAP_SETFCAP
+	 * in its effective capability set at the child ns creation time. */
 	bool			parent_could_setfcap;
 
 #ifdef CONFIG_KEYS
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 46e0ea2bcad0..7491dc4c05b2 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -128,13 +128,7 @@ int create_user_ns(struct cred *new)
 	if (!ns)
 		goto fail_dec;
 
-	/*
-	 * verify_root_map() relies on this once the creator only has
-	 * capabilities in the new namespace.  Let LSMs deny it, but do not
-	 * audit: the creator may never map uid 0.
-	 */
-	ns->parent_could_setfcap =
-		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
+	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP);
 
 	ret = ns_common_init(ns);
 	if (ret)
-- 
2.56.1

