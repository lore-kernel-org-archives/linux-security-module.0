Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856416;
	b=I7jkZEG+HixZcfe3mD0d8HNCn7U9+60LI0PXzwZE0CpUEqN80EeFBCGWI/Slk753mhlR
	 UxxYT+WwyTjvOxClPmEgLOHI0S+BW4hVj0y1xfxo7pRrVbvuWvzw59n/Ax0z8dqLSegcd
	 fsQOKueHjGQEa6HMb2ynrLY8YRJCLsuDGROimvRM8IT73gM070rDadraehFOtXt4DPDaV
	 aQsr1a3BydIcpEy7d+4H47cLYDIiTYN5/JhvTJQyvwCNm80QCpesSvMKLRerdvjjli7o9
	 y4Uvk0mglgvDNga0Q3y2sQ/lg12Skal/pg9q71qoNZcl/qmcB4czBHjEyT0QeqSPjLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+LMQWUyKfMV4y77ht8HfNgjM+7nkpR3AtHWGgHbDSnk=;
	b=yFd28LjW+GfbBUnEdJR288K+VclKu6X/OxDrU+rY4hAIM0xmr3t1Jcp2KONjgSYYDJM0
	 5ul5ZboglfLNs8EgoiaCKQ4Vq+8XEfyoEE04lWvbLB3xMJv577ZuOhmLKAC2b/DrPw0bX
	 At7OesJz1edaIpIY0K+yYU4x7rFvzJM1aERLXLqO5gdDVFOeIhH47b2v1DVQF1MY1SmX1
	 xbtNpIsAtWSzM/LdfycCQmnYKzRIxlaNomR8XhsIA01HyytFy4SR0CXU0MljCJ5rWmqTm
	 wtk1jOaQ7r8bD0DWUcArHMOjZF2vD7UAH0I3hVJGM8/gDRFDm/H0uLLT/2/m4W9Z9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=JCEkSnor;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04846606A31A
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 22:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04846606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=JCEkSnor
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f052ae3c86so8553465ad.1
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 14:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796856415; x=1797461215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+LMQWUyKfMV4y77ht8HfNgjM+7nkpR3AtHWGgHbDSnk=;
        b=JCEkSnorldNqgrXfhavq+1nxFTkyFm7+erFMlvI6YYOT5VPR3aYe22s14EdpnoNeA4
         bi3sywAUwU5TaCGAmS8mEKdq0vxFgXCXL3D4Srkdh4h2Socf+P8fWoQhzgoILTLmMG/1
         b4+frt2ZYwqADk09I2TFxe0lkp1manL76cxW8Y3izsqOp8tZlebgpLWMRY0nCVubBOaw
         8L7XB+4aYW0Y+WHFOJNtD7cY/ryr3kbUqUAsNyY3kmRp83zmrxYP8zHTRpuxKPKEZsY5
         S/qL4sRE/n9v6ty/SDztBa2mbbYqqlp8SSbGqChAPP4WeeEX4d9Q5QVNMxiKnB9hm8f/
         R50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856415; x=1797461215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+LMQWUyKfMV4y77ht8HfNgjM+7nkpR3AtHWGgHbDSnk=;
        b=APigbdCHynqgjFn4W6/+xgCj8PNdgGeChDsQk3UApZso+q3TUymnytjF7GrvslWJLp
         NNpyFy9HzS0rBlaNZCafWhHItZGGn0eFRUXHJakBLH5snGcxDMHQIn7/mDvVPaKQzqZb
         +D1vh300X0bT8QgENSmRX5rd0aqvQTGXg0wLCO1p4S8HhhEahYqOraIA1QiB3ZjuWfqr
         ObxcauEvL5MPsfdRXpfj9LIpobFDudjDTJO3AbcBEyD2ImYp7Nyvi6IF0TYwin7Kpcvf
         ThixL+IO+1qsV9JmU/eDDfWVljjys+ws5wAXqCEYA3XBoHT+n8JF9GdSyGkuHvmmvw53
         BThw==
X-Forwarded-Encrypted: i=1; AL+hErGH63xmCudFII+X0GlKz8UAXiv8NxOq85vcpRZmD29YfOY9ksLM4Aw+1lqfnd87e7ci0ZHPNFdu821vtNrpOcPa/blhh0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR3zgvgep5qB4RwZ31rweCxiZnAT0S7y26aCx0vsSEiq7AKqPW
	N8wZTHYFE8QHmBPSxm5TZ0nMje9KmjjBIVS2HoYWKF+PHJTY2ALH/rq2PgoWG/l6tYbv+knt+Wv
	4VoBmv+JIFS8TuItpAlYqUsRYzzZbTeVygQadquK40uewwNOx3qGS
X-Gm-Gg: AZFdTZcoEaKpd7GRRgbgtwD+UhvzlEcSdUZfuvBuXUQppOI62F3Z5UpZIewKy6JAXIs
	+sOtRzKL/iOs4AEj6kg6XZ9JDbTRukOddCG8I1owtPXKgW85rvCzAthcSfrJFvRWmvkNJcsu7RZ
	dz3ixv5AyMksrrSTtVzXT4Zq/+PqQsdNwS/ZpF84vKxas8liRwXuMHQtAhQMeEJWIIU3ZoA+yNs
	zq+5ivq/6EK5zM6fi0D835usuaVF3OyjWgwmMudnd4Ir4KoFdlFvt7wp9lkAPXkbqRuxYpXH4cp
	5rxC0nPY0ZtWW7JK4OM0aHA2HgNVQZoDr0BDNtEdtb5KTYTexmImbx/jnkZe45EmJPlikYdEOfC
	eByMJBL/ls8NzvTazmBv+/alaBYs=
