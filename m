Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608696;
	b=Yp/iI1LUKx1H0Z4/VISaDmq7YbtCKu415+uJlycd5PwfnFzZ30B496W16HzRWoMv5WK2
	 Z6RPBV1w6xoGV+tezCRckC1dHyIn6PZ4fZvNsjIFLW0oCZB9HV8Np94SAdFbHBbuCeIhn
	 hSKxnANOQlT8JjYycC6ckvQ7PrkX+j3RsUrvjNaU9nGm1f2TIKgcIzr/hq78W3YzXXMJt
	 OAP4QI7Jp2JhAnU/e0Y5uyIebnIEjz3agSF87VNZXbZHVf1MkPdO6TeABnfPg/9Os1TIh
	 bhix1rY1pqU+UcM0DYX4oyJswtLtPzx331b8odHHAFjY+fXXYqIGaajfb1w16mefI4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cfAYQCAoWlRWxVi3iFMM/APy6mXY9ZlaV/2OSmaXmRY=;
	b=jjzrqQRdHxuHUI9eO5dzMOMX7oDrYLLdE7Xt+rTnj0NlQPHvbIJGyvpvV4lHFWI+zeIR
	 qDJh6rvNzUxTMFDq2qyD5Jx3lAK4iJ4/OnOdPkJUM9KWNnLpashqpHR83LhV1mJHu4wmr
	 PjbbcZo0Y7MBMb8GAs9DM2Jolwbk2i/atEXTPpx8Y1oSaM6LUeWLq0JzDZBPzKqfNDTQX
	 iTXxYnJyegDMFpTu0IXArAc778fwN/QofbfdnxEoSMdo202pXlR23zjPywPNdOGJN5PCI
	 5JJlJFD9RbBh5rOuDuvpV6lR3rj3PRNW9DomJLimH2OgxXuUc/FRperk0uN036vfXvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKQynkMk;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B863606A335
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 05:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B863606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKQynkMk
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so37332165ad.1
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 21:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608696; x=1799213496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cfAYQCAoWlRWxVi3iFMM/APy6mXY9ZlaV/2OSmaXmRY=;
        b=KKQynkMkCfKA3tMW5k+vlXpfxNGueOHG1WbEVRPLdz039UhsjWTHYCRub7fGEIBMUI
         DjLDgTszK2NqBI6MXxyKQnq6FrYjwBliTg9UMtcgNKOilzC4WJnjC4YU6Qjylietc6v4
         /tAHV75K7jQSNquvdosdYlDTgMCK+QmhCSy+vlN4nbToFOb2edy2QZ/3LnltBXS91hkG
         6Ht+8sCy+jjaoO08zbpMVHEWWW/GwRQZ04Z7eT2PfZJYrP5hCjS7HS7wSxFhmOqsoHc/
         Hd6C2uYAiyme+dxQy3X5VD+qlnOdfgaSntvAiy4sdr6AsA7U4LBPbS4f63CkHSdVi9pt
         o2aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608696; x=1799213496;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfAYQCAoWlRWxVi3iFMM/APy6mXY9ZlaV/2OSmaXmRY=;
        b=bF4aiCnrCkCcowwDWO+nIVZ/942R/uHse61xnI+XWJU9rKXpVCec6L7htwlgsBblv5
         I34grcN2+0rkZm9s20BGM59Dt8NMGCDJ4WBc2p71JQ8n/m7KdIRVxHJjbIvTa0WXHV+V
         2OhSGLRz5cIaobb3lFVVACcmBmcg2h+3YJDb7AgxXVrOh32PYHY6i5P6p+VwPXUK6QHo
         Z/cwsHnARoK1cak2Mq2RAeaZQB2HQwQjkYxJmgcOxJkaTOsdZDF2r0Ow9Bfew6GIXKTW
         L5eq0OxejNXXM/4XhNpCFKvgfl7Kp1WYeBBI1Rn7+4lb+55eY1i5ScJTXMQtjZdiyQ2V
         dEuw==
X-Forwarded-Encrypted: i=1; AL+hErH0OhQY8Etx9FHpYNieCBwAHQb0Bm88a8aDk6xAg0Ay5SNJfGhXnx3oZK+jsJGH9MmVzTW0hNQHkZEE+bWvOOZ1AD7hOOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/YcpIALrn+YJKOBVd8FU5NZy4Nomx0cxUxUXop08aymRyIgvp
	8Mu1/4muTYNPI6QrlUaeGCqKkEbH31pNn0SdD2QNewYLrCv8I088AFTI
