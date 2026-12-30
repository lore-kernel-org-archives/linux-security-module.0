Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648300;
	b=5Lvfj1RSVe/Sy1ySP5Dre0rMOK8eAcjhtRDVpMhE4V8jdSkAYTFcz305REW08lxdWkV0
	 Uqnd9gOaXhu76zTMq8yGGIWAvAywGiEGR456XhNcusaW0I2r7RoFNbbihkQeJkkRyNHly
	 L/diRFDDMGVjGioZHZph2g/ZYc6ZvC/P5bkNgRXot4fx4UrlIMpInlMqtQXIyR6Rdlt4m
	 VVu2zjDOFSI0B+mfzCbsTD+ywXba4zeMgoKFOpnhESSrK4OrvqtlbX/rf1clTbV8vNsH/
	 STsNajrA4DXhGSObeD2+pdeFOkRbbxHwEtE3nav2Hjb+1rrzCz4OCX0UgT6nVP/VpvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
	b=vARxVNwA8h5ocU+RRe8X5xAbPe6v8WDaJAfse4oTEZ4ogj5H/zuz81ytIfrhOa/s3IDv
	 QLbptA8Qwb+JU5XQjgdMF3nPj+BqkHIJbTIuHyetE3+gpr//C/s9XFvHyOGRhlQnEou8D
	 wwzKTAcyKEjnR/VJoVrvOZjWzxwm/1Bc7IEWPAegkDpl5LRFVBbdVbeg1WLoOkrCXxx/2
	 B2DMj9vHXyRQ5aEHYMRpwi0OEPu8ovsJjYZx+m6sQ8kWxWsOuKwxXOFSEYFWOpz89zc5A
	 UAyLKDrHlZj4rvVX/EGrVej8KV8SmqATamP8GuDgWv2epUDxw5jMJxZnBMQlwc97Unw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQnZlMFp;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC66606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 16:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC66606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQnZlMFp
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3081723a12.0
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 08:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648299; x=1799253099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
        b=MQnZlMFpJBbF3IQEj7VksOdcAoOTY2PXeAhJB0eibvCgW1nB7Me5GD9sDqizbpnXPe
         +ozPbyVcrRM7u2vJwgQAmASgcNEuqDQXeh4TPMcRfkD84JZO5lf15qQAcU/02/9sAcP1
         kUqyuaa1IX74CH5yhddlqwnIpWSWnuZbDNtffWL6MWzSeR3V5HodU1tCedqM0kEviWTD
         Ae1ffugl/vWnbIv8b7o+mvXtf+8cKFgGJOfgQKbaydKMAIYhOuZcvMuhkOIDuGQHzGZO
         GxSTPDZcllL7AfDwse3Q3iyiR8w/fUGdHHcKE3R7hB7jBX5NfNTxVxcdjwiUJQhi8l6A
         IUZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648299; x=1799253099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
        b=xXZa42ptMxAz4N2omZ4pi0CCaeJfIsJThKZJQnRGHunu0iE1VdxWau6XxCCcFk1gcQ
         J9NbSiAbcKE+QbgvJgM3lymkLlIUBVF8XAztW2DGxAxnIlySiVd2fLnlrEIepN6/pSsf
         /+rQGm8HisNr58Jv2RgFCfbHoofe6CkXPbJNVj4oKmDu4LBNX/pwNAXaD4zAMsDd5YaP
         AjaRl9PMEu4ubvT/qOKr+dgBCXwK+fxy1u/I9oOWMjj+ESDCCF+bw8x5c2gWKF/MneDz
         bBBTU4Vi1iw5LqQxr6R9/Gqx+ux0UJ5Bu9Eg4sM44Cm1menGlXoG0YbJsoKLLegYkYLr
         i0ng==
X-Forwarded-Encrypted: i=1; AL+hErHSvvyzEwLW2RoQLeRmeG+u3Jze23aKDI7WHhsuCciH5kuyKfeHnHjLR+skdcsnpuwatMTHnrl4NGH1m67JCvv6b93He/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkkpqdn/cBJcXx6OfyBOExyDFJfz3Y7Jbyh6p4dtXB3OYTSu4C
	5kJwQS66JaPKgvTmOJ2Pru1s8BXLmn9qrgTXvuiR4s9MiS9Y8QX5+GLP
