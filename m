Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561972;
	b=uSxfzYMGbjrGVTVg8fv73s8m/mNFVeccqs+HfsAHxO8Tqnt0IgnToxCdnrygm2/WvEj3
	 jI/ofE6xE5YZkyrMQ+uD9sZQGmGe8W62VQLbP9lm2ARY7tQsX1aeILr3Ibs9svzigcazd
	 uNIxRTshJspuRifObA3uCCh/aykSf+lK61MILQXIdOpsBmxGsgIRerhxIbC3kVx5sMc4P
	 /doQ+Ksi0Om9782UgCIhfmI7/70QunfZ56pJZLqAfeb0MQOU56IO+kiWi/NHp3LQ706De
	 qWx0sFamdgjyBTEj0emUwzktu1C2HqRwy+yXz+XE/ZSUwkurg0WPIynD4nBVGEnW2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FUcBXlfKUP2vYs5Cq0eY2tCLTopmK8uxDWHzQqSdOMc=;
	b=d1FHhvGd2LERU2lacyUWBk3DkrQ18ei4tqOeIMKwKZoLMs8+ieeKsNSsiBNl53Wn7xuW
	 2C3tsU12c8jFYojZytmI7eIsRCpWhjk1Kt/YTQwVCWhOk+v0ftrHJlZGApKAAjidLWLge
	 ScQHGuGsPSSOyhDCyqGhjCTHLla7vCEBKoOADkbXNgx5+G8KPVRoOrfJ8T3z6oZGHhph1
	 QS1hWPQ4f6KSWf+AZUjnRqaI1HAmhxryp0Xu/lzDL1/0yYmJoDZ11YoAbVPqGu1HiMpYI
	 L2EoIy8vZppEO+Sna3Ml5agmaq49TVUqPBgOjzJvQhHgbJ3n2e2hJOfIwYPfDL1UpsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiIIEhTm;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8343606A335
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 16:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8343606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiIIEhTm
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so2974310a91.3
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 08:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561971; x=1799166771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUcBXlfKUP2vYs5Cq0eY2tCLTopmK8uxDWHzQqSdOMc=;
        b=OiIIEhTm2MzS+5xOFSfP91tytmosVgwF/iQn5YIwX3RGJizK3wySf43MJr3jRR85Q0
         sPIhYnGPg9h7wIAkYL0jOL0XS38scYfvaswSWywTM72J0rJ2F5f+oldLJ/YxyaH/VRA7
         tc5im9d2nNVkKkQGvQJsXrObBvAXwKFGIqSx+I4CcVnaHgtIR+o6uFO2BoBtV9AQiTUz
         1G92WYieAN+R4sH6jW/U3o6qCKF2vOcGFJJy28TaZFPK1CZ3531Ohhen4ejT0h/+CpqO
         /plrJYmNiL65cngSLACSZ+TAaXz6ZDAKDtRqq7g8Lp9+r/f0Hi8pI/RtC7GzpeCWyeiW
         BaOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561971; x=1799166771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUcBXlfKUP2vYs5Cq0eY2tCLTopmK8uxDWHzQqSdOMc=;
        b=1nNsjM43jMrPU5RBcIJKHcII3RzpgwOmNN9wwMKLffjzqIAWEKciMKrIwue0xnpLIJ
         F1RnMveNP5u/xHjyF8ZMg52yvSwgw7C3GwVRKoXPrgPHpfvfpNivHqu+NR/7E4Zg3LDc
         Gja5qlAQBFkg8SUO6KBJLxiYjhkiVC2gZYBmx956zGdf/WsLAlJbXUfxOeFoiT4L81gL
         vThT4hvEhoQ+7svmcyMuNbZMw1GXZTlgLzzetMzhAWGsGl/FpD4so7mTKRJT+kQT09Av
         oKdx40rbrR7nLEwds5xe9w8GylXP4WJ0eowvz7wZ+B5/8KAKOL5Ttu6ZixqYVXfwHaBv
         VvEw==
X-Forwarded-Encrypted: i=1; AL+hErG6zlmbdJFl6VU72UtZBI5bqLbSaQUoIqQXFtLPvSRHDhxGXAY5jR2MvGbwbSf+laWOeJYd/rtNhxyV1LB/8NE6U+aUiPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsn6LRpzCSEulTJEU0KbTPUdkcPZa5rqKjoA26K/0xBXc2BR7F
	UnQDRtIrLw0R0EJZOBzEUieI7zvh6Y/89W1AhrPl/NANgUz3YT4uetGC
