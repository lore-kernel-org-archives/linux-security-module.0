Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024974;
	b=ba8zbOZ9QPwfld144PAn4PHFZTwXA7Ui5viJTeF04btMsmNMfItVm4F4CLAVTF84szOZ
	 vdx8uA1i2+mAFYv6SQO+J35LMqBNVQUrVc/QU3giu2aDmupn7i2VbvIJQQIEpQqu0acpz
	 fRdrKvMYqatv9K2ycec/xg9Ls6foD0qQDJfOCrXbNNKf08U9BlUc8sIGjclp0YbKUv35a
	 r8VjvPId27L6qkd10GOxcK5TQHcYhyNRxgkAXP1/4GtqhHwbYxaB7/iwrosqwWlq5bv+C
	 udzC/LilFYKxs+l/QsVnuFoLetgipovgs7+v85Z8ZPCPgWZS+F84cV3G0EgMCALF1yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024974;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=w9sQogtl9vHaYS0cMLn2kmXFQpS543Xqpjf9OkRMElg=;
	b=oc9FOILomvcssHqvwq1DYfPJrNTb2REOPPIZa0qZExU9azYmojUGuhLqBWxsIxL/cuOB
	 5rzz+rIXNWkM0pxmH2CspcMmSlGCb45+I+X6wymYwg2E4x2+Cog6m8XB7v6Okq9rDY8ou
	 1sPyV4noiB+P6jKwOufLLRTLfg5IGZ8poXAPjK8nuaBkfYInuh/F8RXHkzsyfoBe78p5o
	 C/KdEriCONA/LXmqAUK7rUVsq+apRtyWtmAw3O0xtSIKdJ/Du4HteU2cV71pwu5UDDfQJ
	 HO6qzbNUbz/Spl56YMpGCbNyhRikmkO6/5MKGuawOfVmCsFsyaZd0jeZwMtn32DQJRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="bmvDk/Tx";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DFE606A31C;
	Mon, 30 Nov 2026 07:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DFE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bmvDk/Tx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=w9
	sQogtl9vHaYS0cMLn2kmXFQpS543Xqpjf9OkRMElg=; b=bmvDk/TxA+r/RgjuMz
	FANDCRdj8iR4RAdi2Ptu/vK0HIXkMERpP5k1POIG1eWsm+6tz/gZheSWwL3XNkev
	jGODJ8mG9RpYkItCPv0eJWXW9ErzAdtwzz/H6d3DCxLUzCw9vsTYlz+sI4isl3eL
	eYjkLaQ2YVtP+zG/z+3thNaEE=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAnyRddKg1rZ6j1IQ--.28115S2;
	Mon, 30 Nov 2026 15:48:45 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: casey@schaufler-ca.com
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] smack: mediate file attribute syscalls
Date: Mon, 30 Nov 2026 07:48:45 +0000
Message-Id: <20261130074845.2537541-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <9cd7e2c5-22a0-45fc-ad41-56bac8bcbbeb@schaufler-ca.com>
References: <20261128082823.3074924-1-shawnq1@163.com> <9cd7e2c5-22a0-45fc-ad41-56bac8bcbbeb@schaufler-ca.com>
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
X-CM-TRANSID:PSgvCgAnyRddKg1rZ6j1IQ--.28115S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxur4ftr1fZr18AF4DXry5Jwb_yoWrXFy3pF
	90gasxKwn5JFW7Gr93KF17Z3ZY9F4xWrWUXF9F9F1xZ3WDJw1xKFyjv34jyF13Grn7uws0
	qF4j9rnrWFn8A37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2T5dUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R6-zWsNKl5hWAAA32

Hello,

Thanks for the review. I added kernel-doc comments to both new hook
functions, including their parameters and return value.

Smack lacks the inode_file_getattr and inode_file_setattr hooks. As a
result, file_getattr() and file_setattr() could bypass Smack's existing
read and write checks. The patch implements both hooks with the same access
checks as the existing getattr and setattr hooks.