X-Gm-Gg: AZFdTZeMof+/68X+GcC0vwv6BOoRPMCIap5D9XXJRW/+W36Psbp7+dXs1d0RCwedXdF
	7GYJS5pKr8zSDisa6T3K5dKxoLsXckHrH4hcoDfrwK4ML+H3KLIp3GXDBMzgRxAs2vkVDb1S8n/
	42aFLDJvMSjWoPYR/nniGkBzKrhyzISKZar9kTf+vaxMrGKcW0fda0KLAHjqeLtrFqzABXiqc5V
	Uei3v7v2E3tUFHVT/dFi/+q+68mZsuVJ6tsIY9JAJhqvMP1S3ExVM7asu3yGD9pidBhc7GrHw3D
	NbSVe2P5nXCONorisrkDOcAG/TpcdTMhxYDe+1DYikeh0OJi6vxHVOYkkmvujbeCtkdsMkKol9F
	87vHf+I3QeDdHGWcTF6dWDdyjMzelr1kYOEea0lYv2YTMUjfKg19LdlEk683rog8mvpQT9c05rE
	mEbE5a8bc5v1Ra9lN3Y1dN+bbdxGpcAnGi7e2g288aEh2LBGO0WyUtdE0SXWV/GA3p6c6DSagv5
	3vIbRAe0OH+M1om+DIr/PUtQAKGH8KXnsHzhwV21NmWBhuOqGuhzXdW7BsloUClTF4AXejrSZrf
	N0Wm+lNfuU0VOkhdA+i8775CZTt5fJIZPTopm2mS4cWDH5AHrZaPyL10iXSL5TDDb+M0JSCdyfy
	GZ8qjO16IeFYH2qyMeFjTP9JkccW0pQtlmqrSipaHERVTtbTvQyXevXvI/sDrRibPetKo7ryn+h
	fliZI=
X-Received: by 2002:a17:90b:5605:b0:3bc:de5:f92e with SMTP id 98e67ed59e1d1-3bc0de5fa38mr15654566a91.15.1798648299187;
        Wed, 30 Dec 2026 08:31:39 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7590768a12.28.2026.12.30.08.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:38 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] KEYS: do not hold key_serial_lock while listing /proc/keys
Date: Wed, 30 Dec 2026 23:31:02 +0700
Message-ID: <20261230163102.1899-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230163102.1899-1-ihopenre@gmail.com>
References: <20261230163102.1899-1-ihopenre@gmail.com>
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

For each key that its possessor may view, proc_keys_show() searches the
keyrings of the reader to find out whether the reader possesses the key.
This happens with key_serial_lock held. Keys that the reader may not view
produce no output, so the lock can be held over any number of them.

With 130 such keys and a large tree of nested keyrings, one read of
/proc/keys took about 3 s in a VM with 2 vCPUs. An add_key() call by
another user was blocked for all of that time. Limiting the work of each
search is not enough, because the number of keys adds up.

Take a reference to the current key instead, and hold key_serial_lock only
to find the next one. Reschedule between keys and stop if the reader has
been killed. In the same test, the longest add_key() call now takes 21 ms.

Without the lock, the type of a key can be unregistered while the key is
being shown. The garbage collector clears key->perm first and waits for an
RCU grace period before it changes key->type, so do the permission check
and the output in one RCU read-side critical section.

The usage count in the output does not include the new reference. Keys
that have no references left and only wait for the garbage collector are no
longer listed.

Fixes: 927942aabbbe ("KEYS: Make /proc/keys check to see if a key is possessed before security check")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/proc.c | 77 +++++++++++++++++---------------------------
 1 file changed, 30 insertions(+), 47 deletions(-)

diff --git a/security/keys/proc.c b/security/keys/proc.c
index aea06a74d..376a3230d 100644
--- a/security/keys/proc.c
+++ b/security/keys/proc.c
@@ -61,26 +61,20 @@ __initcall(key_proc_init);
  * Implement "/proc/keys" to provide a list of the keys on the system that
  * grant View permission to the caller.
  */
-static struct rb_node *key_serial_next(struct seq_file *p, struct rb_node *n)
-{
-	struct user_namespace *user_ns = seq_user_ns(p);
-
-	n = rb_next(n);
-	while (n) {
-		struct key *key = rb_entry(n, struct key, serial_node);
-		if (kuid_has_mapping(user_ns, key->uid))
-			break;
-		n = rb_next(n);
-	}
-	return n;
-}
 