X-Received: by 2002:a17:90b:4c4b:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b86f6db0a1mr4263873a91.24.1796856415310;
        Wed, 09 Dec 2026 14:46:55 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8a0503291sm198419a91.8.2026.12.09.14.46.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 14:46:55 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Mat Martineau <martineau@kernel.org>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] KEYS: Check for link cycles through invalidated keyrings too
Date: Wed,  9 Dec 2026 14:46:52 -0800
Message-ID: <354d54f6-7f88-4bbe-ab47-f9618b99ab8b@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
References: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

keyring_detect_cycle() walks the keyrings below the one being linked
with search_nested_keyrings(), which does not descend into a keyring
that is invalidated or revoked. A revoked keyring was emptied by
keyring_revoke(), but an invalidated keyring keeps its links until it
is destroyed, and keyring_gc() skips it as well.

A link can therefore close a cycle through a keyring that has been
invalidated and not yet unlinked by the collector. If the other
keyrings of the cycle are invalidated before the collector reaches
them, it skips them all, and nothing drops the references the keyrings
hold on each other: the keys and the quota charged for them stay
allocated.

Before commit b2a4df200d57 ("KEYS: Expand the capacity of a keyring"),
the cycle check had its own walk, which passed over revoked keyrings
only. Make the check look inside invalidated keyrings again, and
inside revoked ones as well: a revoked keyring is empty unless
keyring_revoke() failed to allocate its edit, so that costs nothing.

A link through a keyring that is invalidated and not yet unlinked by
the collector can now fail with -EDEADLK or, if the keyrings below it
nest too deep, with -ELOOP.

Fixes: b2a4df200d57 ("KEYS: Expand the capacity of a keyring")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found with a formal model of the keyring link and collector code;
reproduced in a guest on an unmodified kernel, without kernel changes
or fault injection.
Tested on mainline d14d00a5fea1 (KASAN, panic_on_warn=1) with a
reproducer: it leaves keyrings allocated without the patch and none
with it (two boots each), and none on a lockdep build. The same,
without lockdep and with 2/2 applied, on 36727e33dc6a.
Not done: the keyutils test suite, any stable kernel.

This patch was produced with an AI coding assistant and reviewed by the
submitter.

It stops new cycles and does not free one made before it. Emptying
invalidated keyrings in keyring_gc() would do both, but changes what
the collector does to every invalidated keyring, and
__key_link_begin() would have to refuse them too; say if you prefer
it.

"KEYS: Replace assoc_array with rhashtable" (v13 6/7) carries the same
test into its rewritten search_nested_keyrings().

 security/keys/internal.h |  1 +
 security/keys/keyring.c  | 10 ++++++++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index 73d71de274c2..eb3db4b9e7f8 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -123,6 +123,7 @@ struct keyring_search_context {
 #define KEYRING_SEARCH_DETECT_TOO_DEEP	0x0010	/* Give an error on excessive depth */
 #define KEYRING_SEARCH_SKIP_EXPIRED	0x0020	/* Ignore expired keys (intention to replace) */
 #define KEYRING_SEARCH_RECURSE		0x0040	/* Search child keyrings also */
+#define KEYRING_SEARCH_ALL_KEYRINGS	0x0080	/* Look inside invalidated/revoked keyrings */
 
 	int (*iterator)(const void *object, void *iterator_data);
 
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 357f56360810..99b60cb36b6f 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -720,8 +720,9 @@ static bool search_nested_keyrings(struct key *keyring,
 	/* Start processing a new keyring */
 descend_to_keyring:
 	kdebug("descend to %d", keyring->serial);
-	if (keyring->flags & ((1 << KEY_FLAG_INVALIDATED) |
-			      (1 << KEY_FLAG_REVOKED)))
+	if (!(ctx->flags & KEYRING_SEARCH_ALL_KEYRINGS) &&
+	    (keyring->flags & ((1 << KEY_FLAG_INVALIDATED) |
+			       (1 << KEY_FLAG_REVOKED))))
 		goto not_this_keyring;
 
 	/* Search through the keys in this keyring before its searching its
@@ -1230,6 +1231,10 @@ static int keyring_detect_cycle_iterator(const void *object,
  *
  * Since we are adding B to A at the top level, checking for cycles should just
  * be a matter of seeing if node A is somewhere in tree B.
+ *
+ * Tree B is walked whatever the state of its keyrings.  An invalidated keyring
+ * keeps its links, and the references they hold, until it is destroyed, and
+ * keyring_gc() leaves it alone, so nothing would break a cycle through one.
  */
 static int keyring_detect_cycle(struct key *A, struct key *B)
 {
@@ -1242,6 +1247,7 @@ static int keyring_detect_cycle(struct key *A, struct key *B)
 					   KEYRING_SEARCH_NO_UPDATE_TIME |
 					   KEYRING_SEARCH_NO_CHECK_PERM |
 					   KEYRING_SEARCH_DETECT_TOO_DEEP |
+					   KEYRING_SEARCH_ALL_KEYRINGS |
 					   KEYRING_SEARCH_RECURSE),
 	};
 
-- 
2.53.0

