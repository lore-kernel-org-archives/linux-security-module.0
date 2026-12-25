Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166592;
	b=ioI9HK/96q97MPejivvmnKZfHrpYubC/1e6WHgFmjf0d3ZQF7L42HTJFwmchLvyzpa0L
	 BIoHft4XN2WX36R2C6vdtXRtR2XbFwnr9LQdZ/e8aQicGv3JiSsxLaR9foj/xs258PyXw
	 U0VJ1OzWBxqgMUWlCMHn6UhMtg8sJEhCZoWA2hIFdYe+TpOJfh41i9I8VHW9G2ZFXOe6h
	 3wXODqXDq80geciEEm4D+rJBDRPvCjen1XqQPBp70JKGjBcsnD4OSR6RkZIcnzf6mEMcv
	 K0wENjs7xnAK/SiVcXI0A1mbBL0R30FMFWEjPVDjQug/rHhBRnbUA8pMkmgJ0O7IKKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
	b=E6hFjUN98CKtDYYk+a/hSD+/N26gNTTLzNQxNU6VPC//wu+NuAtGY9KA/nHLgaPK6dJT
	 dJnS4Rvef9bUq8EBf9AM8DwOBcMTh4BIRKXC94Zv97WgTY/m2kQcTaWRwyRh2xGghfC0H
	 ZCpqX3RifaTpdAP9aa76HldqnVG/XGMhL2JmpUVQDx4r5ye6s8I4//YTRg1rkJYvSw2OX
	 8r8IiiRXswxL59X6WuDnUcvu6o7N4PKCIIb7enVMtOGp526Ow/ur+RcB+aj2iez+N5PJg
	 k32bgYQJOBPubH/PEYWSlXTEU1TsMPKuuBrauf3wDZdzLi0KS6vp93TlpkXhFWiRf7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szmdOGv4;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C5A606A31A
	for <linux-security-module@vger.kernel.org>; Fri, 25 Dec 2026 02:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szmdOGv4
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce4650c0019so202784a12.0
        for <linux-security-module@vger.kernel.org>; Thu, 24 Dec 2026 18:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166591; x=1798771391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
        b=szmdOGv4VxclJUkoTObudRRl9ghy6fza9j1G9yqF4I7Wq3j/58HZXRgKw3eTBaGURr
         owF/HLrcxHSkF4MR2ODeKYV9nPqlywvD0lEi04XGGFYqL+Nso7PMxJbk3e0g91IuEOs1
         XLAn+ZQt92pGAwB9j7vKNyijIuRv9zmr88ekn8IaRXNN9hNuukY6WE6p39XXVIoyGvYl
         Bbo7MxTn9XE26YeOYljdPJtDbuPYSMjiNa+obyeU1m4FgdzjoNiJDwI8uMiUXutaTJsl
         bMa+E7llMj+zO+27F6vSfRR+e21eH2uABl0anISoKUgOCTPt8TLUzkA7k0FmGaI6g5jz
         HX6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166591; x=1798771391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nj1yStvUrgCNvmA2/JvyFBEBKnFKzBKZ/PrIWLemGeM=;
        b=P5bc0R+IHWEAmiBJz1DZ8FlI2LhhwOrQyAaKYYd+c1flyOpEjWKoAHy2ZVfFe1w//q
         LfNCKuVaEdKu6+Q63gywjGB2NHcN0jZ8wxTKWYAaKQAWgfQM29ZQUOnU8kUoZuUSzm6J
         zTZaRmG2qX9IGVkANa7AMAgzB7w7pDIRyz8vr1n5sJPDoy3vQQo1HprFcrqfnmJwjLrB
         GAL+RllfcQnp4anlNRh43AMvDGZ+49ht/X17DfJOxgVVgooDU6IlUppr+M1YQKToiayU
         uuZGO2D92bBe1OxvLE3bPMOWub7iJ9yNNfZV5kSz1CnWLV0pSBjiLbmWEgTaw+w5eY4r
         mqeQ==
