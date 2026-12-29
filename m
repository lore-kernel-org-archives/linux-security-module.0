Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561982;
	b=jsb0z4/GhN99cRZS+nizUSsNs6MGBoDwxBX6ZpuvbLX2inH+7JTZiKIL3+S7db+QkD3N
	 9jB1uwKfcnFO2tw37aIKELTpFwBJGHyy/7uyVjgku8kGZZiDg7lIOhBvjhZq2mWFstz08
	 myBGBhLlYxnhmE2I7uSNt+wOsUntWoErw940KiyYREbImTayG78FSjw5DwKshBJn+Ss4I
	 TMnwWiq+y/HL725yq40bKl2+c8Q+Nh0NWlkqIE3gbYU3EBAQilYFo4OzDG8tgXyADwvgU
	 WwaOVes8QpHNaJAWkTd9mNKjxc7Ya7A2e91kmTcEPriPPDyVQRHb7FCdLu06BtyD8uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P6/x9feDHcNoOecChdNstDJctp7D+5oW7nQNIm0qtOU=;
	b=Ne7Ajv8/v1PJsbfYz26NSqRHB8F54by9rpg8c9p3+o7VhWOrcQ0K1EDT9UAmsfU7EzZw
	 vsPkKdQdWz8UbLSzJbSQuNRS29HKFjECWo4eMUflk+k42IA5Xo+OQP42Ajp8wQIFShmUm
	 J9enBNi+QoLt4uLpZGiValXyqb3cI6r7YJ/EuR7cSeDrMcO+PKCzTerAFgTZAlPPJBSkL
	 5u4c9OgHQym6gu7mmG7gP+fwSam5HTQXEYvo+mKGq764M1925n9wQYssR0SgiMlUmKttA
	 jsqLzQ0OndofUOdsSCLbsMNJFXeSN69DJwhSRcxhhlAT5rhrMCjqNLwpJN2elWmSdIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDZZGg1f;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E453606A335
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 16:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E453606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDZZGg1f
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso4399113a12.2
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 08:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561981; x=1799166781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6/x9feDHcNoOecChdNstDJctp7D+5oW7nQNIm0qtOU=;
        b=aDZZGg1fWZGO+zzeS+iGmtog6CJ374VDKmlFatrlIwpwfqF6lz5zazwgLOFXPcITEW
         Dg3r8NipQaME758RgiIYPSvGuGc/hkhL13FgmXLX2fx6560+9Lz/iebZK2xnaVT4mKbe
         GPa/1Yz3zkvYRo2oMnnzIraOP0xKZ540Whql42Wb7e2RPBTSdhNwx746K8cRznuyX5aq
         VAHWIzHFzopEFsQL+IQeZe2jQ+X+RUJ9qTWUqRqjQe0F+RJzm/tP+FZR8dupHdll9Mo8
         Di+hb/OUZBvt3g03UsdTBBolDGA/I79pKj6/nRIvvZYD6FDiCxm+mwLSKKrcfY5FwpMY
         50og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561981; x=1799166781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6/x9feDHcNoOecChdNstDJctp7D+5oW7nQNIm0qtOU=;
        b=Sbcchc542gN7gbP8TKHKVB4fP/BO/Zc6VJnH1WKA8hjSQUUl5jwhdaHwnLMRUQ4z59
         aVWICGes1h0eLc7fwfJeu6O7JXQebUKbXLmmKgEJEsPM5RVx/4msFmJsfOXaB3pcCo5p
         OFDSTYh2gaJUznV7ar+raT9wXgCLfBIy1cp9c+DmzZ3RfsGdRK/CyzxxI/wH041XPqKw
         LOchSelCGWljsPiJJW/JNlXsUG593Jh+yp7Fo9l5WUapMdguwrfSeLh3IhOiTuDjI1ps
         Jzab0siZ6jHqIBTzsUgv/pYSpsfj+vICN6inDX0NsXzcWTGysVr9ervJv+c73+zeKdsT
         zfow==
X-Forwarded-Encrypted: i=1; AL+hErFShXbudd4SlXJFuEHvx43AYZ8iG2EvyokGf158oaONu1vJQrrmHRdxuOwQXfv3zV6brl0O4UjVmWHdIE4fXTaEJ6oPm6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4VjyJovSZKooynBMzNS8IaOutYbeOFKXQ1fJfyxSKgSppNMrc
	NOn0KjtlD0Ng8yGv5PmRqq72X0RSPDYTdgWNDmgIpBnxQT+VmqRby9RA
