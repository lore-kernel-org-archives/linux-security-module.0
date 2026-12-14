Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219668;
	b=4Kg1QLcekRKA+1kEmKlVKV9z9PvPxhC5/6w92Xct9HavNcyjF0wVf9seD67qjfM9Z6wu
	 XnlyxdzYwrRQUcmZIXTgpBEwGu7NIWIDHChqe6pe94dZC3CPVhe1jDIjSRgF5WaQchLNN
	 vN0ySGDAWqsoVkiSuaNVlLCUgnyeVii0+2ykQADyyrfyOmT3ai8gRdybH8b10U/v+YDU2
	 0Tzbbd8CAcTiAYbndJJvcVn2McufiwP3Lieb/lK2T9m0qIS9vB+y5gmsba+Vup0I//0OU
	 iAfXTwLRHqjS7G1DJFO2NIV9NHQhVqYOUfGcw6Uoi4WOXbsK25fgSezBhncRNgBl5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GK/3zoIm4I6vkZCztz8TH8ziPJP3dmHCQI9JKZRTQMQ=;
	b=iDEfgxiS68IOxgkj0KxVMsWYxfxI5sA7lqYibNppUMzSI0KkYGo0M0GTOtS/AKUy7KSg
	 iGLJdaAKzwuOSNMwmte7kyEC75Ok//7y2AbEsVU72NaeCmiIio0dVx8faNVPSerIqkrpF
	 +tEeRSsGaglPRxfVwYJOWTeq/9pz0GaLQIAMVZFE9oZfspCSkiMI0Zr3+P5DgIZj9TdYq
	 XW8BZOl/ObzeHU5MEDfMiJdhOqxQkwPpfVJ4w2UhxamgHHn/xPNswaSDuHsFub+q/wk/g
	 tzokVwbXqncXmxa5TGG2hahXOGT2zy5VUkQtkfXq/rPPlt/Pe7k1reDklXGNWtN3DxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2C4bkaU;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791C6606A329
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 03:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791C6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2C4bkaU
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f01f296937so24213405ad.3
        for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 19:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219668; x=1797824468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GK/3zoIm4I6vkZCztz8TH8ziPJP3dmHCQI9JKZRTQMQ=;
        b=H2C4bkaU+vFXLi1A5vT5K50sFWzoxC5DsRu/92zMiWFCyYUdR4YYoQtDq48epOBNyh
         0qSbDPcJKg1btxpaBIesibdWUz8UebMXz1izd1kSuo1WlOdSJPdCpp2DSYuDgr9aGMon
         Ry12MwLj/JOL67AWpUeWRaP1I44YVusXrW2GKplkBGdBNNmsNccCQXeycHCEdUFu64iP
         zuYeVx40thXd1CghEZ5stMG2lY219e+tKiYtBVpaE+9k2KVCCWozUrWqPqR1u8ERH0GA
         phOcEh8AeOHZJirUSFvtGHulTAhHK0hslI0SQ/Q+kNDk+HHym4cEXhY6VI7sneTPWTJh
         hYYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219668; x=1797824468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GK/3zoIm4I6vkZCztz8TH8ziPJP3dmHCQI9JKZRTQMQ=;
        b=ObkgJAlCiJEpM6msI8gZ3lUZ5PDcS0YVlTKXRvLqerHuUdxJc85KA0zcS7tOK9Swak
         vc0hSks3uxPZsbe2yUzv5zjvRgBgRDf5BdI3nmi0/Ii/bBuG3qS7aF5Cksc6hX62Rp4d
         kgQq4SZdC4pw1FnJZosT2yrNgn4DeEKkY9Fhz9IzDkC6uNkLk688Pxvp/uYafigGzWiD
         Cp8rZpaZ/iZL7whuSZC3seDiSSzf9ix2KWceDQiHJP7GGpXbuy+m9dhE0CAg6CPT0ZLx
         OOT4Pm/uLKDJshpAdCi0jWXtUObMql4oyensXl5KaF0+iR/oaoqLqRANbtvbLykJioBx
         co1w==
X-Forwarded-Encrypted: i=1; AL+hErFYzXd4esvaRI6UjMmnXTxLXfoYx+0jkZ0945iPoaLw/VCYCvxJjObg8LZTyXjE/XjuUg2uAuPoiLolbaf9MbDlkbil7LQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VB2HszvXX1gup3ptqAHYdqlM2kMG051jxAGb2iB2nrLavxwBC
	5onO//3eDkSgFVdr6nXESZG2urqcORwUhXcN0JJjpnj2jMfsxAd9F/5N