X-Forwarded-Encrypted: i=1; AL+hErFQpAvUOZiPYB5AXvBZDxuX16jrbAi6VVvVVvLFau7xF7N5En8ffDZGzp+GvQBx79tG2Xxr755RCmVM5PwWrl1mJr52mr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJdjEDoeJb+xj9nFgqcupAtxfKMvbNKVFW+rOnq9BdHmzXvnKr
	KStU/Lm+AKf4lIBUpBgj3G9d6Uk4Bbyd1wRHWIqDtU3V6yGlBJJgoR9O
X-Gm-Gg: AZFdTZedB1F005wHxOzgX4bRRHOqY21p25BVV7zPL8nfmdLFJAUzGqeM8UhOPS3cwjp
	PIjTsC+AHl9or80jt1ANj+hZfXKPTckKJZp3TwspiBQml4x7LZx6AZLsrGJKztLWIm3u9tOOZmU
	mkM0X1SkkodbDSMPI6BzwJtUg95f6OKR2Y5nPn1iY0e40Z1bHAfu8wp2Er/DSK5ehOfdzqtbZMy
	77OkqkI8vnqZqTqIu570b9WwhH+Dylvz5URK6/lNf3/2oAvt9139NZMBMhC+fvnc5clZYHvBZ7Y
	BWa45Ypj/vkRcV55kxm78lUcUl4/SLyNtHkV3f0mcdP8Bdb5xAyO82fdIXZLZjyt6OsIbmS5B/s
	WmDWFoJQXf3yYgfPs0IVTt4EhvF5uO69+o+WdvmaLU20a1Pozt3xuQT1j6+y5l6cqPW8SDMd5K/
	eTzOxtm8kKULVOyLJ0S1rzD1vb7wgEiD7qsRKMUH0bDslpDnLuiZIIPI8kBhzJqhiNEnz/+mJ+C
	3RRazVgFHu4SwPMdMmtFrdxMmhNLj4sFW+Oc8Ry+O9SUXwTAtGl+WTNMt8bSlz/HBn3nSrPOBGF
	hIV+beb8nu+18n676PabSLSBq2xSGWKXtHOnXPcaEHYv2VxWRa8u7V6U/2zv0fMCkgu49ffPUwR
	PKvG+ZD/ErsEx
X-Received: by 2002:a05:6a21:608a:b0:424:fe1e:ecff with SMTP id adf61e73a8af0-4306be78e66mr8332113637.12.1798166590729;
        Thu, 24 Dec 2026 18:43:10 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm1162177a12.26.2026.12.24.18.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:43:10 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH 2/2] apparmor: don't check setfcap when creating a user namespace
Date: Fri, 25 Dec 2026 08:12:54 +0530
Message-ID: <20261225024254.88465-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225024254.88465-1-danishkhateeb03@gmail.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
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

Commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for
mapping uid 0") also breaks AppArmor profiles that allow userns and
sys_admin, but not setfcap.

One of them is glycin.bwrap, which AppArmor ships for the bubblewrap
sandbox that GTK loads images in.  bwrap can't map uid 0 in its second
user namespace anymore, so loading an image fails, and nothing is logged
because the check isn't audited.

Skip it.  Profiles still control the creation of user namespaces with
userns rules.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Found while fixing the SELinux side, I haven't seen a report for AppArmor.
    
    Tested in a VM by loading an SVG with glycin 2.2.6 under the unmodified
    glycin.bwrap profile from AppArmor 5.0.2: it failed 3 out of 3 times
    before and works 3 out of 3 times after. I used bubblewrap 0.11.2 for
    this, because the profile doesn't allow 0.13.1 to create /proc, with or
    without this patch.
    
    An LLM was used to help with this patch.

 security/apparmor/lsm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5dab791b1a2..0162c66d7986 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -202,6 +202,10 @@ static int apparmor_capable(const struct cred *cred, struct user_namespace *ns,
 	struct aa_label *label;
 	int error = 0;
 
+	/* Profiles that allow creating user namespaces may lack setfcap. */
+	if (opts & CAP_OPT_USERNS_CREATE)
+		return 0;
+
 	label = aa_get_newest_cred_label(cred);
 	if (!unconfined(label))
 		error = aa_capable(cred, label, cap, opts);
-- 
2.98.0

