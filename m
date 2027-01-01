Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818162;
	b=A2pa1QlWDRuywv3aZwcwDJMLpXCN01CaCxyuLw21k0WknGvlXQ8RlmOxesVi0s97LXXG
	 SbNM1hd6PFz2ui258XAMP/7QBP4UiiZ9eikTMY8cG6mRoaTlTLZJzyNuzvJCUm+1oSJPz
	 HZhDBRuho5JmOSAGVxTbdS9pveC0psEBmva2/pXhYywTWibp74toh1l+4QxGBMsqaD/nX
	 z2mItvsXVpmZptAUgZCVG13CxnSN1+LziJ5ewr1jp/4jxcPChK/Yws5PX4WMmFhtkh7OY
	 M1vsGYRxJ4upIim+dYmKPPC8Q4DDsSXTgNODYsWBCK4exMDpripZaXdJXNxIXKKG0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818162;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Geuh/C53hZDi4AFOu6t5S5GLMIuU0NnjVFkxaRb7xeU=;
	b=PE5T/ECpGZtvc0ej8/WwIuXRedvqiy0Jnbm1niYWYpvXgf/ROEbYu4ooUSWjhS+xWzkP
	 wNPQAEqXt7RIKOPN0SjBHaYDflThmeLsPOFLSc6d7G0FjqAjk9qJtkojQQvWNiLlN8jIx
	 QhSpvUVXAXANgSWRzVHx35+LubJK2N4fyqpfjCgKjFRVrh1Fwdp0NrgdvtUdWCYspLDcq
	 jKyda0VRRLlkbwy21gagVax0f7TgXF50hSHsRIfJpnTQeq3+M7Qc9pH9dbzBBmb/7u2Iz
	 FZvUmYZS8m626HK/a+CuGXQl7+7v6guzbw3uuhJi/x6QaVmG0adEmRFs9+fZ/CXf5hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDF1606A684;
	Fri,  1 Jan 2027 15:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDF1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S6;
	Fri, 01 Jan 2027 23:42:35 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: john.johansen@canonical.com,georgia.garcia@canonical.com
Cc: paul@paul-moore.com,apparmor@lists.ubuntu.com,linux-security-module@vger.kernel.org,linux-kernel@vger.kernel.org
Subject:
 [PATCH] apparmor: avoid RCU UAF in find_attach() during policy updates
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814714.715276.2530017612498808078@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S6
X-Coremail-Antispam: 1UD129KBjvJXoW3XFWxXF43Cr43tw15uw1UGFg_yoWxCrWfpF
	WagryUK3ykua4kX3WDGay7u3ya93y5C347ZrZxGa43Z3WUKr4rAr1Utr45CF15Zr1kAanI
	vw4UC395uryUZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_XrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnI
	WIevJa73UjIFyTuYvjxUkdWFUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In aa_replace_profiles() and aa_remove_profiles(),
__aa_bump_ns_revision() runs before the namespace profile lists are
modified. find_attach() snapshots ns->revision before dropping
rcu_read_lock() to sleep in aa_xattrs_match(), then checks whether
ns->revision changed on return.

When a writer bumps ns->revision first, find_attach() can sample the new
value while visiting P1, sleep in aa_xattrs_match(), and wake up after
P2 (via P1->base.list.next) or an unpinned earlier candidate has been
replaced and freed by synchronize_rcu() in __replace_profile(). Since
ns->revision did not advance again during the sleep, find_attach() skips
the restart and continues onto freed memory. This happens even under
sequential consistency on x86-64. The restart label also leaves
candidate, candidate_len, candidate_xattrs, and conflict holding stale
values from the previous pass.

Track in-flight mutations with atomic_t attach_writers and a monotonic
atomic_long_t attach_gen on struct aa_ns (zero-initialized by kzalloc).
Writers increment attach_writers before modifying lists and advance
attach_gen before clearing attach_writers, avoiding ns->lock in the
namespace-removal path because destroy_ns() acquires it internally.
find_attach() resets its local match state and captures attach_gen at
restart, checks both fields after re-acquiring rcu_read_lock(), and
calls cond_resched() outside RCU before retrying so synchronize_rcu()
can finish. The userspace-visible ns->revision ABI is unchanged.

aa_remove_profiles() updates ns->revision under ns->parent->lock while
aa_replace_profiles() holds ns->lock; that separate lost-increment issue
is left out of this change.