X-Gm-Gg: AZFdTZe++bwJjB7Ap2o+5178PLJIKfN4sbGUeNAVMJp/b5xinesag4x7EFodRGiDhey
	NbsA2jhKyhKSwI12tn1aL4d5Q8tFGrgM822kn3uP57jRPMihzcU5EphFvoVdAEUDCocBhgFl1x9
	iV8uSotmxpFIFnVjreLDjSTxkzngCYSfcdNXk/jB6XwT2z8f9OjFvVZxS6JuCDWRRVLJ8bY5JPP
	uPpp8lUSBXQsakaHGPsi/vCIRmA/xE0x0NBSM3d2Mc1kEpjI+WgZ5FZk+DmheaL+g74WIyCnOwl
	0VcFhTwuyFvqU+9gJWoqrQ9tYg9WzsRF5UUXmq1vYY/JcjMt7PQp71+uLgFUgsVbUNVm4lTks5q
	TaSU1X2SRXKdrfBojTTM8f8cprBjIt782RjHb54PY3Y0EPTzDkklduFVVsGTcXpmjO5b70iqRyi
	eJlzjsVkUWYNwcPTuDZsPJFN0GG+96WOU59RCf/wZzqpSwKgt+nHOrJidvQSgCPhmRnvIcqyvI7
	0z5rhaJqDQ/2g90UrsvMC0NuMQ9+YRGJMzKvSiii+/q307zaPfxPi9C5Ew5llFfTP0FPwaIBSeW
	ieymeVocyvITKPEWvbGNPvR/LCLwuhpFxFxcYqQ83IJQ1j46zbuXPCd6+4vGMoc2XPzP524E2wu
	eVb1NBWXsw/+HaDMJVKz2E+Zr/6MlszvqYu8R7j2zzVMVSiCWxkr6ZQO631AcLRPsUCwnDgOQ/5
	2ndnJ6F1RkDx04tQgxN13AFHCxFriPphQ=
X-Received: by 2002:a17:902:e84f:b0:2f7:7797:d05 with SMTP id d9443c01a7336-2f777970e9amr150420705ad.39.1798608695450;
        Tue, 29 Dec 2026 21:31:35 -0800 (PST)
Received: from jayce.internal ([116.124.66.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm222275065ad.19.2026.12.29.21.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:31:33 -0800 (PST)
From: Jechol Lee <mr.jechol@gmail.com>
To: john.johansen@canonical.com,
	georgia.garcia@canonical.com
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] apparmor: fix dentry reference leak on namespace mkdir
Date: Wed, 30 Dec 2026 14:31:28 +0900
Message-ID: <20261230053128.1083050-1-mr.jechol@gmail.com>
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

__aafs_setup_d_inode() takes a reference on the dentry it initializes.
For dentries created through aafs_create(), simple_done_creating() now
drops the lookup reference, leaving exactly one reference owned by
AppArmor, which aafs_remove() releases.

However, ns_mkdir_op() also passes the dentry through __aafs_ns_mkdir(),
which takes a second reference in the non-NULL dentry path. On rmdir,
aafs_remove() only releases one of them, leaking one dentry and its
inode for every namespace created and removed through mkdir/rmdir.

Make __aafs_setup_d_inode() just initialize the inode and move the
dentry reference acquisition to aafs_create(), where the returned
reference is needed. This leaves __aafs_ns_mkdir()'s dget() as the
single persistent reference for mkdir-created namespaces and keeps the
existing reference for the root namespace dentry.

Fixes: 5c6c7ae93236 ("Apparmor: Use simple_start_creating() / simple_done_creating()")
Cc: stable@vger.kernel.org
Signed-off-by: Jechol Lee <mr.jechol@gmail.com>
---
Tested on v7.3.11 with QEMU (tinyconfig, AppArmor enabled) by creating
and removing a policy namespace with 140 profiles each round:

- before the fix, inode and dentry counts increased by 1 per cycle
  (8 cycles: inode 1393 -> 1400, dentry 1387 -> 1394)
- after the fix, counts remained constant across 40 cycles
  (inode 1392, dentry 1386 after every removal)

 security/apparmor/apparmorfs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/apparmorfs.c b/security/apparmor/apparmorfs.c
index 6e5a3cf..6f15ea1 100644
--- a/security/apparmor/apparmorfs.c
+++ b/security/apparmor/apparmorfs.c
@@ -316,7 +316,6 @@ static int __aafs_setup_d_inode(struct inode *dir, struct dentry *dentry,
 		inode->i_fop = fops;
 	}
 	d_instantiate(dentry, inode);
-	dget(dentry);
 
 	return 0;
 }
@@ -366,6 +365,8 @@ static struct dentry *aafs_create(const char *name, umode_t mode,
 	}
 
 	error = __aafs_setup_d_inode(dir, dentry, mode, data, link, fops, iops);
+	if (!error)
+		dget(dentry);
 	simple_done_creating(dentry);
 	if (error)
 		goto fail;
-- 
2.53.0