The reproducer runs as uid 1000 without capabilities and changes its Smack
label to Subject. A stat() on /mnt/secret is denied, but file_getattr() on
the same file succeeds. Subject can read the Control label but cannot write
it. Yet file_setattr() clears flags on /mnt/control. Ordinary
open() checks continue to be enforced. With the patch, denied calls return
-EACCES, while permitted operations on /mnt/public still succeed.

Tested source:  v7.3-23903-g7cd8495c0f162
compiler:       gcc (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0

The CONFIG_SECURITY_SMACK-enabled smack_lsm.o build completed with
KCFLAGS=-Wframe-larger-than=1280. The kernel-doc check for both callbacks
completed without warnings. The behavioral reproducer and console output
are unchanged from v1:
https://gist.github.com/shaos26/fbf8b7f663ee82593d7d41623aa2e2c4

Fixes: defdd02d783c ("lsm: introduce new hooks for setting/getting inode fsxattr")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Add kernel-doc comments for both new Smack hooks.

 security/smack/smack_lsm.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
index 3a4a33568297b..493d66f83e96a 100644
--- a/security/smack/smack_lsm.c
+++ b/security/smack/smack_lsm.c
@@ -1311,6 +1311,48 @@ static int smack_inode_getattr(const struct path *path)
 	return rc;
 }
 
+/**
+ * smack_inode_file_getattr - Smack check for retrieving file attributes
+ * @dentry: file to retrieve filesystem attributes from
+ * @fa: attributes to get
+ *
+ * Returns 0 if access is permitted, an error code otherwise.
+ */
+static int smack_inode_file_getattr(struct dentry *dentry,
+				    struct file_kattr *fa)
+{
+	struct smk_audit_info ad;
+	struct inode *inode = d_backing_inode(dentry);
+	int rc;
+
+	smk_ad_init(&ad, __func__, LSM_AUDIT_DATA_DENTRY);
+	smk_ad_setfield_u_fs_path_dentry(&ad, dentry);
+	rc = smk_curacc(smk_of_inode(inode), MAY_READ, &ad);
+	rc = smk_bu_inode(inode, MAY_READ, rc);
+	return rc;
+}
+
+/**
+ * smack_inode_file_setattr - Smack check for setting file attributes
+ * @dentry: file to set filesystem attributes on
+ * @fa: attributes to set
+ *
+ * Returns 0 if access is permitted, an error code otherwise.
+ */
+static int smack_inode_file_setattr(struct dentry *dentry,
+				    struct file_kattr *fa)
+{
+	struct smk_audit_info ad;
+	struct inode *inode = d_backing_inode(dentry);
+	int rc;
+
+	smk_ad_init(&ad, __func__, LSM_AUDIT_DATA_DENTRY);
+	smk_ad_setfield_u_fs_path_dentry(&ad, dentry);
+	rc = smk_curacc(smk_of_inode(inode), MAY_WRITE, &ad);
+	rc = smk_bu_inode(inode, MAY_WRITE, rc);
+	return rc;
+}
+
 /**
  * smack_inode_xattr_skipcap - Skip the xattr capability checks?
  * @name: name of the xattr
@@ -5185,6 +5227,8 @@ static struct security_hook_list smack_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(inode_permission, smack_inode_permission),
 	LSM_HOOK_INIT(inode_setattr, smack_inode_setattr),
 	LSM_HOOK_INIT(inode_getattr, smack_inode_getattr),
+	LSM_HOOK_INIT(inode_file_getattr, smack_inode_file_getattr),
+	LSM_HOOK_INIT(inode_file_setattr, smack_inode_file_setattr),
 	LSM_HOOK_INIT(inode_xattr_skipcap, smack_inode_xattr_skipcap),
 	LSM_HOOK_INIT(inode_setxattr, smack_inode_setxattr),
 	LSM_HOOK_INIT(inode_post_setxattr, smack_inode_post_setxattr),
-- 
2.34.1

