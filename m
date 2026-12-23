Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027911;
	b=KbsRfhOKjQhmy5KdK+v4Rslfdr2+EBdYduQXzgAQjp1lrUTKN3aNkOwjOEJOgwOPJCo1
	 Hf6hbXLKHubbkKuV4s7HBRkqoaJCv7NhQV+QOcNDScANK2tXZWcT3mgyTwauJ+y9NJp3t
	 44uo/MNOdemiU2aTs0eYzfvp2M3ZGoS0c9SO7UCZrQ2C+ya9wXwjPdc9XaubZEsWgX7iG
	 MYZ0ldZHcNbF/C2EnJA2upJkKzIba0IAcbZCQVEYC6ptlf6wwtVV4VQA+XZhjGsFBqI5p
	 Azeo/PHJEs/s4wq32laSU1W43tJho1Dx0j+SZXVSv9PIF1tnN9mPyJ43CsqdAnNrt9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wZXvywUbzatccBFN9igBfg04uHTy2GWMN9wgdIuk9r4=;
	b=d3yBRRprf6KYMvV+NrL0bxNEF6ZaiXwcHCo6A69znG2rn7LzRlbMN6DQeHQK8z/jkTN4
	 R92TUFu+fpxuIArn/otFwX9mKnUMESNA6OLeBQCw6x0FYuGuTVhJAYuCcK6QnxQzDr4qH
	 FqdpEnMWCk7zMtyjHBtS95hqO2sqiJ8gLzAut4tdMbrGscOe9tt20IFbQlyVVQrAwikse
	 iEy61O880If5eDfZqWD4sqAUa7fd4BF+HCnboFy9A2WqzX3c6UjdtLp1FFnFuQHnL07sX
	 dSnGIUsjq3PR9Z3MOWqJjjWGD/uRYmRqcJkSKxs4PVCj0yDU9FrNf1rGbiFJyUUYY0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JNHXdOal;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413D6606A339
	for <linux-security-module@vger.kernel.org>; Wed, 23 Dec 2026 12:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413D6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JNHXdOal
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58688320465so2129462b6e.1
        for <linux-security-module@vger.kernel.org>; Wed, 23 Dec 2026 04:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798027910; x=1798632710; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wZXvywUbzatccBFN9igBfg04uHTy2GWMN9wgdIuk9r4=;
        b=JNHXdOalM9nAGoqCnZMMhMQF42ioCyRvtlhK0kF2l6EI0eF7unehu13rOwqoa7txik
         q7u2lylsBvpP2zMfqLfs1B2XHnQM0AMF76YdUymZKjk71QS9HGj5xT4QuZIu6YQRSBDY
         xiY8R1+bz/rx/zqnwR2q7pKXHXj1qiQiIyguHhqxETFICJxwqvlWEP2D6KwfPuVU3IOh
         HeMfdcoCp5tRMC66cxLIX1kz0nXoYsadZvqG7APlm/2/nyzqTTF+dl+pKgiMKW8T2W+2
         sRv7mjeziQT5cSprirZAcYi6Vd53UR3RP2Wu4+KCfUBfYY0A6Vb5hwkKv4BaVAddHjfS
         0DzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027910; x=1798632710;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wZXvywUbzatccBFN9igBfg04uHTy2GWMN9wgdIuk9r4=;
        b=TsBOplSZkmVkkRkgMfqBYB9M7mf9fAtYV9UMIHUS4bq5ABecWVzJwZiydLUlnxAPdH
         ANtTAwmP7zuLF/akzyYHGHqfbwLSI1B9smb4GFFhWBzOlmyC2UZ2OvMMFFqunWn+90Ti
         eA34Ia4+i2g0BUJ2df7Kn0USG/1Yo0W6QR3aXHGYgB1wN+dJpif1593K61vVJuJExJDx
         NC4p4SYXIUWmDLTEVA1P8/CoucHBlIydp6apElZEt6y15Kf/pqISPUgW8fs9Y8Pf0CAF
         xNZXYfAD8iBtJlHxKPNjjGciFN+rGCeEa7mZHqWtE0J2wfku5V3526JBCmuCzYCxHbyH
         OTqw==