X-Gm-Gg: AZFdTZcgNuTVX4a3MgNdq/7+sZwa8wAGZTK1riRUSHyVgfKJwhKhDDMODQgdfBfIb+2
	/+Om25wWWxSug2qqKsQhzOdE8A/gC7oo/6Ps3Obc/B7J51SWRDVvMOuzi/AkRH6NwPbZd2L10Wd
	HjCqElO29kzEPNBQYDrsexjcs2J4OgWuaohbWWn6dZEZegd2CLGZagD5vNvI4GJNiq9v4iOxSSA
	8xNvg1mqlyl9qU3Gul8r/NMRjEOELQ0vicwoTDRlxknxJHPUgqgerbMMFZxk3eXGag7nW77iJp+
	VZGPzvBPtLouiBW3MEgrXgRKm38tWYXbajCuqYk9IgKwRpnAROliGE/aRc+SoIFY+jIMa8+BqQn
	V9WNH8cDXLX8WgjJslpNyLULQX3bZ1MuxJPWS8ioJcNPZ1H9dqeeH/o98kBwzi6JOUQPGOcmMEl
	kJEEP1hlc9+TypV1+HKyEkYBa8CLhHWI0v254MPKsT2/VUF6qMA/FcJEyV6p6h0jh+v8vM/9q1p
	8aSGcSEastHxoW9flhrPr8kELWZKVlTr030Sf7dA18dhqHD7niw7CFIhqkTF61SVQCpCCgjMEhq
	N5BKDdP08qroisi/w4fFQb7t36/W73vEP6gZN0A+SjU8GFla+boae3FXxj7oDP4gcgi0Hgk881d
	N6uaKoWmC6wkxYpMOEeVO4u7RHE8dPwFCWs9vNWHHm95ItgdSJOOGv70emstXJhHcVeiTv/bX4k
	c=
X-Received: by 2002:a17:90b:1d02:b0:3bb:a373:d9a0 with SMTP id 98e67ed59e1d1-3bbbb48d168mr17532449a91.27.1798561980561;
        Tue, 29 Dec 2026 08:33:00 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:00 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 06/14] nfsd: Enforce labels on all exports with a default_label parameter
Date: Wed, 30 Dec 2026 02:32:14 +1000
Message-ID: <20261229163222.2650404-7-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

A request without a label acts as nfsd's own LSM subject, which is
unconfined with SELinux. Any client can avoid MAC by leaving the label
out.

Add a default_label module parameter. When set, requests without a label
act as that subject, on every export and for every security flavor and
NFS version.

nfsd fails to load if the label is unknown, if it is nfsd's own subject
or if SELinux is not in use, rather than serve with labels unenforced.
SELinux resolves every label to nfsd's own subject until its policy is
loaded, so an nfsd built into the kernel does not start with a
default_label.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         | 11 ++++
 fs/nfsd/auth.c                                | 62 ++++++++++++++++++-
 fs/nfsd/auth.h                                |  1 +
 fs/nfsd/nfsctl.c                              |  3 +
 4 files changed, 74 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 4f2654f8facc..d8ceb665acdb 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4417,6 +4417,17 @@ Kernel parameters
 			driver. A non-zero value sets the minimum interval
 			in seconds between layoutstats transmissions.
 
+	nfsd.default_label=
+			[NFS] Enforce labels on all exports: requests whose
+			client asserts no RPCSEC_GSSv3 label act as this
+			LSM subject, rather than as the kernel's own, on
+			every export and for every flavor and NFS version.
+			If the LSM does not recognize it, or it is the
+			kernel's own, nfsd does not load. nfsd has to be a
+			module, loaded after the LSM's policy.
+			Format: <string>, an LSM context, such as
+			system_u:system_r:nfsd_unlabeled_t:s0 for SELinux
+
 	nfsd.inter_copy_offload_enable=
 			[NFSv4.2] When set to 1, the server will support
 			server-to-server copies for which this server is
diff --git a/fs/nfsd/auth.c b/fs/nfsd/auth.c
index 74f876a32774..b61c2de206e5 100644
--- a/fs/nfsd/auth.c
+++ b/fs/nfsd/auth.c
@@ -2,6 +2,8 @@
 /* Copyright (C) 1995, 1996 Olaf Kirch <okir@monad.swb.de> */
 
 #include <linux/sched.h>