X-Gm-Gg: AZFdTZdQWgIhEQzSRu2VzpoFxcwWTZVL+aUe6DmCdJ7SixFr+Efm/782/zzauE1di6V
	4pjcNe8SZrfDFJEn5Lpasf+LV7jIHnev8oz5UBnEEZ5Fchs/hz0yy1hul1BGg7YEFrLQ7jyb1+f
	AKwnP1QnjZI0GCwrH1xMjMeHkxgKYwFXvGCj0qNd5EtHH5cf6FNPo4CKi5eqvAhDBpCgyICZbfM
	jxn+j3UJLxhs1W7xqXycbm2n6q3WlV2xndF4IQN2zdWKI0MbxkICsCDBmdD7CA/ocNFsbphKyjV
	fUyxP57xFMxo/mFcBsb5U4rtStgfjwiCDY0fBj81j5b+Bi5A/jJnpsilGH9fU4hLhFajfFkqYZo
	nIJqtWmEYMBtinPP2sMnsl9aFVC0UelOOzS2kg03MHNDOUg7MRmJBXg/c+VHgb1StrYmvciKuXv
	2ewDHBJOHdVy1iiFJvHAUQx+u5fypgU4CUxe0nQS/MswkjqwLuqbZC39i6G6pW/r/9ZiNv1Wgl8
	GkErIjzqzohHOufED/Q+CPVVtepCuDpqv31jDwl2KMIvG1/nUG4syv1nKdkU1N4DGrVHeT3KFGY
	LeNi0/Djb1GZUg8iR/ao0gxAYB2kSQ+gbp/QleZoAs3KywYec9bU9vfDdagXgTNp2SFM/8cXNY0
	ctUwq4WkhPD/KuQR7lsg2kHcNKpizo8WDZT3LcwbyqS/hC1GJg8j7szP29Pi8SRHBT4YDBId2cS
	s=
X-Received: by 2002:a17:90b:2f45:b0:3b0:e2a9:3466 with SMTP id 98e67ed59e1d1-3bbbb486bd3mr17591790a91.16.1798561971122;
        Tue, 29 Dec 2026 08:32:51 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:50 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 04/14] nfsd: Don't hand a request a file opened as another LSM subject
Date: Wed, 30 Dec 2026 02:32:12 +1000
Message-ID: <20261229163222.2650404-5-ronniesahlberg@gmail.com>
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

An nfs4_file's open files (fi_fds[]) are shared by everyone who opens the
inode. If they were opened as another LSM subject, the LSM sees the
request use that subject's file; for SELinux this is a fd use check,
which can fail with NFS4ERR_ACCESS.

In nfs4_check_file(), get a file from the file cache instead if the
nfs4_file's was opened as another subject. LOCK and LOCKU still use the
nfs4_file's, as a lock keeps a pointer to its file.

Also open the file again in OPEN if it was opened as another subject.
nfsd_permission() only checks for read and write access, so the LSM was
not asked whether this subject may open the file.

The cost is that while several subjects have a file open, I/O by all but
the first opens and closes the file for each request.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 fs/nfsd/filecache.c | 33 ++++++++++++++++++++++++++++-----
 fs/nfsd/filecache.h |  1 +
 fs/nfsd/nfs4state.c | 27 +++++++++++++++++++++++++--
 3 files changed, 54 insertions(+), 7 deletions(-)

diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index 3b974fe11697..96f5b6527904 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -96,18 +96,41 @@ static struct delayed_work		nfsd_filecache_laundrette;
 static struct rhltable			nfsd_file_rhltable
 						____cacheline_aligned_in_smp;
 
+/*
+ * A file opened as one LSM subject is not shared with another: the LSM
+ * would see the second subject use the first one's file (for SELinux, a
+ * fd use check between the two). nfsd acts as the subject a client
+ * asserts with RPCSEC_GSSv3.
+ */
 static bool
-nfsd_match_cred(const struct cred *c1, const struct cred *c2)
+nfsd_match_subject(const struct cred *c1, const struct cred *c2)
 {
 	struct lsm_prop p1 = { }, p2 = { };
-	int i;
 
-	/* The LSM would see one subject use a file another opened */
 	security_cred_getlsmprop(c1, &p1);
 	security_cred_getlsmprop(c2, &p2);
-	if (memcmp(&p1, &p2, sizeof(p1)))
-		return false;
+	return !memcmp(&p1, &p2, sizeof(p1));
+}
+
+/**
+ * nfsd_file_same_subject - may the current request use an open file
+ * @nf: the file
+ *
+ * Return: true if @nf was opened as the LSM subject the current request
+ * acts as, so it may use @nf as its own.
+ */
+bool nfsd_file_same_subject(const struct nfsd_file *nf)
+{
+	return nfsd_match_subject(nf->nf_cred, current_cred());
+}
 