X-Forwarded-Encrypted: i=1; AL+hErFOBctNHJhtnlKhJLUei95HhFbT/uuQqmHE4wul1ZVmb/ck2VEQ3eUakB4ub+s31bE16OAx6Qt4bCBma/b6JBU34TqVWic=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8iPARuvN/c4nQAJvnlV5u+sEU0C9GdEsSTMBL6ZlGL2JF+sYm
	M5J+3YVeuARq2Bo8kO7YVqxBpkLQn1+AAzeEWkizm57+p8OKH4VX1zl8dMxR3OSaUvoWRRiufFB
	zj7XS7aWLT9u7dHmBrISJyMR6rOGMvg==
X-Received: from iowa7.prod.google.com ([2002:a05:6602:1487:b0:9ea:d3e5:958d])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3084:b0:574:54c:4dfb with SMTP id 5614622812f47-5899d7b3ff0mr4013143b6e.15.1798027909856;
 Wed, 23 Dec 2026 04:11:49 -0800 (PST)
Date: Wed, 23 Dec 2026 12:11:47 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223121147.757194-1-zhenwenliang@google.com>
Subject: [PATCH] apparmor: refuse loads into and namespaces under a removed namespace
From: Zhenwen Liang <zhenwenliang@google.com>
To: apparmor@lists.ubuntu.com, John Johansen <john.johansen@canonical.com>, 
	linux-security-module@vger.kernel.org
Cc: Georgia Garcia <georgia.garcia@canonical.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	"=?UTF-8?q?Maxime=20B=C3=A9lair?=" <maxime.belair@canonical.com>, 
	Fabrice Derepas <fabrice.derepas@canonical.com>
Content-Type: text/plain; charset="UTF-8"

An open .load or .replace file, or an open fd on its namespaces
directory, outlives the removal of its policy namespace, but
destroy_ns() has already cleared ns->dents[]. A load through such a
file then creates its directories under a NULL parent dentry and
oopses (also for a ":ns:" profile, in aa_prepare_ns()), and a mkdir in
the old namespaces directory creates a child of the removed namespace.
Return -ENOENT when the namespace, or the parent of a new namespace,
has been removed; destroy_ns() marks this by making its unconfined
label stale.

Reproduced on next-20261218 with KASAN: after removing namespace X, a
write to an open X/.load oopsed in aafs_create() (also with a ":ns:"
profile), and mkdirat() in the old X/namespaces created a namespace;
with this patch all three fail with ENOENT.

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: b7fd2c0340ea ("apparmor: add per policy ns .load, .replace, .remove interface files")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
The AA_BUG() in ns_mkdir_op() is made NULL-tolerant because it runs
before the new check and would dereference the cleared namespaces dentry
with CONFIG_SECURITY_APPARMOR_DEBUG_ASSERTS.

This conflicts textually with "apparmor: mediate policyns namespace
creation" (posted 2026-07-24) in __aa_create_ns() and ns_mkdir_op();
the removed-parent check should stay ahead of its permission check.
"apparmor: check admin rights on the parent ns in ns mkdir/rmdir"
(posted 2026-12-13) touches the same lines of ns_mkdir_op().

 security/apparmor/apparmorfs.c        |  6 +++++-
 security/apparmor/include/policy_ns.h | 11 +++++++++++
 security/apparmor/policy.c            |  7 +++++++
 security/apparmor/policy_ns.c         |  2 ++
 4 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/apparmorfs.c b/security/apparmor/apparmorfs.c