+/*
+ * Find the first key at or after @id that the reader's user namespace can see
+ * and take a reference to it, so that key_serial_lock can be dropped.
+ */
 static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 {
 	struct user_namespace *user_ns = seq_user_ns(p);
-	struct rb_node *n = key_serial_tree.rb_node;
 	struct key *minkey = NULL;
+	struct rb_node *n;
 
+	guard(spinlock)(&key_serial_lock);
+
+	n = key_serial_tree.rb_node;
 	while (n) {
 		struct key *key = rb_entry(n, struct key, serial_node);
 		if (id < key->serial) {
@@ -100,7 +94,9 @@ static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 		return NULL;
 
 	for (;;) {
-		if (kuid_has_mapping(user_ns, minkey->uid))
+		/* Skip keys that are awaiting the gc. */
+		if (kuid_has_mapping(user_ns, minkey->uid) &&
+		    refcount_inc_not_zero(&minkey->usage))
 			return minkey;
 		n = rb_next(&minkey->serial_node);
 		if (!n)
@@ -110,50 +106,37 @@ static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 }
 
 static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
-	__acquires(key_serial_lock)
 {
-	key_serial_t pos = *_pos;
 	struct key *key;
 
-	spin_lock(&key_serial_lock);
-
 	if (*_pos > INT_MAX)
 		return NULL;
-	key = find_ge_key(p, pos);
-	if (!key)
-		return NULL;
-	*_pos = key->serial;
-	return &key->serial_node;
-}
-
-static inline key_serial_t key_node_serial(struct rb_node *n)
-{
-	struct key *key = rb_entry(n, struct key, serial_node);
-	return key->serial;
+	key = find_ge_key(p, *_pos);
+	if (key)
+		*_pos = key->serial;
+	return key;
 }
 
 static void *proc_keys_next(struct seq_file *p, void *v, loff_t *_pos)
 {
-	struct rb_node *n;
+	struct key *key = v;
 
-	n = key_serial_next(p, v);
-	if (n)
-		*_pos = key_node_serial(n);
-	else
-		(*_pos)++;
-	return n;
+	*_pos = (loff_t)key->serial + 1;
+	key_put(key);
+	cond_resched();
+	if (fatal_signal_pending(current))
+		return NULL;
+	return proc_keys_start(p, _pos);
 }
 
 static void proc_keys_stop(struct seq_file *p, void *v)
-	__releases(key_serial_lock)
 {
-	spin_unlock(&key_serial_lock);
+	key_put(v);
 }
 
 static int proc_keys_show(struct seq_file *m, void *v)
 {
-	struct rb_node *_p = v;
-	struct key *key = rb_entry(_p, struct key, serial_node);
+	struct key *key = v;
 	unsigned long flags;
 	key_ref_t key_ref, skey_ref;
 	time64_t now, expiry;
@@ -172,15 +155,18 @@ static int proc_keys_show(struct seq_file *m, void *v)
 					   KEYRING_SEARCH_RECURSE),
 	};
 
+	/* If the key type is being unregistered, the gc clears key->perm and
+	 * then waits for RCU readers before it changes key->type.
+	 */
+	guard(rcu)();
+
 	key_ref = make_key_ref(key, 0);
 
 	/* determine if the key is possessed by this process (a test we can
 	 * skip if the key does not indicate the possessor can view it
 	 */
 	if (key->perm & KEY_POS_VIEW) {
-		rcu_read_lock();
 		skey_ref = search_cred_keyrings_rcu(&ctx);
-		rcu_read_unlock();
 		if (!IS_ERR(skey_ref)) {
 			key_ref_put(skey_ref);
 			key_ref = make_key_ref(key, 1);
@@ -194,8 +180,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 
 	now = ktime_get_real_seconds();
 
-	rcu_read_lock();
-
 	/* come up with a suitable timeout value */
 	expiry = READ_ONCE(key->expiry);
 	if (expiry == TIME64_MAX) {
@@ -232,7 +216,7 @@ static int proc_keys_show(struct seq_file *m, void *v)
 		   showflag(flags, 'U', KEY_FLAG_USER_CONSTRUCT),
 		   state < 0 ? 'N' : '-',
 		   showflag(flags, 'i', KEY_FLAG_INVALIDATED),
-		   refcount_read(&key->usage),
+		   refcount_read(&key->usage) - 1, /* not counting ours */
 		   xbuf,
 		   key->perm,
 		   from_kuid_munged(seq_user_ns(m), key->uid),
@@ -245,7 +229,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 		key->type->describe(key, m);
 	seq_putc(m, '\n');
 
-	rcu_read_unlock();
 	return 0;
 }
 
-- 
2.53.0

