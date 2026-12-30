Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636763;
	b=f5/GHvGJy8s1scbNaJarv+uz4ySGqJQVXIvLosNS1nPSEKBsX/YVu9kV5pMsy/fYSyeZ
	 zpLExgY5UJpcDlh8Ajuo7xf2hkuJrnC+cxDmR4W1fJ3m4mVDHxlVJ92QD4X/A45yuuOCe
	 3sgFLytFCwFEAthRYyIIJPscJxRc10CGLA0IXo7+03Pgk7QjrDFnt6sj0BfpT0Y9gJioo
	 HSueSEMkMGymSH3qa69FYwq246Gogv0PfSodQ0yhqvJykVFfakcHRF1En7QePmj7O2F9w
	 nDUVc7T5NJQXBp774GbSOyYWrQydn6Q/4WLm6gDpdZqifeziiboOtWff+heNfLVmM+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
	b=Or4c6oIfUFScaopGl15ry/X/ygnzQ+wv9bt9z/wh/g93VC75g9t6uIxSq8t/McBO4QaD
	 Uc0d5t7AyIMrQk8OhPVd/7KidwYuIUqFyhi0hdMWPmFRAftWUPfuIUWQtld7GwlZfn9mI
	 5Yp8X2x+QFFPEyHGjHSiuUjNLCy/s8zFXGdVQZSrxc2kPHFi0nQKFPmzyQu7v74CSlS4g
	 VzrDp//SIgBiLAMgXBZShRoTOP+Tg8lZJa1Yye8vcDJOTO6ZV9f3Y/zVLB3uIOIPVPsVi
	 wWnTj7TQmFoqzdNVxeMvKb36KjQi+UxSdy8UjtwTAtMYd+B4Q0P6vVz7V3NUv0iIF7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyd6i+9W;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15850606A68C
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 13:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15850606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyd6i+9W
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f721f49a7eso39904425ad.1
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 05:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636762; x=1799241562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
        b=Hyd6i+9WP3eE2aLnvproP/NHR1S3cV2YAGAE2veNckfChnjoc+cEnyh5c5naA34Gtp
         jSuKh821F/pu+BdCvC3Bb0htiTJEBwFasJki/DfDNvQz+8j1GAcO9jtvhwZFhDTxQfjT
         VNSdSUlVnVcj0Xd89l2b4DpO6VmGBq49egeDInKq6n909SR34r3Y6pe7wYC821nIHrdK
         MEATS9Ihs8sjtx0/ogHNVXpQZRcwgs7bpd64724EhV5XKJYURk+81J1g18NwGgpL0HkD
         CokYcZgQ1HVqkZjAhoFfoo6r76VP9tkc0tkNNYCD0b5HXKoIAoqGU3X1aP9FslT7Pt5Q
         C5Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636762; x=1799241562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
        b=oEaUtO+5NMHUtle6SGv+DTeNbSSJdyKMadn+wpcCykPZUAfh6gYjgt2S1x7Fxo/HBH
         WipiKDILJigdBm/AnxAFnqzztCW/Z1pcsI0lKUKuSIi/MJHvAwicJ3fvLBAEYO7W5cuu
         IMhURy8/jc5MGeztxXw6n+4N2aC2zCc2AzwDxD8i/WpxVvqBWhvvf+K7U0D02qwnKoiQ
         EMkzbCOITVq3iLCNTTcEVdgyNeFNxBPSc9pyCorhH6dcrKJKb59NFl/EnGoBFus+3uUg
         p/B7yPHQpHeyU5UTbzqeKxw5MPPN3v482y2xnVfA98K3S80aOrqHfLgzAeSCt3D7PvPM
         Fkeg==
X-Forwarded-Encrypted: i=1; AL+hErHsl71XfqH3oWb9L7ChApeclyp8IuddxZGcqDNk5Tw01nHOL3GPLch5DLYs0F2D3UswoyLrmLgOSJolBRPnK2h3i50SnnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJoWamgBOrDYWQ4eS57FMejqSZAWfx9jp4MbcjlaiQQUC4GLeh
	d1f7P2ruj+dxTPuJFzK7E8Xwi5TfALlHpOTj4sSBq4SkdncEbGhoS6Le