index 3cfb2a418626..18ed9b408d57 100644
--- a/security/apparmor/apparmorfs.c
+++ b/security/apparmor/apparmorfs.c
@@ -2102,7 +2102,7 @@ static struct dentry *ns_mkdir_op(const struct mnt_idmap *idmap, struct inode *d
 		return ERR_PTR(error);
 
 	parent = get_ns_common_ref(dir->i_private);
-	AA_BUG(d_inode(ns_subns_dir(parent)) != dir);
+	AA_BUG(ns_subns_dir(parent) && d_inode(ns_subns_dir(parent)) != dir);
 
 	/* we have to unlock and then relock to get locking order right
 	 * for pin_fs
@@ -2113,6 +2113,10 @@ static struct dentry *ns_mkdir_op(const struct mnt_idmap *idmap, struct inode *d
 	inode_lock_nested(dir, I_MUTEX_PARENT);
 	if (error)
 		goto out;
+	if (__aa_ns_removed(parent)) {
+		error = -ENOENT;
+		goto out_pin;
+	}
 
 	error = __aafs_setup_d_inode(dir, dentry, mode | S_IFDIR,  NULL,
 				     NULL, NULL, NULL);
diff --git a/security/apparmor/include/policy_ns.h b/security/apparmor/include/policy_ns.h
index 4f8359875476..f85beeb9610d 100644
--- a/security/apparmor/include/policy_ns.h
+++ b/security/apparmor/include/policy_ns.h
@@ -83,6 +83,17 @@ extern const char *aa_hidden_ns_name;
 
 #define ns_unconfined(NS) (&(NS)->unconfined->label)
 
+/*
+ * A removed namespace has had its interface dentries cleared, so nothing
+ * may be loaded into or created under it.  destroy_ns() marks it, under
+ * ns->lock, by redirecting its unconfined label, the only way that label
+ * becomes stale.  Requires ns->lock.
+ */
+static inline bool __aa_ns_removed(struct aa_ns *ns)
+{
+	return label_is_stale(ns_unconfined(ns));
+}
+
 bool aa_ns_visible(struct aa_ns *curr, struct aa_ns *view, bool subns);
 const char *aa_ns_name(struct aa_ns *parent, struct aa_ns *child, bool subns);
 void aa_free_ns(struct aa_ns *ns);
diff --git a/security/apparmor/policy.c b/security/apparmor/policy.c
index 63f7821b4dff..74fc21597cff 100644
--- a/security/apparmor/policy.c
+++ b/security/apparmor/policy.c
@@ -1241,6 +1241,13 @@ ssize_t aa_replace_profiles(struct aa_ns *policy_ns, struct aa_label *label,
 		ns = aa_get_ns(policy_ns ? policy_ns : labels_ns(label));
 
 	mutex_lock_nested(&ns->lock, ns->level);
+	if (__aa_ns_removed(ns)) {
+		mutex_unlock(&ns->lock);
+		info = "namespace removed";
+		error = -ENOENT;
+		ent = NULL;
+		goto fail;
+	}
 	/* check for duplicate rawdata blobs: space and file dedup */
 	if (!list_empty(&ns->rawdata_list)) {
 		list_for_each_entry(rawdata_ent, &ns->rawdata_list, list) {
diff --git a/security/apparmor/policy_ns.c b/security/apparmor/policy_ns.c
index 7d5c768493e8..5bcc37e04ddb 100644
--- a/security/apparmor/policy_ns.c
+++ b/security/apparmor/policy_ns.c
@@ -223,6 +223,8 @@ static struct aa_ns *__aa_create_ns(struct aa_ns *parent, const char *name,
 	AA_BUG(!name);
 	AA_BUG(!mutex_is_locked(&parent->lock));
 
+	if (__aa_ns_removed(parent))
+		return ERR_PTR(-ENOENT);
 	if (parent->level > MAX_NS_DEPTH)
 		return ERR_PTR(-ENOSPC);
 	ns = alloc_ns(parent->base.hname, name);

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.98.0.rc2.307.g244b56dba8-goog