+static bool
+nfsd_match_cred(const struct cred *c1, const struct cred *c2)
+{
+	int i;
+
+	if (!nfsd_match_subject(c1, c2))
+		return false;
 	if (!uid_eq(c1->fsuid, c2->fsuid))
 		return false;
 	if (!gid_eq(c1->fsgid, c2->fsgid))
diff --git a/fs/nfsd/filecache.h b/fs/nfsd/filecache.h
index 0ad569277eba..314a3cc9a5b0 100644
--- a/fs/nfsd/filecache.h
+++ b/fs/nfsd/filecache.h
@@ -72,6 +72,7 @@ void nfsd_file_cache_shutdown_net(struct net *net);
 void nfsd_file_put(struct nfsd_file *nf);
 struct net *nfsd_file_put_local(struct nfsd_file __rcu **nf);
 struct nfsd_file *nfsd_file_get(struct nfsd_file *nf);
+bool nfsd_file_same_subject(const struct nfsd_file *nf);
 struct file *nfsd_file_file(struct nfsd_file *nf);
 void nfsd_file_close_inode_sync(struct inode *inode);
 void nfsd_file_close_export(struct net *net, const struct path *path);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 2c81d0200655..e4e759ea3879 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -7024,7 +7024,8 @@ static __be32 nfs4_get_vfs_file(struct svc_rqst *rqstp, struct nfs4_file *fp,
 	set_deny(open->op_share_deny, stp);
 	fp->fi_share_deny |= (open->op_share_deny & NFS4_SHARE_DENY_BOTH);
 
-	if (!fp->fi_fds[oflag]) {
+	/* Another LSM subject's open does not show that this one may open it */
+	if (!fp->fi_fds[oflag] || !nfsd_file_same_subject(fp->fi_fds[oflag])) {
 		spin_unlock(&fp->fi_lock);
 
 		status = nfsd_file_acquire_opened(rqstp, cur_fh, access,
@@ -7064,12 +7065,29 @@ nfs4_upgrade_open(struct svc_rqst *rqstp, struct nfs4_file *fp,
 		struct svc_fh *cur_fh, struct nfs4_ol_stateid *stp,
 		struct nfsd4_open *open)
 {
-	__be32 status;
+	int oflag = nfs4_access_to_omode(open->op_share_access);
 	unsigned char old_deny_bmap = stp->st_deny_bmap;
+	struct nfsd_file *nf = NULL;
+	bool same_subject;
+	__be32 status;
 
 	if (!test_access(open->op_share_access, stp))
 		return nfs4_get_vfs_file(rqstp, fp, cur_fh, stp, open, false);
 
+	/* Another LSM subject's open does not show that this one may open it */
+	spin_lock(&fp->fi_lock);
+	same_subject = !fp->fi_fds[oflag] ||
+		       nfsd_file_same_subject(fp->fi_fds[oflag]);
+	spin_unlock(&fp->fi_lock);
+	if (!same_subject) {
+		status = nfsd_file_acquire(rqstp, cur_fh,
+				nfs4_access_to_access(open->op_share_access),
+				&nf);
+		if (status != nfs_ok)
+			return status;
+		nfsd_file_put(nf);
+	}
+
 	/* test and set deny mode */
 	spin_lock(&fp->fi_lock);
 	status = nfs4_file_check_deny(fp, open->op_share_deny);
@@ -8784,6 +8802,11 @@ nfs4_check_file(struct svc_rqst *rqstp, struct svc_fh *fhp, struct nfs4_stid *s,
 	__be32 status;
 
 	nf = nfs4_find_file(s, flags);
+	if (nf && !nfsd_file_same_subject(nf)) {
+		/* Opened by another LSM subject: use one of our own from the file cache */
+		nfsd_file_put(nf);
+		nf = NULL;
+	}
 	if (nf) {
 		status = nfsd_permission(&rqstp->rq_cred,
 					 fhp->fh_export, fhp->fh_dentry,
-- 
2.56.0