X-Gm-Gg: AZFdTZf4sY72xhjk7TxXMTnqVfOFdAiZNkdaEfJJTVGyUNpdIPgOPYuy048dVH4+k1Z
	Eppazhet/wNvfhi6dFPkInQIU2ZeRAgP4ScBghMELa9CAq3TXxAOIyq6sw7B470P/DR5wkVPXx4
	8K74zZWhSlXJLfLtRLnnARxL95SpGRM7oFg3Kd12ZaNxYn9kdr7ZZCH2OMooh+9tNYPPk+XD41m
	4t7JkSP4uCmnFzLCbfxfTVRBQgoCMYuAeCWy0P17YGhtNYKnf180AUhOyHZK2qaWKzDDY9JHGfV
	WyrfUqSGAxPHu7s6kNtC04huW1PN8KNbkWCdaaVlI3QoGlKpt3aDPt1Fxm22GsymjkHGfkPYyg6
	wCenRNiGGdQQgEgZ65TVHwb0h9cUBME7WrOhcEMHEoeZedkBVq1a6y8+bG6RrRULALECqvGFkfC
	RVqxS4L1wsi3gwAmy2Z13urfu61P9utupaEG88+FYu+jusWGTlVgKXjfVpjKDRaOuZnh69KcqHH
	2XXdBoOzVn18jEft+AKZ9+awqzqqXa/g8V10WWdj91Ee6DEkoi8+CXxxL2HM7lLklpXlOf69Iiu
	BdCHYXiQKnx2SAr20NANCn9ZOrDeN3OtzRyfa1Nkb5SmHzicl1+s0K1Xlfq+2JUx12/2H0o73rg
	qftAUcmawiTUfaO7QL0C/RbzQ1HIn0fNyqq+Uaw2k3gKaPKg0nu/NvdKz1otvJqCMq+6zDvXYyl
	QpOvc=
X-Received: by 2002:a17:902:f651:b0:2f7:1d68:7995 with SMTP id d9443c01a7336-2f772110aa4mr206317255ad.10.1798636762257;
        Wed, 30 Dec 2026 05:19:22 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:21 -0800 (PST)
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
Subject: [PATCH v2 2/2] KEYS: limit the total search work while listing /proc/keys
Date: Wed, 30 Dec 2026 20:17:43 +0700
Message-ID: <20261230131743.1916-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131743.1916-1-ihopenre@gmail.com>
References: <20261230131743.1916-1-ihopenre@gmail.com>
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

The limit on a single search does not help much here, because it applies
to each key separately. With 130 such keys and a large tree of nested
keyrings, reading /proc/keys still took more than a second in a VM with
2 vCPUs, and nobody else can allocate or look up a key during that time.

Share one limit between all searches done under the same key_serial_lock
section. Once it is used up, only keys linked directly to the thread,
process or session keyring are still recognised as possessed. The others
are listed only if the reader may view them without possession.

With this change the same read takes less than 10 ms.

Fixes: 06ec7be557a1 ("[PATCH] keys: restrict contents of /proc/keys to Viewable keys")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/proc.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/security/keys/proc.c b/security/keys/proc.c
index aea06a74d..91e793f4c 100644
--- a/security/keys/proc.c
+++ b/security/keys/proc.c
@@ -44,7 +44,8 @@ static int __init key_proc_init(void)
 {
 	struct proc_dir_entry *p;
 
-	p = proc_create_seq("keys", 0, NULL, &proc_keys_ops);
+	p = proc_create_seq_private("keys", 0, NULL, &proc_keys_ops,
+				    sizeof(unsigned int), NULL);
 	if (!p)
 		panic("Cannot create /proc/keys\n");
 
@@ -113,8 +114,10 @@ static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
 	__acquires(key_serial_lock)
 {
 	key_serial_t pos = *_pos;
+	unsigned int *nr_visited = p->private;
 	struct key *key;
 
+	*nr_visited = 0;
 	spin_lock(&key_serial_lock);
 
 	if (*_pos > INT_MAX)
@@ -154,6 +157,7 @@ static int proc_keys_show(struct seq_file *m, void *v)
 {
 	struct rb_node *_p = v;
 	struct key *key = rb_entry(_p, struct key, serial_node);
+	unsigned int *nr_visited = m->private;
 	unsigned long flags;
 	key_ref_t key_ref, skey_ref;
 	time64_t now, expiry;
@@ -176,11 +180,14 @@ static int proc_keys_show(struct seq_file *m, void *v)
 
 	/* determine if the key is possessed by this process (a test we can
 	 * skip if the key does not indicate the possessor can view it
+	 * - key_serial_lock is held over many keys, so they share one limit
 	 */
 	if (key->perm & KEY_POS_VIEW) {
+		ctx.nr_visited = *nr_visited;
 		rcu_read_lock();
 		skey_ref = search_cred_keyrings_rcu(&ctx);
 		rcu_read_unlock();
+		*nr_visited = ctx.nr_visited;
 		if (!IS_ERR(skey_ref)) {
 			key_ref_put(skey_ref);
 			key_ref = make_key_ref(key, 1);
-- 
2.53.0

