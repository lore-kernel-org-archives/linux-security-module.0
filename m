Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816468;
	b=QfOHHNDp/zLThU7dyNkfJG03K26+FZFWjFaTZ7or0TcJJcniBqtdXhBRbELd4MCszNk+
	 du1hSGrNUj0SvqTl9UkT7jX3CtDW4Yq4F6DBC/pyfZYPvEuKW8jOxrnTPwf+nyqZl0iOc
	 OcfKHNc8L6R7WvwqJtv6V0vGqDwdHrRoNywrWfO+p0ZmzBnoItgP6ISWD0SCkJp82C8sn
	 wycS82o7QivgWDJdJ+eDUmmzf4rvN3T7TZXmvrg1/OOpvjokE0tesTumEmjfryFBwpSfs
	 QVmVxgCd79PJ9634a0YvuBTR9/ZRGyFQkiVMMRxu7LK/r5z9kBODQ9M0w1pES80pRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816468;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sCpGPAJrG6jpN/y16L/t9KE7sZAMTKSQ/iHtP1qxdEk=;
	b=W08qcJtKIJWwSghZRmlwtOjQsgEiPXMon9mkl2gZt//N8EehUQbF1joAk8IPP9+6NZi5
	 zRRZGOvMp8K0x77+rEeUKyt9+6I+K5HEJck49IIW5MQd3pkuXpWFxLYB+Cm3N6te635h/
	 FycPg0Pcf0uZowZ5L0feHGNmyJ4Dugw+ejTJB/ONupkHbXlVxPPaSRIQq2bJyZJwnP0bD
	 OZw0d01znwktCuBGHSTdpAXnR3PK/AJGAVmsP59xsr7EoJx9rhyENxDqbU4xCpeGe7eHr
	 0/6jdK/2nVctHELr0p4IEpicJYIOQXP6c0bfZVxWOt3E4EUC4GlpQSLWFXeNNZ7CCEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Edc087Vb;
	arc=none smtp.remote-ip=117.135.210.7
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CBD606A31F
	for <linux-security-module@vger.kernel.org>; Fri,  1 Jan 2027 15:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Edc087Vb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sC
	pGPAJrG6jpN/y16L/t9KE7sZAMTKSQ/iHtP1qxdEk=; b=Edc087VbeMei3Alwju
	JczOmMQGg5KkZSzQlOa561pCFqKdTDQ1o2yiUIwljcfsFOoo7vIXZEQCctODajl6
	Rk+piwZdTO14ZVuoby8ikIjXFe63IcOk0vOM/XoLMkdYcyfLcu2r7j4AUEPgkBVs
	86UD/ctlY//L9e4daRDHdPDI0=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3dz92wjdrG8MjFg--.14059S2;
	Fri, 01 Jan 2027 23:12:54 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>
Cc: apparmor@lists.linux.dev,
	linux-security-module@vger.kernel.org
Subject: [PATCH] apparmor: revalidate namespace linkage before removal
Date: Fri,  1 Jan 2027 23:12:54 +0800
Message-Id: <20270101151254.3493085-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3dz92wjdrG8MjFg--.14059S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF1kKr1Dtw48tFy5Xw1kKrg_yoW5Ar1xpF
	WSyrs8KF4DJFnrZrsrCFnrCayS9a4Ygay5J3s3u3WfAF15WFnrZr1IqF45CrWrur1DAFWq
	qa13Wa1ruryUGaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UMyIUUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlhZ2-Ws3wnaTiQAA35

When removing a policy namespace (":" followed by a namespace name),
aa_remove_profiles() looks up ns with aa_lookupn_ns() outside
ns->parent->lock, then acquires ns->parent->lock and calls
__aa_bump_ns_revision(ns) and __aa_remove_ns(ns) without checking that
ns is still linked in ns->parent->sub_ns.

A concurrent namespace removal (two writes to
/sys/kernel/security/apparmor/.remove on separate file descriptors, a
.remove write racing with rmdir in ns_rmdir_op(), or removal of an
ancestor namespace) can unlink and destroy ns before the second remover
acquires ns->parent->lock.  Calling __aa_remove_ns(ns) a second time
then invokes list_del_rcu(&ns->base.list) on an already-unlinked entry
whose prev pointer is LIST_POISON2.  Without CONFIG_DEBUG_LIST
(including with CONFIG_LIST_HARDENED), dereferencing LIST_POISON2 causes
a kernel fault.  With CONFIG_DEBUG_LIST, __list_del_entry() warns and
skips the unlink, allowing __aa_remove_ns() to drop the list reference a
second time and causing a refcount underflow or premature free and
use-after-free while another holder such as an open apparmorfs file
still references ns.

Revalidate under ns->parent->lock (with rcu_read_lock() held for
__aa_find_ns()) that __aa_find_ns(&ns->parent->sub_ns, ns->base.name)
== ns, which also handles a same-name namespace being recreated.  If ns
is no longer linked, drop the RCU and parent locks, release the lookup
reference, and return -ENOENT via the existing fail audit path.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research. Verified on mainline
v7.4-2202-g4282ca8931bb in QEMU.

Fixes: 999b4f0aa231 ("AppArmor: Fix locking from removal of profile namespace")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 security/apparmor/policy.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/security/apparmor/policy.c b/security/apparmor/policy.c
index 5ec5e8857fc6..513e7dd1c9df 100644
--- a/security/apparmor/policy.c
+++ b/security/apparmor/policy.c
@@ -1527,6 +1527,20 @@ ssize_t aa_remove_profiles(struct aa_ns *policy_ns, struct aa_label *subj,
 	if (!name) {
 		/* remove namespace - can only happen if fqname[0] == ':' */
 		mutex_lock_nested(&ns->parent->lock, ns->parent->level);
+		/*
+		 * Revalidate under parent->lock: a concurrent removal (or
+		 * removal of an ancestor) may have already unlinked ns.
+		 */
+		rcu_read_lock();
+		if (__aa_find_ns(&ns->parent->sub_ns, ns->base.name) != ns) {
+			rcu_read_unlock();
+			mutex_unlock(&ns->parent->lock);
+			info = "namespace does not exist";
+			error = -ENOENT;
+			aa_put_ns(ns);
+			goto fail;
+		}
+		rcu_read_unlock();
 		__aa_bump_ns_revision(ns);
 		__aa_remove_ns(ns);
 		mutex_unlock(&ns->parent->lock);
-- 
2.43.0