Fixes: 8c62ed27a12c ("apparmor: fix aa_xattrs_match() may sleep while holding a RCU lock")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked the
writer/reader interleaving under a sequential-consistency ordering model
(before: reader proceeds after pre-loop bump and free; after: restart
triggered). Not boot-tested on a live AppArmor kernel.
diff --git a/security/apparmor/domain.c b/security/apparmor/domain.c
index af9e843..759564e 100644
--- a/security/apparmor/domain.c
+++ b/security/apparmor/domain.c
@@ -398,6 +398,7 @@ static struct aa_label *find_attach(const struct path *path,
 	int candidate_len = 0, candidate_xattrs = 0;
 	bool conflict = false;
 	struct aa_profile *profile, *candidate = NULL;
+	long attach_gen;
 
 	AA_BUG(!path);
 	AA_BUG(!name);
@@ -405,6 +406,13 @@ static struct aa_label *find_attach(const struct path *path,
 
 	rcu_read_lock();
 restart:
+	candidate_len = 0;
+	candidate_xattrs = 0;
+	conflict = false;
+	candidate = NULL;
+	attach_gen = atomic_long_read(&ns->attach_gen);
+	/* Order attach_gen snapshot before list scan; pairs with policy.c. */
+	smp_rmb();
 	list_for_each_entry_rcu(profile, head, base.list) {
 		struct aa_attachment *attach = &profile->attach;
 
@@ -440,8 +448,6 @@ restart:
 					continue;
 
 				if (attach->xattr_count) {
-					long rev = READ_ONCE(ns->revision);
-
 					if (!aa_get_profile_not0(profile))
 						goto restart;
 					rcu_read_unlock();
@@ -449,10 +455,15 @@ restart:
 							      state);
 					rcu_read_lock();
 					aa_put_profile(profile);
-					if (rev !=
-					    READ_ONCE(ns->revision))
-						/* policy changed */
+					/* Pairs with policy.c updates. */
+					smp_rmb();
+					if (atomic_read(&ns->attach_writers) ||
+					    atomic_long_read(&ns->attach_gen) != attach_gen) {
+						rcu_read_unlock();
+						cond_resched();
+						rcu_read_lock();
 						goto restart;
+					}
 					/*
 					 * Fail matching if the xattrs don't
 					 * match
diff --git a/security/apparmor/include/policy_ns.h b/security/apparmor/include/policy_ns.h
index 4f83598..5d5d482 100644
--- a/security/apparmor/include/policy_ns.h
+++ b/security/apparmor/include/policy_ns.h
@@ -68,6 +68,8 @@ struct aa_ns {
 	long uniq_id;
 	int level;
 	long revision;
+	atomic_t attach_writers;
+	atomic_long_t attach_gen;
 	wait_queue_head_t wait;
 
 	struct aa_labelset labels;
diff --git a/security/apparmor/policy.c b/security/apparmor/policy.c
index 63f7821..53ad337 100644
--- a/security/apparmor/policy.c
+++ b/security/apparmor/policy.c
@@ -1352,6 +1352,9 @@ ssize_t aa_replace_profiles(struct aa_ns *policy_ns, struct aa_label *label,
 	}
 
 	/* Done with checks that may fail - do actual replacement */
+	atomic_inc(&ns->attach_writers);
+	/* Order writer flag before mutations; pairs with find_attach(). */
+	smp_mb__after_atomic();
 	__aa_bump_ns_revision(ns);
 	if (aa_g_export_binary)
 		__aa_loaddata_update(udata, ns->revision);
@@ -1412,6 +1415,12 @@ ssize_t aa_replace_profiles(struct aa_ns *policy_ns, struct aa_label *label,
 		aa_load_ent_free(ent);
 	}
 	__aa_labelset_update_subtree(ns);
+	/* Order mutations before attach_gen; pairs with find_attach(). */
+	smp_mb__before_atomic();
+	atomic_long_inc(&ns->attach_gen);
+	/* Order attach_gen before clearing attach_writers. */
+	smp_mb__before_atomic();
+	atomic_dec(&ns->attach_writers);
 	mutex_unlock(&ns->lock);
 
 out:
@@ -1519,8 +1528,17 @@ ssize_t aa_remove_profiles(struct aa_ns *policy_ns, struct aa_label *subj,
 	if (!name) {
 		/* remove namespace - can only happen if fqname[0] == ':' */
 		mutex_lock_nested(&ns->parent->lock, ns->parent->level);
+		atomic_inc(&ns->attach_writers);
+		/* Order writer flag before teardown; pairs with find_attach(). */
+		smp_mb__after_atomic();
 		__aa_bump_ns_revision(ns);
 		__aa_remove_ns(ns);
+		/* Order teardown before attach_gen; pairs with find_attach(). */
+		smp_mb__before_atomic();
+		atomic_long_inc(&ns->attach_gen);
+		/* Order attach_gen before clearing attach_writers. */
+		smp_mb__before_atomic();
+		atomic_dec(&ns->attach_writers);
 		mutex_unlock(&ns->parent->lock);
 	} else {
 		/* remove profile */
@@ -1532,9 +1550,18 @@ ssize_t aa_remove_profiles(struct aa_ns *policy_ns, struct aa_label *subj,
 			goto fail_ns_lock;
 		}
 		name = profile->base.hname;
+		atomic_inc(&ns->attach_writers);
+		/* Order writer flag before removal; pairs with find_attach(). */
+		smp_mb__after_atomic();
 		__aa_bump_ns_revision(ns);
 		__remove_profile(profile);
 		__aa_labelset_update_subtree(ns);
+		/* Order teardown before attach_gen; pairs with find_attach(). */
+		smp_mb__before_atomic();
+		atomic_long_inc(&ns->attach_gen);
+		/* Order attach_gen before clearing attach_writers. */
+		smp_mb__before_atomic();
+		atomic_dec(&ns->attach_writers);
 		mutex_unlock(&ns->lock);
 	}
 