X-Gm-Gg: AZFdTZeJS/b9ldlvyNBNAD3es0gXNRVhEwRCXdE226XShbn5e04zfnm5xIBWY8o6c/l
	qJUCcPyaJMGcXs+uLKZbVdVhLGMDeWFoHk8qEdRoRP59vxYlqpYlIKoH4E4wufS9mARBFiI3dM0
	yJyL3Sq7x6VS4EZ9FfAafRtrb/upL4yIxelEcj8hTuLnxpCixtQbp/rwLBlDxRKWCBcL/xFFYYj
	45w3rVsRxeC1lmVPUA8LuXV71URzl8b2knR8IR6M4guVQRlK2Rc4tTFrqmB6mVifL8W3vnuw10E
	w1STC0/HLwoGVh2zlPwWgfUQ9lLsh8c0N6NWsQ1pshMDEhk31evh3oZ7oANTG8tDBhOJnNEFF88
	OrpUiLi4FLbv8KXX/sHkX9kJhHuqlHC7a/sLpmr0XmLxE0DG85LF/D2zmCwkBOybiQv30+Asb0F
	H6ntqU9dz+J7/gxrriZLFSh0DqOWBmuF/JCnu+mwBcoMxVedr0kx5U1Qcq1avi0OzIOoZe9ki2y
	lIui1FWZmaOL6IFhwup+QVjxvm0TvJm7yDGcMyYFS7DYcKwsvoXjV6BeQwHoKQRVNt7V6xKjIs/
	4F5tpkZ9IXNpl5VpZLsRv4LFGqQaH/yOlS5YnosXbSN1kcoN2iI=
X-Received: by 2002:a17:902:f607:b0:2ef:f2b9:d1ea with SMTP id d9443c01a7336-2f49f558e0fmr43727475ad.39.1797219667672;
        Sun, 13 Dec 2026 19:41:07 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:20d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71ef2sm27994105ad.55.2026.12.13.19.41.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 19:41:07 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] KEYS: don't stop at a shortcut when looking for nested keyrings
Date: Mon, 14 Dec 2026 11:40:52 +0800
Message-ID: <20261214034052.28465-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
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

search_nested_keyrings() scans the slots of a keyring's root node for
nested keyrings. When a slot holds a shortcut, it descends into it. On the
way back up to the root it assumes that it came from slot 0 and that
nothing is left to scan, so it ignores the slots after the shortcut. Nested
keyrings in those slots are missed, and so are their keys.

About 17 links to keys with similar index hashes are enough to create such
a shortcut. KEYCTL_SEARCH then does not find the keys in a missed keyring,
and operations that need possession of them can fail with EACCES.

Keyrings are either in the root node itself or below its slot 0, which is
followed before the scan starts. Skip any other shortcut or node that the
root points to.

Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_permission")
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
v2: Reworded the commit message and dropped its last two paragraphs, as Jarkko
asked. No change to the code.
v1: https://lore.kernel.org/all/20261213005534.9426-1-dingf3ng@gmail.com/

This is for v7.4 and stable only. Commit 75b037b3eb6d ("KEYS: Replace
assoc_array with rhashtable") in linux-next removes this loop.

Tested on v7.4-rc6 in QEMU with 200 keyrings that each hold a nested keyring
and 17 such links. In three runs the search missed the key in 8, 3 and 13 of
the 200 keyrings without the patch, and in none with it.

Our verification tool and the AI coding assistant Claude helped to find this.
Claude was also used to write the patch, the test and this text.

 security/keys/keyring.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 357f563..7ed2016 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -785,9 +785,10 @@ ascend_to_node:
 		ptr = READ_ONCE(node->slots[slot]);
 
 		if (assoc_array_ptr_is_meta(ptr)) {
-			if (node->back_pointer ||
-			    assoc_array_ptr_is_shortcut(ptr))
+			if (node->back_pointer)
 				goto descend_to_node;
+			/* Only root slot 0 can lead to keyrings. */
+			continue;
 		}
 
 		if (!keyring_ptr_is_keyring(ptr))
-- 
2.56.1