+#include <linux/sched/task.h>
+#include <linux/moduleparam.h>
 #include <linux/security.h>
 #include "nfsd.h"
 #include "export.h"
@@ -10,6 +12,58 @@
 /* Smack exempts kernel threads, and AppArmor cannot change their subject */
 static bool nfsd_lsm_enforces __ro_after_init;
 
+/* The LSM subject of requests without a label, on every export and NFS version */
+static char nfsd_default_label[256];
+module_param_string(default_label, nfsd_default_label,
+		    sizeof(nfsd_default_label), 0444);
+MODULE_PARM_DESC(default_label,
+		 "Enforce labels on all exports: the LSM subject (e.g. SELinux context) requests without an RPCSEC_GSSv3 label assertion act as");
+static u32 nfsd_default_secid;
+
+/**
+ * nfsd_label_init - resolve the default_label module parameter
+ *
+ * nfsd does not load with a default_label the LSM does not recognize,
+ * or cannot enforce, rather than serve with labels unenforced, nor with
+ * its own subject, which it would refuse every request for. Before a
+ * policy is loaded, SELinux takes any label for that one.
+ *
+ * Return: 0, or a negative errno.
+ */
+int __init nfsd_label_init(void)
+{
+	const struct cred *own;
+	u32 own_secid;
+	int err;
+
+	if (!nfsd_default_label[0])
+		return 0;
+	if (nfsd_lsm_enforces)
+		err = security_secctx_to_secid(nfsd_default_label,
+					       strlen(nfsd_default_label),
+					       &nfsd_default_secid);
+	else
+		err = -EOPNOTSUPP;
+	if (err) {
+		pr_err("nfsd: default_label \"%s\" is not an LSM subject (%d), so labels cannot be enforced: not loading\n",
+		       nfsd_default_label, err);
+		return err;
+	}
+	own = prepare_kernel_cred(&init_task);
+	if (!own)
+		return -ENOMEM;
+	security_cred_getsecid(own, &own_secid);
+	put_cred(own);
+	if (nfsd_default_secid == own_secid) {
+		pr_err("nfsd: default_label \"%s\" is nfsd's own LSM subject, or no LSM policy is loaded yet: not loading\n",
+		       nfsd_default_label);
+		return -EINVAL;
+	}
+	pr_info("nfsd: labels enforced on all exports: requests without an RPCSEC_GSSv3 label assertion act as %s\n",
+		nfsd_default_label);
+	return 0;
+}
+
 int nfsexp_flags(struct svc_cred *cred, struct svc_export *exp)
 {
 	struct exp_flavor_info *f;
@@ -103,6 +157,7 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp)
 	struct group_info *rqgi;
 	struct group_info *gi;
 	struct cred *new;
+	u32 secid;
 	int i;
 	int flags = nfsexp_flags(cred, exp);
 
@@ -160,9 +215,10 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp)
 		new->cap_effective = cap_raise_nfsd_set(new->cap_effective,
 							new->cap_permitted);
 
-	/* Act as the asserted subject; the LSM decides whether nfsd may */
-	if (cred->cr_label_secid) {
-		int err = nfsd_act_as(new, cred->cr_label_secid);
+	/* Act as the asserted or default subject; the LSM decides whether nfsd may */
+	secid = cred->cr_label_secid ?: nfsd_default_secid;
+	if (secid) {
+		int err = nfsd_act_as(new, secid);
 
 		if (err) {
 			abort_creds(new);
diff --git a/fs/nfsd/auth.h b/fs/nfsd/auth.h
index 4f6291e1e555..344f047793c6 100644
--- a/fs/nfsd/auth.h
+++ b/fs/nfsd/auth.h
@@ -20,6 +20,7 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_export *exp);
 void nfsd_reset_creds(void);
 void nfsd_lsm_init(void);
 bool nfsd_labels_in_use(void);
+int nfsd_label_init(void);
 
 struct user_namespace *nfsd_user_namespace(const struct svc_rqst *rqstp);
 
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index 7765400ad394..c7bf0cf81185 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -3149,6 +3149,9 @@ static int __init init_nfsd(void)
 	int retval;
 
 	nfsd_lsm_init();
+	retval = nfsd_label_init();
+	if (retval)
+		return retval;
 	retval = nfsd4_init_slabs();
 	if (retval)
 		return retval;
-- 
2.56.0

